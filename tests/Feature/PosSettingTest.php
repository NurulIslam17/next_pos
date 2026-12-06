<?php

namespace Tests\Feature;

use App\Models\PosSetting;
use App\Models\Shop;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Spatie\Permission\Models\Permission;
use Spatie\Permission\Models\Role;
use Spatie\Permission\PermissionRegistrar;
use Tests\TestCase;

class PosSettingTest extends TestCase
{
    use RefreshDatabase;

    public function test_requires_authentication(): void
    {
        $this->getJson('/api/v1/pos-settings')->assertUnauthorized();
    }

    public function test_any_signed_in_user_reads_defaults(): void
    {
        $this->actingAs(User::factory()->create())->getJson('/api/v1/pos-settings')
            ->assertOk()
            ->assertJsonPath('data.invoice_width_mm', 76)
            ->assertJsonPath('data.font_size', 5.5)
            ->assertJsonPath('data.font_weight', 700)
            ->assertJsonPath('data.footer_text', 'Thank you for your purchase.');

        $this->assertSame(1, PosSetting::count());
    }

    public function test_update_requires_permission(): void
    {
        $this->actingAs(User::factory()->create())
            ->putJson('/api/v1/pos-settings', $this->payload())
            ->assertForbidden();
    }

    public function test_authorized_user_updates_settings(): void
    {
        $this->actingAs($this->userWithUpdatePermission())
            ->putJson('/api/v1/pos-settings', $this->payload(['invoice_width_mm' => 58, 'font_size' => 6.5]))
            ->assertOk()
            ->assertJsonPath('data.invoice_width_mm', 58)
            ->assertJsonPath('data.font_size', 6.5);

        $this->assertSame(1, PosSetting::count());
        $this->assertSame(58.0, PosSetting::forShop(null)->invoice_width_mm);
    }

    public function test_rejects_out_of_range_values(): void
    {
        $this->actingAs($this->userWithUpdatePermission())
            ->putJson('/api/v1/pos-settings', $this->payload(['invoice_width_mm' => 5, 'font_weight' => 550]))
            ->assertUnprocessable()
            ->assertJsonValidationErrors(['invoice_width_mm', 'font_weight']);
    }

    public function test_each_shop_keeps_its_own_settings(): void
    {
        $shopA = Shop::create(['name' => 'Shop A', 'code' => 'SHA']);
        $shopB = Shop::create(['name' => 'Shop B', 'code' => 'SHB']);
        $admin = $this->userWithUpdatePermission();

        $this->actingAs($admin)
            ->putJson('/api/v1/pos-settings', $this->payload(['shop_id' => $shopA->id, 'invoice_width_mm' => 58]))
            ->assertOk()
            ->assertJsonPath('data.invoice_width_mm', 58);

        $this->actingAs($admin)->getJson('/api/v1/pos-settings?shop_id='.$shopA->id)
            ->assertJsonPath('data.invoice_width_mm', 58);
        $this->actingAs($admin)->getJson('/api/v1/pos-settings?shop_id='.$shopB->id)
            ->assertJsonPath('data.invoice_width_mm', 76);
        $this->actingAs($admin)->getJson('/api/v1/pos-settings')
            ->assertJsonPath('data.invoice_width_mm', 76);
    }

    public function test_manager_is_locked_to_their_own_shop(): void
    {
        $own = Shop::create(['name' => 'Shop A', 'code' => 'SHA']);
        $other = Shop::create(['name' => 'Shop B', 'code' => 'SHB']);
        Role::findOrCreate('manager', 'web');
        $manager = $this->userWithUpdatePermission();
        $manager->update(['shop_id' => $own->id]);
        $manager->assignRole('manager');

        $this->actingAs($manager)
            ->putJson('/api/v1/pos-settings', $this->payload(['shop_id' => $other->id, 'invoice_width_mm' => 50]))
            ->assertOk();

        $this->assertSame(50.0, PosSetting::forShop($own->id)->invoice_width_mm);
        $this->assertSame(76.0, PosSetting::forShop($other->id)->invoice_width_mm);
    }

    public function test_any_user_with_a_shop_is_locked_to_it_without_a_manager_role(): void
    {
        $own = Shop::create(['name' => 'Shop A', 'code' => 'SHA']);
        $other = Shop::create(['name' => 'Shop B', 'code' => 'SHB']);
        $staff = $this->userWithUpdatePermission();
        $staff->update(['shop_id' => $own->id]);

        $this->actingAs($staff)
            ->putJson('/api/v1/pos-settings', $this->payload(['shop_id' => $other->id, 'invoice_width_mm' => 55]))
            ->assertOk();

        $this->assertSame(55.0, PosSetting::forShop($own->id)->invoice_width_mm);
        $this->assertSame(76.0, PosSetting::forShop($other->id)->invoice_width_mm);
    }

    /**
     * @param  array<string, mixed>  $overrides
     * @return array<string, mixed>
     */
    private function payload(array $overrides = []): array
    {
        return [
            'invoice_width_mm' => 76,
            'font_size' => 5.5,
            'line_height' => 1.15,
            'font_weight' => 700,
            'letter_spacing' => 0.25,
            'padding_left_mm' => 1,
            'padding_right_mm' => 7,
            'footer_text' => 'Thank you',
            ...$overrides,
        ];
    }

    private function userWithUpdatePermission(): User
    {
        $user = User::factory()->create();
        app(PermissionRegistrar::class)->forgetCachedPermissions();
        $user->givePermissionTo(Permission::findOrCreate('pos_settings.update', 'web'));

        return $user;
    }
}
