<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Attributes\Fillable;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

#[Fillable(['category_id', 'brand_id', 'supplier_id', 'created_by_shop_id', 'name', 'sku', 'cost_price', 'price', 'stock', 'stock_alert', 'vat', 'vat_type', 'note', 'is_active', 'is_new'])]
class Product extends Model
{
    protected static function booted(): void
    {
        static::addGlobalScope(new ManagerShopScope);
    }

    protected function casts(): array
    {
        return [
            'cost_price' => 'decimal:2',
            'price' => 'decimal:2',
            'stock' => 'integer',
            'stock_alert' => 'integer',
            'vat' => 'decimal:2',
            'is_active' => 'boolean',
            'is_new' => 'boolean',
        ];
    }

    public function createdByShop(): BelongsTo
    {
        return $this->belongsTo(Shop::class, 'created_by_shop_id');
    }

    public function allocations(): HasMany
    {
        return $this->hasMany(ProductAllocation::class);
    }

    /**
     * Products a shop can sell: its own, plus those another shop has transferred to it with units left.
     *
     * @param  Builder<Product>  $query
     */
    public function scopeSellableByShop(Builder $query, int $shopId): void
    {
        $query->where(fn (Builder $query) => $query
            ->where('products.created_by_shop_id', $shopId)
            ->orWhereIn('products.id', ProductAllocation::query()
                ->where('shop_id', $shopId)
                ->whereColumn('quantity', '>', 'sold_quantity')
                ->select('product_id')));
    }

    public function category(): BelongsTo
    {
        return $this->belongsTo(Category::class);
    }

    public function brand(): BelongsTo
    {
        return $this->belongsTo(Brand::class);
    }

    public function supplier(): BelongsTo
    {
        return $this->belongsTo(Supplier::class);
    }

    public function saleItems(): HasMany
    {
        return $this->hasMany(SaleItem::class);
    }

    /**
     * Adds `sold_quantity`: units sold across every shop, leaving out returned sales (their stock came back).
     *
     * @param  Builder<Product>  $query
     */
    public function scopeWithSoldQuantity(Builder $query): void
    {
        $query->withSum(['saleItems as sold_quantity' => fn (Builder $items) => $items
            ->whereHas('sale', fn (Builder $sale) => $sale->withoutGlobalScopes()->where('status', '!=', 'returned'))], 'quantity');
    }

    public function images(): HasMany
    {
        return $this->hasMany(ProductImage::class)->orderBy('sort_order')->orderBy('id');
    }
}
