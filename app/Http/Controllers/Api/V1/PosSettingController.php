<?php

namespace App\Http\Controllers\Api\V1;

use App\Http\Controllers\Controller;
use App\Http\Requests\PosSetting\UpdatePosSettingRequest;
use App\Models\PosSetting;
use App\Traits\ApiResponse;
use Illuminate\Http\JsonResponse;

class PosSettingController extends Controller
{
    use ApiResponse;

    public function show(): JsonResponse
    {
        return $this->success($this->payload(PosSetting::current()));
    }

    public function update(UpdatePosSettingRequest $request): JsonResponse
    {
        $setting = PosSetting::current();
        $setting->update($request->validated());

        return $this->success($this->payload($setting->refresh()), 'POS settings updated');
    }

    /** @return array<string, mixed> */
    private function payload(PosSetting $setting): array
    {
        return $setting->only([
            'invoice_width_mm',
            'font_size',
            'line_height',
            'font_weight',
            'letter_spacing',
            'padding_left_mm',
            'padding_right_mm',
            'footer_text',
        ]);
    }
}
