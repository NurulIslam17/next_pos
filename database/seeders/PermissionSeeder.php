<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Spatie\Permission\Models\Permission;
use Spatie\Permission\Models\Role;
use Spatie\Permission\PermissionRegistrar;

class PermissionSeeder extends Seeder
{
    /** @var array<string, list<string>> module => actions */
    public const MODULES = [
        'dashboard' => ['view'],
        'shop_monitor' => ['view'],
        'products' => ['view', 'create', 'update', 'delete'],
        'purchases' => ['view', 'create', 'approve'],
        'sales' => ['view', 'create', 'return'],
        'transfers' => ['view', 'create'],
        'adjustments' => ['view', 'create'],
        'expenses' => ['view', 'create', 'update', 'delete'],
        'categories' => ['view', 'create', 'update', 'delete'],
        'brands' => ['view', 'create', 'update', 'delete'],
        'barcodes' => ['view'],
        'reports' => ['view'],
        'landing_page' => ['view', 'update'],
        'pos_settings' => ['view', 'update'],
        'shops' => ['view', 'create', 'update', 'delete'],
        'suppliers' => ['view', 'create', 'update', 'delete'],
        'customers' => ['view', 'create', 'update', 'delete'],
        'payment_types' => ['view', 'create', 'update', 'delete'],
        'users' => ['view', 'create', 'update', 'delete'],
        'roles' => ['view', 'create', 'update', 'delete'],
        'permissions' => ['view', 'create', 'update', 'delete'],
    ];

    public function run(): void
    {
        app(PermissionRegistrar::class)->forgetCachedPermissions();

        foreach (self::MODULES as $module => $actions) {
            foreach ($actions as $action) {
                Permission::findOrCreate("{$module}.{$action}", 'web');
            }
        }

        // Model events are disabled while seeding, so refresh Spatie's cache by hand.
        app(PermissionRegistrar::class)->forgetCachedPermissions();

        $all = Permission::pluck('name');

        // Super admin: everything (also bypassed by Gate::before).
        Role::findOrCreate('super_admin', 'web')->syncPermissions($all);

        // Shop manager: manage products and create catalogue master data.
        Role::findOrCreate('manager', 'web')->syncPermissions([
            'dashboard.view',
            'products.view', 'products.create', 'products.update', 'products.delete',
            'purchases.view', 'purchases.create',
            'sales.view', 'sales.create', 'sales.return',
            'transfers.view', 'transfers.create',
            'adjustments.view', 'adjustments.create',
            'expenses.view', 'expenses.create', 'expenses.update', 'expenses.delete',
            'categories.view', 'categories.create',
            'brands.view', 'brands.create', 'barcodes.view', 'reports.view', 'shops.view', 'suppliers.view', 'suppliers.create',
            'customers.view', 'customers.create', 'payment_types.view',
            'pos_settings.view', 'pos_settings.update',
        ]);

        // Viewer: read-only across the whole system.
        Role::findOrCreate('viewer', 'web')->syncPermissions($all->filter(fn ($name) => str_ends_with($name, '.view'))->values());

        app(PermissionRegistrar::class)->forgetCachedPermissions();
    }
}
