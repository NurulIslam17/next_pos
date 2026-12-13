<?php

namespace App\Services;

use App\Http\Resources\PurchaseReportResource;
use App\Http\Resources\RegistrarReportResource;
use App\Http\Resources\SalesReportResource;
use App\Http\Resources\SalesReturnReportResource;
use App\Http\Resources\StockReportResource;
use App\Models\Sale;
use App\Models\SaleItem;
use Illuminate\Support\Carbon;
use Illuminate\Support\Collection;

class ReportExportService
{
    private const COLUMNS = [
        'stocks' => [
            'SKU' => 'sku',
            'Product' => 'name',
            'Category' => 'category_name',
            'Shop' => 'shop_name',
            'Cost Price' => 'cost_price',
            'Price' => 'price',
            'Stock' => 'stock',
            'Alert Level' => 'stock_alert',
            'Stock Value' => 'stock_value',
            'Status' => 'stock_status',
        ],
        'purchases' => [
            'Purchase No' => 'purchase_no',
            'Date' => 'purchase_date',
            'Supplier' => 'supplier_name',
            'Shop' => 'shop_name',
            'Payment Type' => 'payment_type_name',
            'Subtotal' => 'subtotal',
            'Discount' => 'discount',
            'VAT' => 'vat',
            'Total' => 'total',
            'Paid' => 'paid_amount',
            'Due' => 'due_amount',
            'Items' => 'item_count',
        ],
        'sales' => [
            'Sale No' => 'sale_no',
            'Date' => 'sale_date',
            'Customer' => 'customer_name',
            'Shop' => 'shop_name',
            'Payment Type' => 'payment_type_name',
            'Subtotal' => 'subtotal',
            'Discount' => 'discount',
            'VAT' => 'vat',
            'Total' => 'total',
            'Paid' => 'paid_amount',
            'Due' => 'due_amount',
            'Items' => 'item_count',
            'Status' => 'status',
            'Refund' => 'refund_amount',
            'Returned At' => 'returned_at',
        ],
        'sales-returns' => [
            'Sale No' => 'sale_no',
            'Sale Date' => 'sale_date',
            'Returned At' => 'returned_at',
            'Customer' => 'customer_name',
            'Shop' => 'shop_name',
            'Payment Type' => 'payment_type_name',
            'Items' => 'item_count',
            'Total' => 'total',
            'Refund' => 'refund_amount',
            'Reason' => 'return_reason',
        ],
        'registrar' => [
            'Date' => 'date',
            'Type' => 'type',
            'Reference No' => 'reference_no',
            'Party' => 'party_name',
            'Shop' => 'shop_name',
            'Items' => 'item_count',
            'Subtotal' => 'subtotal',
            'Discount' => 'discount',
            'VAT' => 'vat',
            'Total' => 'total',
            'Paid' => 'paid_amount',
            'Due' => 'due_amount',
            'Status' => 'status',
            'Net' => 'net_amount',
        ],
    ];

    private const REGISTRAR_TOTAL_FIELDS = [
        'item_count' => 'item_count',
        'subtotal' => 'subtotal',
        'discount' => 'discount',
        'vat' => 'vat',
        'total' => 'total',
        'paid_amount' => 'paid_amount',
        'due_amount' => 'due_amount',
        'net_amount' => 'net_amount',
    ];

    private const RESOURCES = [
        'stocks' => StockReportResource::class,
        'purchases' => PurchaseReportResource::class,
        'sales' => SalesReportResource::class,
        'sales-returns' => SalesReturnReportResource::class,
        'registrar' => RegistrarReportResource::class,
    ];

    public function __construct(
        protected ReportService $reports,
        protected SalesReportXlsxExporter $salesXlsxExporter,
        protected TableXlsxExporter $tableXlsxExporter,
    ) {}

    public function salesXlsx(array $filters): string
    {
        $rows = $this->reports->rows('sales', $filters);

        return $this->salesXlsxExporter->export($rows, $filters);
    }

    public function purchasesXlsx(array $filters): string
    {
        return $this->tableXlsx('purchases', 'Purchase Report', 'Purchase No', [
            'Subtotal' => 'subtotal',
            'Discount' => 'discount',
            'VAT' => 'vat',
            'Total' => 'total',
            'Paid' => 'paid_amount',
            'Due' => 'due_amount',
            'Items' => 'item_count',
        ], $filters);
    }

    public function stocksXlsx(array $filters): string
    {
        return $this->tableXlsx('stocks', 'Stock Report', 'SKU', [
            'Stock' => 'stock',
            'Stock Value' => 'stock_value',
        ], $filters);
    }

    public function salesReturnsXlsx(array $filters): string
    {
        return $this->tableXlsx('sales-returns', 'Sales Return Report', 'Sale No', [
            'Items' => 'item_count',
            'Total' => 'total',
            'Refund' => 'refund_amount',
        ], $filters);
    }

    /**
     * A plain worksheet of a report's columns with a numbered first column and a totals row.
     *
     * @param  array<string, string>  $totals  header => resource key to sum in the last row
     * @param  array<string, mixed>  $filters
     */
    private function tableXlsx(string $report, string $title, string $totalLabelHeader, array $totals, array $filters): string
    {
        $columns = self::COLUMNS[$report];
        $records = $this->reports->rows($report, $filters)->map(fn ($row): array => $this->resourceData($report, $row));

        $dataRows = [];
        foreach ($records as $index => $data) {
            $line = [$index + 1];
            foreach (array_values($columns) as $key) {
                $line[] = $this->xlsxValue($key, $data[$key] ?? null);
            }
            $dataRows[] = $line;
        }

        $headers = array_merge(['SL'], array_keys($columns));
        $footer = [];
        foreach ($headers as $header) {
            $footer[] = match (true) {
                $header === $totalLabelHeader => 'Total',
                isset($totals[$header]) => in_array($totals[$header], ['item_count', 'stock'], true)
                    ? (int) $records->sum($totals[$header])
                    : round((float) $records->sum($totals[$header]), 2),
                default => '',
            };
        }

        return $this->tableXlsxExporter->export($title, $headers, $dataRows, $footer);
    }

    public function registrarXlsx(array $filters): string
    {
        $rows = $this->reports->rows('registrar', $filters);
        $columns = self::COLUMNS['registrar'];

        $dataRows = [];
        foreach ($rows as $index => $row) {
            $data = $this->resourceData('registrar', $row);
            $line = [$index + 1];
            foreach (array_values($columns) as $key) {
                $line[] = $this->xlsxValue($key, $data[$key] ?? null);
            }
            $dataRows[] = $line;
        }

        $headers = array_merge(['SL'], array_keys($columns));
        $footer = $this->registrarFooterRow($rows);

        return $this->tableXlsxExporter->export('Registrar Report', $headers, $dataRows, $footer);
    }

    private function registrarFooterRow(Collection $rows): array
    {
        $sum = fn (string $key): float => round((float) $rows->sum($key), 2);

        return [
            '',
            'Total',
            '',
            '',
            '',
            '',
            (int) $rows->sum('item_count'),
            $sum('subtotal'),
            $sum('discount'),
            $sum('vat'),
            $sum('total'),
            $sum('paid_amount'),
            $sum('due_amount'),
            '',
            $sum('net_amount'),
        ];
    }

    private function xlsxValue(string $key, mixed $value): mixed
    {
        if ($value === null || $value === '') {
            return '';
        }

        $numericKeys = ['item_count', 'subtotal', 'discount', 'vat', 'total', 'paid_amount', 'due_amount', 'net_amount', 'refund_amount', 'cost_price', 'price', 'stock', 'stock_alert', 'stock_value'];
        if (in_array($key, $numericKeys, true)) {
            $n = (float) $value;
            if (fmod($n, 1.0) === 0.0 && $key === 'item_count') {
                return (int) $n;
            }

            return round($n, 2);
        }

        return (string) $value;
    }

    private function totalRow(Collection $rows, array $fields, array $columns): array
    {
        $row = array_fill(0, count($columns), '');
        $row[0] = 'Total';

        foreach (array_values($columns) as $index => $key) {
            if (! array_key_exists($key, $fields)) {
                continue;
            }

            $sum = (float) $rows->sum($fields[$key]);
            $row[$index] = $key === 'item_count'
                ? (string) (int) $sum
                : number_format($sum, 2, '.', '');
        }

        return $row;
    }

    private function salesCsv(Collection $sales, array $filters): string
    {
        $handle = fopen('php://temp', 'w+');
        fwrite($handle, "\xEF\xBB\xBF");

        fputcsv($handle, ['Detailed Sale Report']);
        fputcsv($handle, ['Date: '.$this->salesDateRange($sales, $filters)]);
        fputcsv($handle, ['User: All']);
        fputcsv($handle, []);
        fputcsv($handle, ['Sale Report:']);
        fputcsv($handle, ['SN', 'Date', 'Invoice No', 'Customer', 'Item Details', '', '', '', '', '', '', 'Subtotal', 'Discount', 'VAT', 'G.Total']);
        fputcsv($handle, ['', '', '', '', 'Code', 'Name', 'Purchase Price', 'Selling Price', 'Discount', 'Qty', 'VAT', '', '', '', '']);
        fputcsv($handle, ['', '', '', '', '', '(Serial)', '', '', '', '', '', '', '', '', '']);

        $firstDataRow = 9;
        $lastDataRow = $firstDataRow - 1;
        $serial = 1;

        foreach ($sales as $sale) {
            $items = $sale->relationLoaded('items') ? $sale->items : collect();

            if ($items->isEmpty()) {
                fputcsv($handle, [
                    $serial,
                    $this->saleDate($sale),
                    $sale->sale_no,
                    $sale->customer?->name ?? '',
                    '', '', '', '', '', '', '',
                    $this->number($sale->subtotal),
                    $this->number($sale->discount),
                    $this->number($sale->vat),
                    $this->number($sale->total),
                ]);
                $lastDataRow++;
                $serial++;

                continue;
            }

            foreach ($items as $item) {
                $isFirstItem = $item === $items->first();

                fputcsv($handle, [
                    $isFirstItem ? $serial : '',
                    $isFirstItem ? $this->saleDate($sale) : '',
                    $isFirstItem ? $sale->sale_no : '',
                    $isFirstItem ? ($sale->customer?->name ?? '') : '',
                    $item->product_sku,
                    $item->product_name,
                    $this->number($item->product?->cost_price ?? 0),
                    $this->number($item->unit_price),
                    $this->number($item->discount),
                    $item->quantity,
                    $this->itemVat($item),
                    $isFirstItem ? $this->number($sale->subtotal) : '',
                    $isFirstItem ? $this->number($sale->discount) : '',
                    $isFirstItem ? $this->number($sale->vat) : '',
                    $isFirstItem ? $this->number($sale->total) : '',
                ]);
                $lastDataRow++;
            }

            $serial++;
        }

        fputcsv($handle, $this->salesTotalRow($firstDataRow, $lastDataRow));

        rewind($handle);
        $content = stream_get_contents($handle);
        fclose($handle);

        return $content === false ? '' : $content;
    }

    private function salesTotalRow(int $firstDataRow, int $lastDataRow): array
    {
        $row = array_fill(0, 15, '');
        $row[5] = 'Total';
        $lastDataRow = max($firstDataRow, $lastDataRow);

        foreach (['G', 'H', 'I', 'J', 'K', 'L', 'M', 'N', 'O'] as $index => $column) {
            $row[$index + 6] = '=SUM('.$column.$firstDataRow.':'.$column.$lastDataRow.')';
        }

        return $row;
    }

    private function salesDateRange(Collection $sales, array $filters): string
    {
        $earliestTimestamp = $sales->min(fn (Sale $sale): ?int => $sale->sale_date?->timestamp);
        $latestTimestamp = $sales->max(fn (Sale $sale): ?int => $sale->sale_date?->timestamp);

        $from = isset($filters['date_from'])
            ? Carbon::parse($filters['date_from'])->startOfDay()
            : ($earliestTimestamp ? Carbon::createFromTimestamp($earliestTimestamp)->startOfDay() : now()->startOfYear());

        $to = isset($filters['date_to'])
            ? Carbon::parse($filters['date_to'])->endOfDay()
            : ($latestTimestamp ? Carbon::createFromTimestamp($latestTimestamp)->endOfDay() : now()->endOfDay());

        return $from->format('Y/m/d h:i A').' - '.$to->format('d/m/Y h:i A');
    }

    private function saleDate(Sale $sale): string
    {
        $timestamp = $sale->created_at ?? $sale->sale_date;

        return $timestamp?->format('d/m/Y h:i:A') ?? '';
    }

    private function itemVat(SaleItem $item): string
    {
        return $this->number((float) $item->line_total * (float) $item->vat_rate / 100);
    }

    private function number(mixed $value): string
    {
        $formatted = number_format((float) $value, 2, '.', '');

        return rtrim(rtrim($formatted, '0'), '.');
    }

    private function resourceData(string $report, mixed $row): array
    {
        $resourceClass = self::RESOURCES[$report];

        return (new $resourceClass($row))->resolve(request());
    }

    private function csvValue(mixed $value): string
    {
        if ($value === null) {
            return '';
        }

        if (is_bool($value)) {
            return $value ? 'Yes' : 'No';
        }

        $value = (string) $value;

        if (! is_numeric($value) && preg_match('/^[=+\-@\t\r]/', $value)) {
            return "'".$value;
        }

        return $value;
    }
}
