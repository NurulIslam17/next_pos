<?php

namespace App\Models;

use Database\Factories\SaleFactory;
use Illuminate\Database\Eloquent\Attributes\Fillable;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

#[Fillable([
    'sale_no', 'sale_date', 'customer_id', 'shop_id', 'seller_shop_id', 'payment_type_id', 'reference_no', 'note',
    'subtotal', 'discount', 'vat', 'total', 'paid_amount', 'due_amount', 'status',
    'refund_amount', 'return_reason', 'returned_at', 'created_by',
])]
class Sale extends Model
{
    /** @use HasFactory<SaleFactory> */
    use HasFactory;

    protected static function booted(): void
    {
        static::addGlobalScope(new ManagerSaleShopScope);
    }

    protected function casts(): array
    {
        return [
            'sale_date' => 'date',
            'subtotal' => 'decimal:2',
            'discount' => 'decimal:2',
            'vat' => 'decimal:2',
            'total' => 'decimal:2',
            'paid_amount' => 'decimal:2',
            'due_amount' => 'decimal:2',
            'refund_amount' => 'decimal:2',
            'returned_at' => 'datetime',
        ];
    }

    public function items(): HasMany
    {
        return $this->hasMany(SaleItem::class);
    }

    public function customer(): BelongsTo
    {
        return $this->belongsTo(Customer::class);
    }

    /**
     * Narrow a manager's view to sales that belong to their own shop, leaving out sales they only helped
     * sell for another shop. Used by the dashboard and reports so totals count each shop's own sales.
     *
     * @param  Builder<Sale>  $query
     */
    public function scopeOwnedByCurrentShop(Builder $query): void
    {
        $user = auth()->user();

        if ($user instanceof User && $user->hasRole('manager')) {
            $query->where($this->qualifyColumn('shop_id'), $user->shop_id ?? -1);
        }
    }

    public function shop(): BelongsTo
    {
        return $this->belongsTo(Shop::class);
    }

    /**
     * The shop that only helped sell products owned by shop(); null for ordinary sales.
     */
    public function sellerShop(): BelongsTo
    {
        return $this->belongsTo(Shop::class, 'seller_shop_id');
    }

    public function paymentType(): BelongsTo
    {
        return $this->belongsTo(PaymentType::class);
    }

    public function creator(): BelongsTo
    {
        return $this->belongsTo(User::class, 'created_by');
    }
}
