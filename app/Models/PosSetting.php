<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class PosSetting extends Model
{
    /** @var list<string> */
    protected $fillable = [
        'shop_id',
        'invoice_width_mm',
        'font_size',
        'line_height',
        'font_weight',
        'letter_spacing',
        'padding_left_mm',
        'padding_right_mm',
        'footer_text',
    ];

    /** @return array<string, string> */
    protected function casts(): array
    {
        return [
            'invoice_width_mm' => 'float',
            'font_size' => 'float',
            'line_height' => 'float',
            'font_weight' => 'integer',
            'letter_spacing' => 'float',
            'padding_left_mm' => 'float',
            'padding_right_mm' => 'float',
        ];
    }

    /**
     * The settings for one shop, falling back to the default row (shop_id null)
     * for a shop that has not saved its own layout yet.
     */
    public static function forShop(?int $shopId): self
    {
        if ($shopId !== null) {
            $own = static::query()->where('shop_id', $shopId)->first();

            if ($own !== null) {
                return $own;
            }
        }

        return static::query()->firstOrCreate(['shop_id' => null])->refresh();
    }

    /**
     * Saves a shop's own layout, creating its row on first save (null edits the default row).
     *
     * @param  array<string, mixed>  $values
     */
    public static function saveForShop(?int $shopId, array $values): self
    {
        return static::query()->updateOrCreate(['shop_id' => $shopId], $values)->refresh();
    }
}
