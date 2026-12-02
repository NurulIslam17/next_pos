<?php

namespace Database\Seeders;

use App\Models\Category;
use App\Models\Product;
use App\Models\User;
use Illuminate\Database\Seeder;

class DhakaProductSeeder extends Seeder
{
    private const SHOP_ID = 1;

    private const BRAND_ID = 1;

    private const CATEGORY_NAME = 'Prantik Category';

    /**
     * Seed the Dhaka products from data/dhaka_products.sql (exported to JSON) into the Prantik Category, flagging them as new (is_new).
     */
    public function run(): void
    {
        $category = Category::firstOrCreate(
            ['name' => self::CATEGORY_NAME],
            ['created_by' => User::query()->value('id')],
        );

        /** @var list<array{name: string, sku: string, cost_price: float, price: float, created_at: ?string, updated_at: ?string}> $products */
        $products = json_decode(file_get_contents(database_path('seeders/data/dhaka_products.json')), true);
        $now = now();

        $rows = array_map(fn (array $product): array => [
            'created_by_shop_id' => self::SHOP_ID,
            'category_id' => $category->id,
            'brand_id' => self::BRAND_ID,
            'name' => $product['name'],
            'sku' => $product['sku'],
            'cost_price' => $product['cost_price'],
            'price' => $product['price'],
            'stock' => 0,
            'is_active' => true,
            'is_new' => true,
            'created_at' => $product['created_at'] ?? $now,
            'updated_at' => $product['updated_at'] ?? $now,
        ], $products);

        foreach (array_chunk($rows, 500) as $chunk) {
            Product::withoutGlobalScopes()->upsert(
                $chunk,
                ['sku'],
                ['created_by_shop_id', 'category_id', 'brand_id', 'name', 'cost_price', 'price', 'is_new', 'created_at', 'updated_at'],
            );
        }
    }
}
