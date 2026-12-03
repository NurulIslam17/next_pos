<?php

namespace App\Http\Controllers\Api\V1;

use App\Http\Controllers\Controller;
use App\Http\Requests\Transfer\StoreTransferRequest;
use App\Http\Resources\TransferResource;
use App\Services\TransferService;
use App\Traits\ApiResponse;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Validation\ValidationException;

class TransferController extends Controller
{
    use ApiResponse;

    public function __construct(protected TransferService $transfers) {}

    public function index(Request $request): JsonResponse
    {
        $filters = $request->validate([
            'search' => ['nullable', 'string', 'max:255'],
            'date_from' => ['nullable', 'date_format:Y-m-d'],
            'date_to' => ['nullable', 'date_format:Y-m-d', 'after_or_equal:date_from'],
            'shop_id' => ['nullable', 'integer', 'exists:shops,id'],
            'page' => ['nullable', 'integer', 'min:1'],
            'per_page' => ['nullable', 'integer', 'min:1', 'max:100'],
        ]);

        $transfers = $this->transfers->list(
            (int) ($filters['per_page'] ?? 10),
            isset($filters['search']) ? trim($filters['search']) : null,
            $filters['date_from'] ?? null,
            $filters['date_to'] ?? null,
            isset($filters['shop_id']) ? (int) $filters['shop_id'] : null,
        );

        return $this->paginated(TransferResource::collection($transfers));
    }

    public function show(int $transfer): JsonResponse
    {
        return $this->success(new TransferResource($this->transfers->get($transfer)));
    }

    public function store(StoreTransferRequest $request): JsonResponse
    {
        $fromShopId = $request->user()->hasRole('manager')
            ? $request->user()->shop_id
            : $request->integer('from_shop_id');

        if (! $fromShopId) {
            throw ValidationException::withMessages(['from_shop_id' => 'Choose the shop to transfer from.']);
        }

        return $this->created(new TransferResource($this->transfers->create([
            ...$request->validated(),
            'from_shop_id' => $fromShopId,
            'created_by' => $request->user()->id,
        ])), 'Stock transferred');
    }
}
