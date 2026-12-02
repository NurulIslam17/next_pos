<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    use WithoutModelEvents;

    /**
     * Seed the application's database.
     */
    public function run(): void
    {
        $this->call([
            PermissionSeeder::class,
            ShopSeeder::class,
            UserSeeder::class,
            LandingPageSeeder::class,
            CategorySeeder::class,
            BrandSeeder::class,
            ProductSeeder::class,
            ShylProductSeeder::class,
            BarishalProductSeeder::class,
            KhulnaProductSeeder::class,
            RajshahiProductSeeder::class,
            MymensingProductSeeder::class,
            RangpurProductSeeder::class,
            ChottogramProductSeeder::class,
            DhakaProductSeeder::class,
            SupplierSeeder::class,
            PaymentTypeSeeder::class,
            PurchaseSeeder::class,
            CustomPurchaseSeeder::class,
            CustomPurchaseItemsSeeder::class,
            CustomerSeeder::class,
            SaleSeeder::class,
        ]);
    }
}
