<?php

namespace App\Services;

use App\Models\Product;
use App\Models\ProductAllocation;
use App\Models\StockAdjustment;
use Illuminate\Contracts\Pagination\LengthAwarePaginator;
use Illuminate\Database\Eloquent\Collection;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;

class StockAdjustmentService
{
    private const WITH = ['shop', 'creator'];

    public function list(int $perPage, ?string $search = null, ?string $dateFrom = null, ?string $dateTo = null, ?string $type = null): LengthAwarePaginator
    {
        return StockAdjustment::query()
            ->with(self::WITH)
            ->when($search, fn ($query) => $query->where(fn ($query) => $query
                ->whereLike('stock_adjustments.adjustment_no', "%{$search}%")
                ->orWhereLike('stock_adjustments.product_name', "%{$search}%")
                ->orWhereLike('stock_adjustments.product_sku', "%{$search}%")))
            ->when($dateFrom, fn ($query) => $query->whereDate('stock_adjustments.adjustment_date', '>=', $dateFrom))
            ->when($dateTo, fn ($query) => $query->whereDate('stock_adjustments.adjustment_date', '<=', $dateTo))
            ->when($type, fn ($query) => $query->where('stock_adjustments.type', $type))
            ->latest('stock_adjustments.id')
            ->paginate($perPage);
    }

    /**
     * Products matching a search, with the stock that can still be removed from each.
     * A manager only sees their own shop's products (the product scope applies).
     *
     * @return Collection<int, Product>
     */
    public function searchProducts(?string $search, int $limit = 15): Collection
    {
        $products = Product::query()
            ->with('createdByShop:id,name')
            ->when($search, fn ($query) => $query->where(fn ($query) => $query
                ->whereLike('products.name', "%{$search}%")
                ->orWhereLike('products.sku', "%{$search}%")))
            ->orderBy('products.name')
            ->limit($limit)
            ->get();

        $reserved = $this->reservedByProduct($products->pluck('id')->all());

        return $products->each(fn (Product $product) => $product->setAttribute('reserved_stock', (int) ($reserved[$product->id] ?? 0)));
    }

    public function generateAdjustmentNo(): string
    {
        do {
            $adjustmentNo = 'ADJ-'.now()->format('ymd').'-'.str_pad((string) random_int(0, 9999), 4, '0', STR_PAD_LEFT);
        } while (StockAdjustment::withoutGlobalScopes()->where('adjustment_no', $adjustmentNo)->exists());

        return $adjustmentNo;
    }

    /**
     * Raise or lower a product's stock and keep a record of the before/after balance.
     *
     * A decrease cannot take the stock below zero, nor below the units already allocated to other shops.
     *
     * @param  array{product_id: int, type: string, quantity: int, adjustment_date?: ?string, reason?: ?string, note?: ?string, created_by: int}  $data
     */
    public function create(array $data): StockAdjustment
    {
        return DB::transaction(function () use ($data): StockAdjustment {
            $product = Product::query()->whereKey($data['product_id'])->lockForUpdate()->first();

            if ($product === null) {
                throw ValidationException::withMessages(['product_id' => 'Product not found.']);
            }

            $before = (int) $product->stock;
            $quantity = (int) $data['quantity'];
            $isDecrease = $data['type'] === StockAdjustment::TYPE_DECREASE;

            if ($isDecrease) {
                $reserved = (int) ($this->reservedByProduct([$product->id])[$product->id] ?? 0);
                $removable = max($before - $reserved, 0);

                if ($quantity > $removable) {
                    throw ValidationException::withMessages(['quantity' => "Only {$removable} of {$product->name} can be removed."]);
                }
            }

            $after = $isDecrease ? $before - $quantity : $before + $quantity;
            $product->update(['stock' => $after]);

            return StockAdjustment::create([
                'adjustment_no' => $this->generateAdjustmentNo(),
                'adjustment_date' => $data['adjustment_date'] ?? now()->toDateString(),
                'product_id' => $product->id,
                'shop_id' => $product->created_by_shop_id,
                'product_name' => $product->name,
                'product_sku' => $product->sku,
                'type' => $data['type'],
                'quantity' => $quantity,
                'stock_before' => $before,
                'stock_after' => $after,
                'reason' => $data['reason'] ?? null,
                'note' => $data['note'] ?? null,
                'created_by' => $data['created_by'],
            ])->load(self::WITH);
        });
    }

    /**
     * Units handed to other shops and not yet sold, per product.
     *
     * @param  list<int>  $productIds
     * @return \Illuminate\Support\Collection<int, mixed>
     */
    private function reservedByProduct(array $productIds): \Illuminate\Support\Collection
    {
        return ProductAllocation::query()
            ->whereIn('product_id', $productIds)
            ->selectRaw('product_id, SUM(quantity - sold_quantity) as reserved')
            ->groupBy('product_id')
            ->pluck('reserved', 'product_id');
    }
}
