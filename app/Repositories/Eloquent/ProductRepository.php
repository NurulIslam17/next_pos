<?php

namespace App\Repositories\Eloquent;

use App\Models\ManagerShopScope;
use App\Models\Product;
use App\Models\ProductAllocation;
use App\Repositories\Contracts\ProductRepositoryInterface;
use Illuminate\Contracts\Pagination\LengthAwarePaginator;
use Illuminate\Database\Eloquent\Collection;

class ProductRepository extends BaseRepository implements ProductRepositoryInterface
{
    public function __construct(Product $model)
    {
        parent::__construct($model);
    }

    public function skuExists(string $sku): bool
    {
        return $this->model->withoutGlobalScope(ManagerShopScope::class)->where('sku', $sku)->exists();
    }

    public function allForShop(?int $shopId = null, ?int $limit = null, bool $random = false): Collection
    {
        $products = $this->model
            ->withoutGlobalScope(ManagerShopScope::class)
            ->with(['images', 'createdByShop'])
            ->when($shopId, fn ($q) => $q->sellableByShop($shopId))
            ->when($random, fn ($q) => $q->inRandomOrder(), fn ($q) => $q->orderBy('name'))
            ->when($limit, fn ($q) => $q->limit($limit))
            ->get();

        if ($shopId) {
            $this->describeSellableStock($products, $shopId);
        }

        return $products;
    }

    /**
     * Tell the shop how many units of each product it can sell: its own stock minus what it has handed to other
     * shops, or, for a product transferred in, the units still allocated to it.
     *
     * @param  Collection<int, Product>  $products
     */
    private function describeSellableStock(Collection $products, int $shopId): void
    {
        $reserved = ProductAllocation::query()
            ->whereIn('product_id', $products->modelKeys())
            ->selectRaw('product_id, SUM(quantity - sold_quantity) as reserved')
            ->groupBy('product_id')
            ->pluck('reserved', 'product_id');
        $allocations = ProductAllocation::query()->where('shop_id', $shopId)->get()->keyBy('product_id');

        foreach ($products as $product) {
            $isOwn = (int) $product->created_by_shop_id === $shopId;
            $held = (int) ($reserved[$product->id] ?? 0);

            $product->setAttribute('reserved_stock', $isOwn ? $held : null);
            $product->setAttribute('sellable_stock', $isOwn
                ? max($product->stock - $held, 0)
                : min($product->stock, $allocations[$product->id]?->remaining() ?? 0));
            $product->setAttribute('on_behalf_of', $isOwn ? null : $product->createdByShop?->name);
        }
    }

    public function search(?string $term, int $perPage = 15, ?int $categoryId = null, ?int $shopId = null, ?string $fromDate = null, ?string $toDate = null): LengthAwarePaginator
    {
        $query = $this->model
            ->withSoldQuantity()
            ->with(['category', 'brand', 'supplier', 'createdByShop', 'images'])
            ->when($term, fn ($q) => $q->where(fn ($q) => $q->where('name', 'like', "%{$term}%")->orWhere('sku', 'like', "%{$term}%")))
            ->when($categoryId, fn ($q) => $q->where('category_id', $categoryId))
            ->when($shopId, fn ($q) => $q->where('created_by_shop_id', $shopId))
            ->when($fromDate, fn ($q) => $q->whereDate('created_at', '>=', $fromDate))
            ->when($toDate, fn ($q) => $q->whereDate('created_at', '<=', $toDate))
            ->latest();

        return $query->paginate($perPage > 0 ? $perPage : max($query->count(), 1));
    }
}
