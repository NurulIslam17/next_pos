<?php

namespace App\Services;

use App\Models\Product;
use App\Models\ProductAllocation;
use App\Models\Shop;
use App\Models\Transfer;
use Illuminate\Contracts\Pagination\LengthAwarePaginator;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;

class TransferService
{
    private const WITH = ['fromShop', 'toShop', 'creator', 'items'];

    public function list(int $perPage, ?string $search = null, ?string $dateFrom = null, ?string $dateTo = null, ?int $shopId = null): LengthAwarePaginator
    {
        return Transfer::query()
            ->with(self::WITH)
            ->when($search, fn ($query) => $query->whereLike('transfers.transfer_no', "%{$search}%"))
            ->when($dateFrom, fn ($query) => $query->whereDate('transfers.transfer_date', '>=', $dateFrom))
            ->when($dateTo, fn ($query) => $query->whereDate('transfers.transfer_date', '<=', $dateTo))
            ->when($shopId, fn ($query) => $query->where(fn ($query) => $query
                ->where('transfers.from_shop_id', $shopId)
                ->orWhere('transfers.to_shop_id', $shopId)))
            ->latest()
            ->paginate($perPage);
    }

    public function get(int $id): Transfer
    {
        return Transfer::query()->with(self::WITH)->findOrFail($id);
    }

    public function generateTransferNo(): string
    {
        do {
            $transferNo = 'TRF-'.now()->format('ymd').'-'.str_pad((string) random_int(0, 9999), 4, '0', STR_PAD_LEFT);
        } while (Transfer::withoutGlobalScopes()->where('transfer_no', $transferNo)->exists());

        return $transferNo;
    }

    /**
     * Allocate units of the sender's products to the destination shop.
     *
     * No stock moves: the units stay on the sender's product and the destination sells them from there. They
     * are reserved so the sender cannot sell them, or allocate them again, before the destination does.
     *
     * @param  array{from_shop_id: int, to_shop_id: int, transfer_date?: ?string, note?: ?string, created_by: int, items: list<array{product_id: int, quantity: int}>}  $data
     */
    public function create(array $data): Transfer
    {
        if ((int) $data['from_shop_id'] === (int) $data['to_shop_id']) {
            throw ValidationException::withMessages(['to_shop_id' => 'Choose a different shop to transfer to.']);
        }

        return DB::transaction(function () use ($data): Transfer {
            $toShop = Shop::query()->findOrFail($data['to_shop_id']);
            $items = collect($data['items']);

            $products = Product::withoutGlobalScopes()
                ->whereIn('id', $items->pluck('product_id')->all())
                ->where('created_by_shop_id', $data['from_shop_id'])
                ->lockForUpdate()
                ->get()
                ->keyBy('id');

            if ($products->count() !== $items->count()) {
                throw ValidationException::withMessages(['items' => 'One or more products do not belong to the sending shop.']);
            }

            $reserved = ProductAllocation::query()
                ->whereIn('product_id', $products->keys())
                ->selectRaw('product_id, SUM(quantity - sold_quantity) as reserved')
                ->groupBy('product_id')
                ->pluck('reserved', 'product_id');

            foreach ($items->values() as $index => $item) {
                $product = $products[$item['product_id']];
                $available = max($product->stock - (int) ($reserved[$product->id] ?? 0), 0);

                if ($item['quantity'] > $available) {
                    throw ValidationException::withMessages(["items.{$index}.quantity" => "Only {$available} of {$product->name} available to transfer."]);
                }
            }

            $transfer = Transfer::create([
                'transfer_no' => $this->generateTransferNo(),
                'transfer_date' => $data['transfer_date'] ?? now()->toDateString(),
                'from_shop_id' => $data['from_shop_id'],
                'to_shop_id' => $toShop->id,
                'note' => $data['note'] ?? null,
                'created_by' => $data['created_by'],
            ]);

            foreach ($items as $item) {
                $product = $products[$item['product_id']];

                $transfer->items()->create([
                    'product_id' => $product->id,
                    'product_name' => $product->name,
                    'product_sku' => $product->sku,
                    'quantity' => $item['quantity'],
                    'cost_price' => $product->cost_price,
                    'price' => $product->price,
                    'stock_before' => $product->stock,
                ]);

                $allocation = ProductAllocation::query()->firstOrCreate(
                    ['shop_id' => $toShop->id, 'product_id' => $product->id],
                    ['quantity' => 0, 'sold_quantity' => 0],
                );
                $allocation->increment('quantity', $item['quantity']);
            }

            return $transfer->load(self::WITH);
        });
    }
}
