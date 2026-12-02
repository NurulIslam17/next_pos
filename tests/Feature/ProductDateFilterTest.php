<?php

namespace Tests\Feature;

use App\Models\Product;
use App\Models\Shop;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Spatie\Permission\Models\Permission;
use Spatie\Permission\Models\Role;
use Spatie\Permission\PermissionRegistrar;
use Tests\TestCase;

class ProductDateFilterTest extends TestCase
{
    use RefreshDatabase;

    public function test_products_can_be_filtered_by_created_date_range(): void
    {
        $user = $this->superAdmin();
        $shop = Shop::create(['name' => 'Shop', 'code' => 'SHP']);
        $this->product($shop, 'OLD-1', '2026-06-01 10:00:00');
        $this->product($shop, 'MID-1', '2026-07-15 23:30:00');
        $this->product($shop, 'NEW-1', '2026-08-20 08:00:00');

        $this->actingAs($user)
            ->getJson('/api/v1/products?from_date=2026-07-01&to_date=2026-07-15')
            ->assertOk()
            ->assertJsonPath('meta.total', 1)
            ->assertJsonPath('data.0.sku', 'MID-1');

        $this->actingAs($user)
            ->getJson('/api/v1/products?from_date=2026-07-16')
            ->assertOk()
            ->assertJsonPath('meta.total', 1)
            ->assertJsonPath('data.0.sku', 'NEW-1');

        $this->actingAs($user)
            ->getJson('/api/v1/products?to_date=2026-06-30')
            ->assertOk()
            ->assertJsonPath('meta.total', 1)
            ->assertJsonPath('data.0.sku', 'OLD-1');
    }

    public function test_per_page_all_returns_every_product_on_one_page(): void
    {
        $user = $this->superAdmin();
        $shop = Shop::create(['name' => 'Shop', 'code' => 'SHP']);
        foreach (['A-1', 'A-2', 'A-3'] as $sku) {
            $this->product($shop, $sku, '2026-07-01 10:00:00');
        }

        $this->actingAs($user)->getJson('/api/v1/products?per_page=2')
            ->assertOk()
            ->assertJsonPath('meta.last_page', 2);

        $this->actingAs($user)->getJson('/api/v1/products?per_page=all')
            ->assertOk()
            ->assertJsonPath('meta.total', 3)
            ->assertJsonPath('meta.last_page', 1)
            ->assertJsonCount(3, 'data');
    }

    public function test_to_date_cannot_be_before_from_date(): void
    {
        $this->actingAs($this->superAdmin())
            ->getJson('/api/v1/products?from_date=2026-07-10&to_date=2026-07-01')
            ->assertUnprocessable()
            ->assertJsonValidationErrors('to_date');
    }

    private function product(Shop $shop, string $sku, string $createdAt): Product
    {
        $product = Product::create([
            'created_by_shop_id' => $shop->id,
            'name' => $sku,
            'sku' => $sku,
            'price' => 10,
            'stock' => 1,
            'is_active' => true,
        ]);
        $product->forceFill(['created_at' => $createdAt])->save();

        return $product;
    }

    private function superAdmin(): User
    {
        Role::findOrCreate('super_admin', 'web');
        $user = User::factory()->create();
        $user->assignRole('super_admin');

        app(PermissionRegistrar::class)->forgetCachedPermissions();
        $user->givePermissionTo(Permission::findOrCreate('products.view', 'web'));

        return $user;
    }
}
