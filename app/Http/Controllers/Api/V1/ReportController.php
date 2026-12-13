<?php

namespace App\Http\Controllers\Api\V1;

use App\Http\Controllers\Controller;
use App\Http\Resources\PurchaseReportResource;
use App\Http\Resources\RegistrarReportResource;
use App\Http\Resources\SalesReportResource;
use App\Http\Resources\SalesReturnReportResource;
use App\Http\Resources\StockReportResource;
use App\Services\DailyRegistrarPdfService;
use App\Services\ReportExportService;
use App\Services\ReportService;
use App\Traits\ApiResponse;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;
use Symfony\Component\HttpFoundation\StreamedResponse;

class ReportController extends Controller
{
    use ApiResponse;

    public function __construct(
        protected ReportService $reports,
        protected ReportExportService $exporter,
        protected DailyRegistrarPdfService $dailyRegistrarPdf,
    ) {}

    public function stocks(Request $request): JsonResponse
    {
        $filters = $this->validateFilters($request, [
            'stock_status' => ['nullable', Rule::in(['all', 'in', 'low', 'out'])],
        ]);

        $report = $this->reports->stocks($filters);

        return $this->paginated(
            StockReportResource::collection($report['paginator']),
            'Success',
            ['summary' => $report['summary']],
        );
    }

    public function purchases(Request $request): JsonResponse
    {
        $filters = $this->validateFilters($request, [
            'status' => ['nullable', Rule::in(['all', 'pending', 'approved'])],
        ]);

        $report = $this->reports->purchases($filters);

        return $this->paginated(
            PurchaseReportResource::collection($report['paginator']),
            'Success',
            ['summary' => $report['summary']],
        );
    }

    public function sales(Request $request): JsonResponse
    {
        $filters = $this->validateFilters($request, [
            'status' => ['nullable', Rule::in(['all', 'completed', 'returned'])],
        ]);

        $report = $this->reports->sales($filters);

        return $this->paginated(
            SalesReportResource::collection($report['paginator']),
            'Success',
            ['summary' => $report['summary']],
        );
    }

    public function salesReturns(Request $request): JsonResponse
    {
        $report = $this->reports->salesReturns($this->validateFilters($request));

        return $this->paginated(
            SalesReturnReportResource::collection($report['paginator']),
            'Success',
            ['summary' => $report['summary']],
        );
    }

    public function registrar(Request $request): JsonResponse
    {
        $report = $this->reports->registrar($this->validateFilters($request));

        return $this->paginated(
            RegistrarReportResource::collection($report['paginator']),
            'Success',
            ['summary' => $report['summary']],
        );
    }

    public function dailyRegistrar(Request $request): JsonResponse
    {
        $filters = $this->validateFilters($request, [
            'date' => ['nullable', 'date_format:Y-m-d'],
        ]);
        $filters['date'] = $filters['date'] ?? now()->toDateString();

        return $this->success($this->reports->dailyRegistrar($filters));
    }

    public function exportDailyRegistrarPdf(Request $request): StreamedResponse
    {
        $filters = $this->validateFilters($request, [
            'date' => ['nullable', 'date_format:Y-m-d'],
        ]);
        $filters['date'] = $filters['date'] ?? now()->toDateString();

        $report = $this->reports->dailyRegistrar($filters);
        $content = $this->dailyRegistrarPdf->generate($report, $filters);
        $name = 'daily-registrar-report-'.$filters['date'];
        if (($filters['shop_id'] ?? null) !== null) {
            $name .= '-shop-'.$filters['shop_id'];
        }

        return response()->streamDownload(function () use ($content): void {
            echo $content;
        }, $name.'.pdf', ['Content-Type' => 'application/pdf']);
    }

    public function exportStocks(Request $request): StreamedResponse
    {
        $filters = $this->validateFilters($request, [
            'stock_status' => ['nullable', Rule::in(['all', 'in', 'low', 'out'])],
        ]);

        $content = $this->exporter->stocksXlsx($filters);
        $name = $this->exportFilename('stocks', $filters, 'xlsx');

        return response()->streamDownload(function () use ($content): void {
            echo $content;
        }, $name, [
            'Content-Type' => 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        ]);
    }

    public function exportPurchases(Request $request): StreamedResponse
    {
        $filters = $this->validateFilters($request, [
            'status' => ['nullable', Rule::in(['all', 'pending', 'approved'])],
        ]);

        $content = $this->exporter->purchasesXlsx($filters);
        $name = $this->exportFilename('purchases', $filters, 'xlsx');

        return response()->streamDownload(function () use ($content): void {
            echo $content;
        }, $name, [
            'Content-Type' => 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        ]);
    }

    public function exportSales(Request $request): StreamedResponse
    {
        $filters = $this->validateFilters($request, [
            'status' => ['nullable', Rule::in(['all', 'completed', 'returned'])],
        ]);

        $content = $this->exporter->salesXlsx($filters);
        $name = $this->exportFilename('sales', $filters, 'xlsx');

        return response()->streamDownload(function () use ($content): void {
            echo $content;
        }, $name, [
            'Content-Type' => 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        ]);
    }

    public function exportSalesReturns(Request $request): StreamedResponse
    {
        $filters = $this->validateFilters($request);
        $content = $this->exporter->salesReturnsXlsx($filters);
        $name = $this->exportFilename('sales-returns', $filters, 'xlsx');

        return response()->streamDownload(function () use ($content): void {
            echo $content;
        }, $name, [
            'Content-Type' => 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        ]);
    }

    public function exportRegistrar(Request $request): StreamedResponse
    {
        $filters = $this->validateFilters($request);
        $content = $this->exporter->registrarXlsx($filters);
        $name = $this->exportFilename('registrar', $filters, 'xlsx');

        return response()->streamDownload(function () use ($content): void {
            echo $content;
        }, $name, [
            'Content-Type' => 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        ]);
    }

    private function exportFilename(string $report, array $filters, string $extension = 'csv'): string
    {
        $parts = [$report, 'report', 'exported-'.now()->toDateString()];

        if (isset($filters['date_from'])) {
            $parts[] = 'from-'.$filters['date_from'];
        }

        if (isset($filters['date_to'])) {
            $parts[] = 'to-'.$filters['date_to'];
        }

        return implode('-', $parts).'.'.$extension;
    }

    private function validateFilters(Request $request, array $rules = []): array
    {
        $filters = $request->validate(array_merge([
            'shop_id' => ['nullable', 'integer', Rule::exists('shops', 'id')],
            'search' => ['nullable', 'string', 'max:255'],
            'date_from' => ['nullable', 'date_format:Y-m-d'],
            'date_to' => ['nullable', 'date_format:Y-m-d', 'after_or_equal:date_from'],
            'page' => ['nullable', 'integer', 'min:1'],
            'per_page' => ['nullable', 'integer', 'min:1', 'max:100'],
        ], $rules));

        $user = $request->user();
        if ($user?->hasRole('manager')) {
            $filters['shop_id'] = $user->shop_id;
        }

        return $filters;
    }
}
