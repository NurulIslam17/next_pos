<?php

namespace App\Http\Resources;

use App\Models\TransferItem;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

class TransferResource extends JsonResource
{
    /** @return array<string, mixed> */
    public function toArray(Request $request): array
    {
        return [
            'id' => $this->id,
            'transfer_no' => $this->transfer_no,
            'transfer_date' => $this->transfer_date?->toDateString(),
            'from_shop_id' => $this->from_shop_id,
            'from_shop_name' => $this->fromShop?->name,
            'to_shop_id' => $this->to_shop_id,
            'to_shop_name' => $this->toShop?->name,
            'note' => $this->note,
            'created_by_name' => $this->creator?->name,
            'total_quantity' => $this->items->sum('quantity'),
            'items' => $this->items->map(fn (TransferItem $item): array => [
                'id' => $item->id,
                'product_id' => $item->product_id,
                'product_name' => $item->product_name,
                'product_sku' => $item->product_sku,
                'quantity' => $item->quantity,
                'cost_price' => $item->cost_price,
                'price' => $item->price,
                'stock_before' => $item->stock_before,
            ])->values()->all(),
            'created_at' => $this->created_at,
        ];
    }
}
