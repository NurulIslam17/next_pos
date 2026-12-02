<?php

namespace Tests\Feature;

use App\Models\PosSetting;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Spatie\Permission\Models\Permission;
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
        $this->assertSame(58.0, PosSetting::current()->invoice_width_mm);
    }

    public function test_rejects_out_of_range_values(): void
    {
        $this->actingAs($this->userWithUpdatePermission())
            ->putJson('/api/v1/pos-settings', $this->payload(['invoice_width_mm' => 5, 'font_weight' => 550]))
            ->assertUnprocessable()
            ->assertJsonValidationErrors(['invoice_width_mm', 'font_weight']);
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
