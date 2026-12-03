<?php

namespace Tests\Feature;

use App\Models\Product;
use App\Models\ProductAllocation;
use App\Models\Shop;
use App\Models\Transfer;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Spatie\Permission\Models\Permission;
use Spatie\Permission\Models\Role;
use Spatie\Permission\PermissionRegistrar;
use Tests\TestCase;

class TransferTest extends TestCase
{
    use RefreshDatabase;

    public function test_requires_authentication_and_permission(): void
    {
        $this->getJson('/api/v1/transfers')->assertUnauthorized();

        $this->actingAs(User::factory()->create())->getJson('/api/v1/transfers')->assertForbidden();
    }

    public function test_transfer_allocates_units_without_moving_stock(): void
    {
        [$dhaka, $khulna] = [$this->shop('DHK'), $this->shop('KHL')];
        $product = $this->product($dhaka, 'PTK-001', 10);
        $manager = $this->userWithRole('manager', $dhaka->id, ['transfers.view', 'transfers.create']);

        $this->actingAs($manager)->postJson('/api/v1/transfers', [
            'to_shop_id' => $khulna->id,
            'items' => [['product_id' => $product->id, 'quantity' => 4]],
        ])->assertCreated()
            ->assertJsonPath('data.from_shop_id', $dhaka->id)
            ->assertJsonPath('data.to_shop_id', $khulna->id)
            ->assertJsonPath('data.total_quantity', 4)
            ->assertJsonPath('data.items.0.stock_before', 10);

        $this->assertSame(10, $product->fresh()->stock);
        $this->assertSame(1, Product::withoutGlobalScopes()->count());
        $this->assertDatabaseHas('product_allocations', ['shop_id' => $khulna->id, 'product_id' => $product->id, 'quantity' => 4, 'sold_quantity' => 0]);
    }

    public function test_repeat_transfers_add_to_the_same_allocation(): void
    {
        [$dhaka, $khulna] = [$this->shop('DHK'), $this->shop('KHL')];
        $product = $this->product($dhaka, 'PTK-002', 10);
        $admin = $this->userWithRole('super_admin', null, ['transfers.create']);

        foreach ([3, 2] as $quantity) {
            $this->actingAs($admin)->postJson('/api/v1/transfers', [
                'from_shop_id' => $dhaka->id,
                'to_shop_id' => $khulna->id,
                'items' => [['product_id' => $product->id, 'quantity' => $quantity]],
            ])->assertCreated();
        }

        $this->assertSame(1, ProductAllocation::count());
        $this->assertSame(5, ProductAllocation::query()->value('quantity'));
    }

    public function test_rejects_quantity_above_unreserved_stock_and_out_of_stock_products(): void
    {
        [$dhaka, $khulna, $rajshahi] = [$this->shop('DHK'), $this->shop('KHL'), $this->shop('RAJ')];
        $product = $this->product($dhaka, 'PTK-003', 5);
        $empty = $this->product($dhaka, 'PTK-004', 0);
        $manager = $this->userWithRole('manager', $dhaka->id, ['transfers.create']);

        $this->actingAs($manager)->postJson('/api/v1/transfers', [
            'to_shop_id' => $khulna->id,
            'items' => [['product_id' => $product->id, 'quantity' => 6]],
        ])->assertUnprocessable()->assertJsonValidationErrors('items.0.quantity');

        $this->actingAs($manager)->postJson('/api/v1/transfers', [
            'to_shop_id' => $khulna->id,
            'items' => [['product_id' => $empty->id, 'quantity' => 1]],
        ])->assertUnprocessable()->assertJsonValidationErrors('items.0.quantity');

        $this->actingAs($manager)->postJson('/api/v1/transfers', [
            'to_shop_id' => $khulna->id,
            'items' => [['product_id' => $product->id, 'quantity' => 4]],
        ])->assertCreated();

        // Only one unit is still unreserved, so allocating two more to another shop fails.
        $this->actingAs($manager)->postJson('/api/v1/transfers', [
            'to_shop_id' => $rajshahi->id,
            'items' => [['product_id' => $product->id, 'quantity' => 2]],
        ])->assertUnprocessable()->assertJsonValidationErrors('items.0.quantity');

        $this->assertSame(1, Transfer::withoutGlobalScopes()->count());
    }

    public function test_rejects_same_shop_and_other_shops_products(): void
    {
        [$dhaka, $khulna, $rajshahi] = [$this->shop('DHK'), $this->shop('KHL'), $this->shop('RAJ')];
        $own = $this->product($dhaka, 'PTK-005', 5);
        $other = $this->product($khulna, 'PTK-006', 5);
        $manager = $this->userWithRole('manager', $dhaka->id, ['transfers.create']);

        $this->actingAs($manager)->postJson('/api/v1/transfers', [
            'to_shop_id' => $dhaka->id,
            'items' => [['product_id' => $own->id, 'quantity' => 1]],
        ])->assertUnprocessable()->assertJsonValidationErrors('to_shop_id');

        $this->actingAs($manager)->postJson('/api/v1/transfers', [
            'to_shop_id' => $rajshahi->id,
            'items' => [['product_id' => $other->id, 'quantity' => 1]],
        ])->assertUnprocessable()->assertJsonValidationErrors('items');
    }

    public function test_admin_must_choose_the_sending_shop(): void
    {
        $khulna = $this->shop('KHL');
        $product = $this->product($this->shop('DHK'), 'PTK-008', 5);
        $admin = $this->userWithRole('super_admin', null, ['transfers.create']);

        $this->actingAs($admin)->postJson('/api/v1/transfers', [
            'to_shop_id' => $khulna->id,
            'items' => [['product_id' => $product->id, 'quantity' => 1]],
        ])->assertUnprocessable()->assertJsonValidationErrors('from_shop_id');
    }

    public function test_destination_sees_and_sells_transferred_products_from_source_stock(): void
    {
        [$dhaka, $khulna] = [$this->shop('DHK'), $this->shop('KHL')];
        $product = $this->product($dhaka, 'PTK-009', 10);
        $sender = $this->userWithRole('manager', $dhaka->id, ['transfers.create', 'products.view']);
        $seller = $this->userWithRole('manager', $khulna->id, ['sales.create', 'sales.return', 'sales.view', 'products.view']);

        $this->actingAs($sender)->postJson('/api/v1/transfers', [
            'to_shop_id' => $khulna->id,
            'items' => [['product_id' => $product->id, 'quantity' => 4]],
        ])->assertCreated();

        $this->actingAs($seller)->getJson('/api/v1/products/all')
            ->assertOk()
            ->assertJsonPath('data.0.sku', 'PTK-009')
            ->assertJsonPath('data.0.sellable_stock', 4)
            ->assertJsonPath('data.0.on_behalf_of', 'DHK Shop');

        $this->actingAs($sender)->getJson('/api/v1/products/all')
            ->assertJsonPath('data.0.sellable_stock', 6)
            ->assertJsonPath('data.0.reserved_stock', 4);

        $sale = $this->actingAs($seller)->postJson('/api/v1/sales', $this->salePayload($product, 3))
            ->assertCreated()
            ->assertJsonPath('data.shop_id', $dhaka->id)
            ->assertJsonPath('data.seller_shop_id', $khulna->id)
            ->assertJsonPath('data.shop_name', 'DHK Shop')
            ->assertJsonPath('data.seller_shop_name', 'KHL Shop')
            ->json('data');

        $this->assertStringStartsWith('SAL-DHK', $sale['sale_no']);

        // The sale counts for the owning shop, and the shop that helped sell it can still see it.
        $this->assertDatabaseHas('sales', ['id' => $sale['id'], 'shop_id' => $dhaka->id, 'seller_shop_id' => $khulna->id]);
        $this->userWithRole('manager', $dhaka->id, ['sales.view']);
        $ownerView = User::query()->where('shop_id', $dhaka->id)->latest('id')->first();
        $this->actingAs($ownerView)->getJson('/api/v1/sales')->assertOk()->assertJsonCount(1, 'data');
        $this->actingAs($seller)->getJson('/api/v1/sales')->assertOk()->assertJsonCount(1, 'data');

        $this->assertSame(7, $product->fresh()->stock);
        $this->assertSame(3, ProductAllocation::query()->value('sold_quantity'));

        $this->actingAs($seller)->postJson('/api/v1/sales', $this->salePayload($product, 2))
            ->assertUnprocessable()
            ->assertJsonValidationErrors('items');

        $this->actingAs($seller)->postJson("/api/v1/sales/{$sale['id']}/return")->assertOk();

        $this->assertSame(10, $product->fresh()->stock);
        $this->assertSame(0, ProductAllocation::query()->value('sold_quantity'));
    }

    public function test_a_sale_cannot_mix_products_from_different_owner_shops(): void
    {
        [$dhaka, $khulna] = [$this->shop('DHK'), $this->shop('KHL')];
        $transferred = $this->product($dhaka, 'PTK-012', 5);
        $own = $this->product($khulna, 'PTK-013', 5);
        $sender = $this->userWithRole('manager', $dhaka->id, ['transfers.create']);
        $seller = $this->userWithRole('manager', $khulna->id, ['sales.create']);

        $this->actingAs($sender)->postJson('/api/v1/transfers', [
            'to_shop_id' => $khulna->id,
            'items' => [['product_id' => $transferred->id, 'quantity' => 3]],
        ])->assertCreated();

        $this->actingAs($seller)->postJson('/api/v1/sales', [
            'sale_date' => '2026-12-03',
            'paid_amount' => 0,
            'items' => [
                ['product_id' => $transferred->id, 'quantity' => 1, 'unit_price' => 100],
                ['product_id' => $own->id, 'quantity' => 1, 'unit_price' => 100],
            ],
        ])->assertUnprocessable()->assertJsonValidationErrors('items');

        $this->assertSame(5, $transferred->fresh()->stock);
        $this->assertSame(5, $own->fresh()->stock);
    }

    public function test_source_cannot_sell_units_reserved_for_the_destination(): void
    {
        [$dhaka, $khulna] = [$this->shop('DHK'), $this->shop('KHL')];
        $product = $this->product($dhaka, 'PTK-010', 5);
        $owner = $this->userWithRole('manager', $dhaka->id, ['transfers.create', 'sales.create']);

        $this->actingAs($owner)->postJson('/api/v1/transfers', [
            'to_shop_id' => $khulna->id,
            'items' => [['product_id' => $product->id, 'quantity' => 4]],
        ])->assertCreated();

        $this->actingAs($owner)->postJson('/api/v1/sales', $this->salePayload($product, 2))
            ->assertUnprocessable();

        $this->actingAs($owner)->postJson('/api/v1/sales', $this->salePayload($product, 1))
            ->assertCreated();

        $this->assertSame(4, $product->fresh()->stock);
    }

    public function test_other_shops_cannot_sell_a_product_that_was_not_transferred_to_them(): void
    {
        [$dhaka, $khulna] = [$this->shop('DHK'), $this->shop('KHL')];
        $product = $this->product($dhaka, 'PTK-011', 5);
        $seller = $this->userWithRole('manager', $khulna->id, ['sales.create']);

        $this->actingAs($seller)->postJson('/api/v1/sales', $this->salePayload($product, 1))
            ->assertUnprocessable();

        $this->assertSame(5, $product->fresh()->stock);
    }

    public function test_managers_only_see_transfers_involving_their_shop(): void
    {
        [$dhaka, $khulna, $rajshahi] = [$this->shop('DHK'), $this->shop('KHL'), $this->shop('RAJ')];
        $manager = $this->userWithRole('manager', $dhaka->id, ['transfers.view']);

        Transfer::factory()->create(['transfer_no' => 'TRF-OUT', 'from_shop_id' => $dhaka->id, 'to_shop_id' => $khulna->id]);
        Transfer::factory()->create(['transfer_no' => 'TRF-IN', 'from_shop_id' => $rajshahi->id, 'to_shop_id' => $dhaka->id]);
        Transfer::factory()->create(['transfer_no' => 'TRF-OTHER', 'from_shop_id' => $khulna->id, 'to_shop_id' => $rajshahi->id]);

        $this->actingAs($manager)->getJson('/api/v1/transfers')
            ->assertOk()
            ->assertJsonCount(2, 'data')
            ->assertJsonMissing(['transfer_no' => 'TRF-OTHER']);

        $admin = $this->userWithRole('super_admin', null, ['transfers.view']);

        $this->actingAs($admin)->getJson("/api/v1/transfers?shop_id={$rajshahi->id}")
            ->assertOk()
            ->assertJsonCount(2, 'data');
    }

    /** @return array<string, mixed> */
    private function salePayload(Product $product, int $quantity): array
    {
        return [
            'sale_date' => '2026-12-03',
            'paid_amount' => 0,
            'items' => [['product_id' => $product->id, 'quantity' => $quantity, 'unit_price' => 100]],
        ];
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
