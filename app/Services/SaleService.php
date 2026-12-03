<?php

namespace App\Services;

use App\Models\Product;
use App\Models\ProductAllocation;
use App\Models\Sale;
use App\Models\Shop;
use App\Repositories\Contracts\SaleRepositoryInterface;
use Illuminate\Contracts\Pagination\LengthAwarePaginator;
use Illuminate\Support\Collection;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;

class SaleService
{
    public function __construct(protected SaleRepositoryInterface $sales) {}

    public function list(int $perPage, ?string $search = null, ?string $dateFrom = null, ?string $dateTo = null, ?string $status = null): LengthAwarePaginator
    {
        return $this->sales->paginateSales($perPage, $search, $dateFrom, $dateTo, $status);
    }

    public function get(int $id): Sale
    {
        return $this->sales->findOrFail($id, ['*'], ['customer', 'shop', 'sellerShop', 'paymentType', 'creator', 'items.product']);
    }

    public function generateSaleNo(?string $shopCode = null): string
    {
        $prefix = strtoupper(preg_replace('/[^A-Za-z0-9]/', '', $shopCode ?? 'HQ')).now()->format('ymd');

        do {
            $saleNo = 'SAL-'.$prefix.'-'.str_pad((string) random_int(0, 9999), 4, '0', STR_PAD_LEFT);
        } while ($this->sales->numberExists($saleNo));

        return $saleNo;
    }

    /** @param array<string, mixed> $data */
    public function create(array $data): Sale
    {
        return DB::transaction(function () use ($data): Sale {
            $items = collect($data['items']);
            $saleShopId = ($data['shop_id'] ?? null) ? (int) $data['shop_id'] : null;
            $products = Product::withoutGlobalScopes()
                ->whereIn('id', $items->pluck('product_id')->all())
                ->when($saleShopId, fn ($query, int $shopId) => $query->sellableByShop($shopId))
                ->lockForUpdate()
                ->get()
                ->keyBy('id');
            $reserved = $this->reservedUnits($products);
            $allocations = $saleShopId
                ? ProductAllocation::query()->where('shop_id', $saleShopId)->whereIn('product_id', $products->keys())->lockForUpdate()->get()->keyBy('product_id')
                : collect();

            if ($products->count() !== $items->pluck('product_id')->unique()->count()) {
                throw ValidationException::withMessages(['items' => 'One or more products are not available for this shop.']);
            }

            $preparedItems = $items->map(function (array $item) use ($products, $reserved, $allocations, $saleShopId): array {
                $product = $products->get($item['product_id']);
                $quantity = (int) $item['quantity'];

                if ($this->sellableStock($product, $saleShopId, $reserved, $allocations) < $quantity) {
                    throw ValidationException::withMessages(['items' => "Insufficient stock for {$product->name}."]);
                }

                $unitPrice = (float) $item['unit_price'];
                $discount = round((float) ($item['discount'] ?? 0), 2);
                $vatRate = (float) ($item['vat_rate'] ?? 0);
                $net = round(max(($quantity * $unitPrice) - $discount, 0), 2);
                $vat = round($net - ($net / (1 + ($vatRate / 100))), 2);

                return [
                    'product_id' => $product->id,
                    'product_name' => $product->name,
                    'product_sku' => $product->sku,
                    'quantity' => $quantity,
                    'unit_price' => $unitPrice,
                    'vat_rate' => $vatRate,
                    'discount' => $discount,
                    'vat' => $vat,
                    'line_total' => $net,
                ];
            });

            $subtotal = round($preparedItems->sum(fn (array $item): float => $item['quantity'] * $item['unit_price']), 2);
            $discount = round($preparedItems->sum('discount'), 2);
            $vat = round($preparedItems->sum('vat'), 2);
            $total = round($subtotal - $discount, 2);
            $paidAmount = round((float) ($data['paid_amount'] ?? 0), 2);

            // Products transferred in are sold on behalf of their owner, so the sale counts for the owning shop
            // and the shop that only helped sell them is kept as the seller.
            $ownerShopIds = $products->pluck('created_by_shop_id')->unique();

            if ($saleShopId !== null && $ownerShopIds->count() > 1) {
                throw ValidationException::withMessages(['items' => 'A sale can include products from one shop only.']);
            }

            $ownerShopId = $ownerShopIds->first();
            $sellerShopId = $saleShopId !== null && (int) $ownerShopId !== $saleShopId ? $saleShopId : null;

            if ($sellerShopId !== null) {
                $data['shop_id'] = (int) $ownerShopId;
                $data['shop_code'] = Shop::query()->whereKey($ownerShopId)->value('code');
                unset($data['sale_no']);
            }

            if (empty($data['sale_no']) || $this->sales->numberExists($data['sale_no'])) {
                $data['sale_no'] = $this->generateSaleNo($data['shop_code'] ?? null);
            }

            unset($data['items'], $data['shop_code']);

            $sale = $this->sales->create([
                ...$data,
                'seller_shop_id' => $sellerShopId,
                'subtotal' => $subtotal,
                'discount' => $discount,
                'vat' => $vat,
                'total' => $total,
                'paid_amount' => $paidAmount,
                'due_amount' => round(max($total - $paidAmount, 0), 2),
                'status' => 'completed',
                'refund_amount' => 0,
                'returned_at' => null,
                'return_reason' => null,
            ]);

            foreach ($preparedItems as $item) {
                $itemData = $item;
                unset($itemData['vat']);

                $sale->items()->create($itemData);

                $decremented = Product::withoutGlobalScopes()
                    ->whereKey($item['product_id'])
                    ->where('stock', '>=', $item['quantity'])
                    ->decrement('stock', $item['quantity']);

                if ($decremented === 0) {
                    throw ValidationException::withMessages(['items' => 'Stock changed while saving this sale. Please try again.']);
                }

                $product = $products->get($item['product_id']);

                if ($saleShopId && (int) $product->created_by_shop_id !== $saleShopId) {
                    $allocations->get($product->id)?->increment('sold_quantity', $item['quantity']);
                }
            }

            return $sale->load(['customer', 'shop', 'sellerShop', 'paymentType', 'creator', 'items.product']);
        });
    }

    /** @param array<string, mixed> $data */
    public function return(int $id, array $data = []): Sale
    {
        return DB::transaction(function () use ($id, $data): Sale {
            $sale = Sale::query()->whereKey($id)->lockForUpdate()->with('items')->firstOrFail();

            if ($sale->status === 'returned') {
                throw ValidationException::withMessages(['status' => 'This sale has already been returned.']);
            }

            foreach ($sale->items as $item) {
                if (! $item->product_id) {
                    continue;
                }

                Product::withoutGlobalScopes()->whereKey($item->product_id)->increment('stock', $item->quantity);

                if ($sale->seller_shop_id) {
                    $allocation = ProductAllocation::query()
                        ->where('shop_id', $sale->seller_shop_id)
                        ->where('product_id', $item->product_id)
                        ->lockForUpdate()
                        ->first();

                    $allocation?->decrement('sold_quantity', min($item->quantity, $allocation->sold_quantity));
                }
            }

            $sale->update([
                'status' => 'returned',
                'returned_at' => now(),
                'return_reason' => $data['return_reason'] ?? null,
                'refund_amount' => $sale->total,
            ]);

            return $sale->load(['customer', 'shop', 'sellerShop', 'paymentType', 'creator', 'items.product']);
        });
    }

    /**
     * Units of each product currently handed to other shops and not yet sold by them.
     *
     * @param  Collection<int, Product>  $products
     * @return Collection<int, int>
     */
    private function reservedUnits(Collection $products): Collection
    {
        return ProductAllocation::query()
            ->whereIn('product_id', $products->keys())
            ->selectRaw('product_id, SUM(quantity - sold_quantity) as reserved')
            ->groupBy('product_id')
            ->pluck('reserved', 'product_id')
            ->map(fn ($units): int => (int) $units);
    }

    /**
     * How many units the selling shop may sell: its own stock less what it handed to other shops, or the units
     * still allocated to it for a product transferred in.
     *
     * @param  Collection<int, int>  $reserved
     * @param  Collection<int, ProductAllocation>  $allocations
     */
    private function sellableStock(Product $product, ?int $shopId, Collection $reserved, Collection $allocations): int
    {
        if ($shopId === null) {
            return (int) $product->stock;
        }

        if ((int) $product->created_by_shop_id === $shopId) {
            return max((int) $product->stock - (int) ($reserved[$product->id] ?? 0), 0);
        }

        return min((int) $product->stock, $allocations->get($product->id)?->remaining() ?? 0);
    }
}
