<?php

namespace App\Http\Requests\PosSetting;

use Illuminate\Foundation\Http\FormRequest;

class UpdatePosSettingRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    /** @return array<string, mixed> */
    public function rules(): array
    {
        return [
            'shop_id' => ['nullable', 'integer', 'exists:shops,id'],
            'invoice_width_mm' => ['required', 'numeric', 'between:30,120'],
            'font_size' => ['required', 'numeric', 'between:3,20'],
            'line_height' => ['required', 'numeric', 'between:0.8,3'],
            'font_weight' => ['required', 'integer', 'in:400,500,600,700,800,900'],
            'letter_spacing' => ['required', 'numeric', 'between:0,3'],
            'padding_left_mm' => ['required', 'numeric', 'between:0,20'],
            'padding_right_mm' => ['required', 'numeric', 'between:0,20'],
            'footer_text' => ['nullable', 'string', 'max:255'],
        ];
    }
}
