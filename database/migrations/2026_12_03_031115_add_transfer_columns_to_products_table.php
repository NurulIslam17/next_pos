<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('products', function (Blueprint $table) {
            $table->foreignId('owner_shop_id')->nullable()->after('created_by_shop_id')->constrained('shops')->nullOnDelete();
            $table->foreignId('source_product_id')->nullable()->after('owner_shop_id')->constrained('products')->nullOnDelete();
        });
    }

    public function down(): void
    {
        Schema::table('products', function (Blueprint $table) {
            $table->dropConstrainedForeignId('source_product_id');
            $table->dropConstrainedForeignId('owner_shop_id');
        });
    }
};
