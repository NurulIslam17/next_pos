<?php

namespace App\Http\Controllers\Api\V1;

use App\Http\Controllers\Controller;
use App\Http\Requests\StockAdjustment\StoreStockAdjustmentRequest;
use App\Http\Resources\ProductResource;
use App\Http\Resources\StockAdjustmentResource;
use App\Services\StockAdjustmentService;
use App\Traits\ApiResponse;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class StockAdjustmentController extends Controller
{
    use ApiResponse;

    public function __construct(protected StockAdjustmentService $adjustments) {}

    public function index(Request $request): JsonResponse
    {
        $filters = $request->validate([
            'search' => ['nullable', 'string', 'max:255'],
            'date_from' => ['nullable', 'date_format:Y-m-d'],
            'date_to' => ['nullable', 'date_format:Y-m-d', 'after_or_equal:date_from'],
            'type' => ['nullable', 'string', 'in:increase,decrease'],
            'page' => ['nullable', 'integer', 'min:1'],
            'per_page' => ['nullable', 'integer', 'min:1', 'max:100'],
        ]);

        $adjustments = $this->adjustments->list(
            (int) ($filters['per_page'] ?? 10),
            isset($filters['search']) ? trim($filters['search']) : null,
            $filters['date_from'] ?? null,
            $filters['date_to'] ?? null,
            $filters['type'] ?? null,
        );

        return $this->paginated(StockAdjustmentResource::collection($adjustments));
    }

    public function products(Request $request): JsonResponse
    {
        $filters = $request->validate(['search' => ['nullable', 'string', 'max:255']]);

        return $this->success(ProductResource::collection(
            $this->adjustments->searchProducts(isset($filters['search']) ? trim($filters['search']) : null)
        ));
    }

    public function store(StoreStockAdjustmentRequest $request): JsonResponse
    {
        return $this->created(new StockAdjustmentResource($this->adjustments->create([
            ...$request->validated(),
            'created_by' => $request->user()->id,
        ])), 'Stock adjusted');
    }
}
