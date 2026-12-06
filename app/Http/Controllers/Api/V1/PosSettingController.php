<?php

namespace App\Http\Controllers\Api\V1;

use App\Http\Controllers\Controller;
use App\Http\Requests\PosSetting\UpdatePosSettingRequest;
use App\Models\PosSetting;
use App\Traits\ApiResponse;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class PosSettingController extends Controller
{
    use ApiResponse;

    public function show(Request $request): JsonResponse
    {
        return $this->success($this->payload(PosSetting::forShop($this->resolveShopId($request))));
    }

    public function update(UpdatePosSettingRequest $request): JsonResponse
    {
        $setting = PosSetting::saveForShop($this->resolveShopId($request), $request->safe()->except('shop_id'));

        return $this->success($this->payload($setting), 'POS settings updated');
    }

    /**
     * A shop user is locked to their own shop; head-office users pick one (none = default settings).
     */
    private function resolveShopId(Request $request): ?int
    {
        if ($request->user()->hasRole('manager') || $request->user()->shop_id !== null) {
            return $request->user()->shop_id;
        }

        $request->validate(['shop_id' => ['nullable', 'integer', 'exists:shops,id']]);

        return $request->integer('shop_id') ?: null;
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
