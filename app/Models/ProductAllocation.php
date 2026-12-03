<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Attributes\Fillable;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

/**
 * A quantity of one shop's product that another shop has been given to sell.
 * The stock itself stays on the product; selling raises sold_quantity and lowers that stock.
 */
#[Fillable(['shop_id', 'product_id', 'quantity', 'sold_quantity'])]
class ProductAllocation extends Model
{
    protected function casts(): array
    {
        return [
            'quantity' => 'integer',
            'sold_quantity' => 'integer',
        ];
    }

    public function remaining(): int
    {
        return max($this->quantity - $this->sold_quantity, 0);
    }

    public function shop(): BelongsTo
    {
        return $this->belongsTo(Shop::class);
    }

    public function product(): BelongsTo
    {
        return $this->belongsTo(Product::class)->withoutGlobalScopes();
    }
}
