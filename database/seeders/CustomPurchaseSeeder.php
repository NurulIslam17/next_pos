<?php

namespace Database\Seeders;

use App\Models\Purchase;
use App\Models\Supplier;
use App\Models\User;
use Illuminate\Database\Seeder;

class CustomPurchaseSeeder extends Seeder
{
    /**
     * Seed the purchase orders from data/custom_purchases.sql (exported to JSON).
     * Suppliers and users are kept only when they exist, otherwise the purchase is seeded without them.
     */
    public function run(): void
    {
        /** @var list<array<string, mixed>> $purchases */
        $purchases = json_decode(file_get_contents(database_path('seeders/data/custom_purchases.json')), true);
        $supplierIds = Supplier::query()->pluck('id')->flip();
        $userIds = User::query()->pluck('id')->flip();
        $fallbackUserId = User::query()->where('email', 'superadmin@pos.test')->value('id') ?? User::query()->value('id');

        $rows = array_map(fn (array $purchase): array => [
            ...$purchase,
            'supplier_id' => $supplierIds->has($purchase['supplier_id']) ? $purchase['supplier_id'] : null,
            'created_by' => $userIds->has($purchase['created_by']) ? $purchase['created_by'] : $fallbackUserId,
            'approved_by' => null,
            'approved_at' => null,
        ], $purchases);

        $columns = array_keys($rows[0]);

        foreach (array_chunk($rows, 500) as $chunk) {
            Purchase::withoutGlobalScopes()->upsert(
                $chunk,
                ['purchase_no'],
                array_values(array_diff($columns, ['purchase_no', 'created_at'])),
            );
        }
    }
}
