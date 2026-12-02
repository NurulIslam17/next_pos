<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class PosSetting extends Model
{
    /** @var list<string> */
    protected $fillable = [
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
     * The shop-wide settings row, created from the column defaults on first use.
     */
    public static function current(): self
    {
        return static::query()->firstOrCreate([])->refresh();
    }
}
