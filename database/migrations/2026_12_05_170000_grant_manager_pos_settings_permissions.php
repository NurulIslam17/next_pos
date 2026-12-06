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

        Role::findOrCreate('manager', 'web')->givePermissionTo([
            Permission::findOrCreate('pos_settings.view', 'web'),
            Permission::findOrCreate('pos_settings.update', 'web'),
        ]);

        app(PermissionRegistrar::class)->forgetCachedPermissions();
    }

    public function down(): void
    {
        app(PermissionRegistrar::class)->forgetCachedPermissions();

        Role::findOrCreate('manager', 'web')->revokePermissionTo(['pos_settings.view', 'pos_settings.update']);

        app(PermissionRegistrar::class)->forgetCachedPermissions();
    }
};
