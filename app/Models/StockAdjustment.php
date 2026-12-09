<?php

namespace App\Models;

use Database\Factories\StockAdjustmentFactory;
use Illuminate\Database\Eloquent\Attributes\Fillable;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

#[Fillable(['adjustment_no', 'adjustment_date', 'product_id', 'shop_id', 'product_name', 'product_sku', 'type', 'quantity', 'stock_before', 'stock_after', 'reason', 'note', 'created_by'])]
class StockAdjustment extends Model
{
    /** @use HasFactory<StockAdjustmentFactory> */
    use HasFactory;

    public const TYPE_INCREASE = 'increase';

    public const TYPE_DECREASE = 'decrease';

    protected static function booted(): void
    {
        static::addGlobalScope(new ManagerStockAdjustmentShopScope);
    }

    /** @return array<string, string> */
    protected function casts(): array
    {
        return [
            'adjustment_date' => 'date',
            'quantity' => 'integer',
            'stock_before' => 'integer',
            'stock_after' => 'integer',
        ];
    }

    public function product(): BelongsTo
    {
        return $this->belongsTo(Product::class)->withoutGlobalScopes();
    }

    public function shop(): BelongsTo
    {
        return $this->belongsTo(Shop::class);
    }

    public function creator(): BelongsTo
    {
        return $this->belongsTo(User::class, 'created_by');
    }
}
