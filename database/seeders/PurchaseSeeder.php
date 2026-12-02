<?php

namespace Database\Seeders;

use App\Models\PaymentType;
use App\Models\Product;
use App\Models\Purchase;
use App\Models\PurchaseItem;
use App\Models\Supplier;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;

class PurchaseSeeder extends Seeder
{
    private const CREATED_BY_USER_ID = 1;

    private const SHOP_ID = 1;

    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $purchases = json_decode(file_get_contents(database_path('seeders/data/purchases.json')), true);
        $supplierIds = Supplier::query()->get(['id', 'name'])->mapWithKeys(fn (Supplier $supplier): array => [Str::lower($supplier->name) => $supplier->id])->all();
        $paymentTypeIds = PaymentType::query()->pluck('id', 'code');
        $paymentTypeCodes = [
            'Cash' => 'CASH',
            'Cheque' => 'BANK',
            'Bkash' => 'MOBILE',
            'Card' => 'CARD',
        ];
        $shopId = self::SHOP_ID;
        $userId = self::CREATED_BY_USER_ID;

        $rows = array_map(function (array $purchase) use ($paymentTypeCodes, $paymentTypeIds, $shopId, $supplierIds, $userId): array {
            $paymentMethod = $purchase['payment_method'];
            $paymentTypeCode = $paymentTypeCodes[$paymentMethod] ?? null;
            $purchaseDate = $purchase['purchase_date'];

            return [
                'purchase_no' => $purchase['purchase_no'],
                'purchase_date' => $purchaseDate,
                'supplier_id' => $supplierIds[Str::lower($purchase['supplier_name'])] ?? null,
                'shop_id' => $shopId,
                'payment_type_id' => $paymentTypeCode ? ($paymentTypeIds[$paymentTypeCode] ?? null) : null,
                'reference_no' => $purchase['reference_no'],
                'subtotal' => $purchase['subtotal'],
                'discount' => $purchase['discount'],
                'vat' => $purchase['vat'],
                'total' => $purchase['total'],
                'paid_amount' => $purchase['paid_amount'],
                'due_amount' => $purchase['due_amount'],
                'status' => 'approved',
                'created_by' => $userId,
                'approved_by' => $userId,
                'approved_at' => $purchaseDate,
                'created_at' => $purchaseDate,
                'updated_at' => $purchaseDate,
            ];
        }, $purchases);

        foreach (array_chunk($rows, 500) as $chunk) {
            Purchase::upsert($chunk, ['purchase_no'], [
                'purchase_date',
                'supplier_id',
                'shop_id',
                'payment_type_id',
                'reference_no',
                'subtotal',
                'discount',
                'vat',
                'total',
                'paid_amount',
                'due_amount',
                'status',
                'created_by',
                'approved_by',
                'approved_at',
                'updated_at',
            ]);
        }

        $this->seedItems($rows);
    }

    /**
     * Rebuild the line items of the seeded purchases from data/purchase_items.json,
     * matching each item to its purchase by reference number and to its product by SKU.
     *
     * @param  list<array<string, mixed>>  $rows
     */
    private function seedItems(array $rows): void
    {
        $items = json_decode(file_get_contents(database_path('seeders/data/purchase_items.json')), true);
        $purchaseIds = Purchase::query()
            ->whereIn('purchase_no', array_column($rows, 'purchase_no'))
            ->pluck('id', 'reference_no');
        $productIds = Product::withoutGlobalScopes()->pluck('id', 'sku');

        $itemRows = [];

        foreach ($items as $item) {
            $purchaseId = $purchaseIds[$item['reference_no']] ?? null;

            if ($purchaseId === null) {
                continue;
            }

            $itemRows[] = [
                'purchase_id' => $purchaseId,
                'product_id' => $productIds[$item['product_sku']] ?? null,
                'product_name' => $item['product_name'],
                'product_sku' => $item['product_sku'],
                'quantity' => $item['quantity'],
                'unit_cost' => $item['unit_cost'],
                'line_total' => $item['line_total'],
                'created_at' => now(),
                'updated_at' => now(),
            ];
        }

        DB::transaction(function () use ($purchaseIds, $itemRows): void {
            PurchaseItem::query()->whereIn('purchase_id', $purchaseIds->values())->delete();

            foreach (array_chunk($itemRows, 500) as $chunk) {
                PurchaseItem::insert($chunk);
            }
        });
    }
}
