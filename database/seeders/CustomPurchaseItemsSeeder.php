<?php

namespace Database\Seeders;

use App\Models\Product;
use App\Models\Purchase;
use App\Models\PurchaseItem;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;
use RuntimeException;

class CustomPurchaseItemsSeeder extends Seeder
{
    /**
     * Seed the line items from data/custom_purchase_items.sql (exported to JSON).
     * Run CustomPurchaseSeeder first: items are matched to purchases by purchase number
     * and to products by SKU, since ids differ between databases.
     */
    public function run(): void
    {
        /** @var list<array<string, mixed>> $items */
        $items = json_decode(file_get_contents(database_path('seeders/data/custom_purchase_items.json')), true);
        $purchaseIds = Purchase::withoutGlobalScopes()
            ->whereIn('purchase_no', array_unique(array_column($items, 'purchase_no')))
            ->pluck('id', 'purchase_no');

        if ($purchaseIds->isEmpty()) {
            throw new RuntimeException('CustomPurchaseItemsSeeder requires CustomPurchaseSeeder to be run first.');
        }

        $productIds = Product::withoutGlobalScopes()->pluck('id', 'sku');

        $rows = [];

        foreach ($items as $item) {
            $purchaseId = $purchaseIds[$item['purchase_no']] ?? null;

            if ($purchaseId === null) {
                continue;
            }

            unset($item['purchase_no']);
            $rows[] = [
                ...$item,
                'purchase_id' => $purchaseId,
                'product_id' => $productIds[$item['product_sku']] ?? null,
            ];
        }

        DB::transaction(function () use ($purchaseIds, $rows): void {
            PurchaseItem::query()->whereIn('purchase_id', $purchaseIds->values())->delete();

            foreach (array_chunk($rows, 500) as $chunk) {
                PurchaseItem::insert($chunk);
            }
        });
    }
}
