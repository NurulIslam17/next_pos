<?php

namespace Tests\Feature;

use App\Models\Product;
use App\Models\ProductAllocation;
use App\Models\Shop;
use App\Models\StockAdjustment;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Spatie\Permission\Models\Permission;
use Spatie\Permission\Models\Role;
use Spatie\Permission\PermissionRegistrar;
use Tests\TestCase;

class StockAdjustmentTest extends TestCase
{
    use RefreshDatabase;

    public function test_requires_authentication_and_permission(): void
    {
        $this->getJson('/api/v1/adjustments')->assertUnauthorized();

        $this->actingAs(User::factory()->create())->getJson('/api/v1/adjustments')->assertForbidden();
        $this->actingAs(User::factory()->create())->postJson('/api/v1/adjustments', [])->assertForbidden();
    }

    public function test_increase_raises_stock_and_records_the_balance(): void
    {
        $product = $this->product($this->shop('DHK'), 'ADJ-001', 10);
        $admin = $this->userWithRole('super_admin', null, ['adjustments.create']);

        $this->actingAs($admin)->postJson('/api/v1/adjustments', [
            'product_id' => $product->id,
            'type' => 'increase',
            'quantity' => 5,
            'reason' => 'Found in store',
        ])->assertCreated()
            ->assertJsonPath('data.type', 'increase')
            ->assertJsonPath('data.stock_before', 10)
            ->assertJsonPath('data.stock_after', 15);

        $this->assertSame(15, $product->fresh()->stock);
        $this->assertDatabaseHas('stock_adjustments', ['product_id' => $product->id, 'quantity' => 5, 'stock_before' => 10, 'stock_after' => 15]);
    }

    public function test_decrease_lowers_stock(): void
    {
        $product = $this->product($this->shop('DHK'), 'ADJ-002', 10);
        $admin = $this->userWithRole('super_admin', null, ['adjustments.create']);

        $this->actingAs($admin)->postJson('/api/v1/adjustments', [
            'product_id' => $product->id,
            'type' => 'decrease',
            'quantity' => 4,
        ])->assertCreated()
            ->assertJsonPath('data.stock_before', 10)
            ->assertJsonPath('data.stock_after', 6);

        $this->assertSame(6, $product->fresh()->stock);
    }

    public function test_decrease_cannot_go_below_zero_or_below_units_allocated_to_other_shops(): void
    {
        [$dhaka, $khulna] = [$this->shop('DHK'), $this->shop('KHL')];
        $product = $this->product($dhaka, 'ADJ-003', 10);
        ProductAllocation::create(['shop_id' => $khulna->id, 'product_id' => $product->id, 'quantity' => 6, 'sold_quantity' => 1]);
        $admin = $this->userWithRole('super_admin', null, ['adjustments.create']);

        $this->actingAs($admin)->postJson('/api/v1/adjustments', ['product_id' => $product->id, 'type' => 'decrease', 'quantity' => 6])
            ->assertUnprocessable()
            ->assertJsonValidationErrors('quantity');

        $this->actingAs($admin)->postJson('/api/v1/adjustments', ['product_id' => $product->id, 'type' => 'decrease', 'quantity' => 5])
            ->assertCreated()
            ->assertJsonPath('data.stock_after', 5);

        $this->assertSame(1, StockAdjustment::count());
    }

    public function test_validates_input(): void
    {
        $admin = $this->userWithRole('super_admin', null, ['adjustments.create']);

        $this->actingAs($admin)->postJson('/api/v1/adjustments', ['type' => 'sideways', 'quantity' => 0])
            ->assertUnprocessable()
            ->assertJsonValidationErrors(['product_id', 'type', 'quantity']);
    }

    public function test_managers_can_only_adjust_and_see_their_own_shops_products(): void
    {
        [$dhaka, $khulna] = [$this->shop('DHK'), $this->shop('KHL')];
        $own = $this->product($dhaka, 'OWN-001', 10);
        $other = $this->product($khulna, 'OTH-001', 10);
        $manager = $this->userWithRole('manager', $dhaka->id, ['adjustments.view', 'adjustments.create']);

        $this->actingAs($manager)->postJson('/api/v1/adjustments', ['product_id' => $other->id, 'type' => 'increase', 'quantity' => 1])
            ->assertUnprocessable()
            ->assertJsonValidationErrors('product_id');

        $this->actingAs($manager)->postJson('/api/v1/adjustments', ['product_id' => $own->id, 'type' => 'increase', 'quantity' => 1])
            ->assertCreated();

        StockAdjustment::factory()->create(['product_id' => $other->id, 'shop_id' => $khulna->id]);

        $this->actingAs($manager)->getJson('/api/v1/adjustments')
            ->assertOk()
            ->assertJsonCount(1, 'data')
            ->assertJsonPath('data.0.shop_id', $dhaka->id);

        $this->actingAs($manager)->getJson('/api/v1/adjustments/products')
            ->assertOk()
            ->assertJsonCount(1, 'data')
            ->assertJsonPath('data.0.sku', 'OWN-001');
    }

    public function test_product_search_and_history_filters(): void
    {
        $shop = $this->shop('DHK');
        $this->product($shop, 'ABC-100', 3);
        $this->product($shop, 'XYZ-200', 8);
        $admin = $this->userWithRole('super_admin', null, ['adjustments.view', 'adjustments.create']);

        $this->actingAs($admin)->getJson('/api/v1/adjustments/products?search=XYZ')
            ->assertOk()
            ->assertJsonCount(1, 'data')
            ->assertJsonPath('data.0.stock', 8)
            ->assertJsonPath('data.0.reserved_stock', 0);

        StockAdjustment::factory()->create(['product_name' => 'Widget', 'type' => 'increase', 'adjustment_date' => '2026-12-01']);
        StockAdjustment::factory()->create(['product_name' => 'Gadget', 'type' => 'decrease', 'adjustment_date' => '2026-12-05']);

        $this->actingAs($admin)->getJson('/api/v1/adjustments?type=decrease')->assertOk()->assertJsonCount(1, 'data');
        $this->actingAs($admin)->getJson('/api/v1/adjustments?search=Widget')->assertOk()->assertJsonCount(1, 'data');
        $this->actingAs($admin)->getJson('/api/v1/adjustments?date_from=2026-12-04')->assertOk()->assertJsonCount(1, 'data');
    }

    private function shop(string $code): Shop
    {
        return Shop::create(['name' => "{$code} Shop", 'code' => $code]);
    }

    private function product(Shop $shop, string $sku, int $stock): Product
    {
        return Product::withoutGlobalScopes()->create([
            'created_by_shop_id' => $shop->id,
            'name' => 'Product '.$sku,
            'sku' => $sku,
            'price' => 100,
            'cost_price' => 60,
            'stock' => $stock,
            'is_active' => true,
        ]);
    }

    /** @param list<string> $permissions */
    private function userWithRole(string $roleName, ?int $shopId, array $permissions): User
    {
        Role::findOrCreate($roleName, 'web');
        $user = User::factory()->create(['shop_id' => $shopId]);
        $user->assignRole($roleName);

        $records = collect($permissions)->map(fn (string $name): Permission => Permission::findOrCreate($name, 'web'));
        app(PermissionRegistrar::class)->forgetCachedPermissions();
        $user->givePermissionTo($records);

        return $user;
    }
}
