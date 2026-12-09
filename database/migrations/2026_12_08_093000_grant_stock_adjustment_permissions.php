<?php

use Illuminate\Database\Migrations\Migration;
use Spatie\Permission\Models\Permission;
use Spatie\Permission\Models\Role;
use Spatie\Permission\PermissionRegistrar;

return new class extends Migration
{
    public function up(): void
    {
        app(PermissionRegistrar::class)->forgetCachedPermissions();

        $view = Permission::findOrCreate('adjustments.view', 'web');
        $create = Permission::findOrCreate('adjustments.create', 'web');

        Role::findOrCreate('super_admin', 'web')->givePermissionTo([$view, $create]);
        Role::findOrCreate('manager', 'web')->givePermissionTo([$view, $create]);
        Role::findOrCreate('viewer', 'web')->givePermissionTo($view);

        app(PermissionRegistrar::class)->forgetCachedPermissions();
    }

    public function down(): void
    {
        app(PermissionRegistrar::class)->forgetCachedPermissions();

        foreach (['super_admin', 'manager', 'viewer'] as $roleName) {
            Role::findOrCreate($roleName, 'web')->revokePermissionTo(['adjustments.view', 'adjustments.create']);
        }

        Permission::query()->whereIn('name', ['adjustments.view', 'adjustments.create'])->delete();

        app(PermissionRegistrar::class)->forgetCachedPermissions();
    }
};
