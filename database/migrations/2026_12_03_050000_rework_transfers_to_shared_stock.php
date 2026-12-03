<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * A transfer no longer moves stock. It allocates a quantity of the sender's product to the destination
     * shop, which sells it while the stock stays on the sender's product.
     */
    public function up(): void
    {
        Schema::table('products', function (Blueprint $table) {
            $table->dropConstrainedForeignId('source_product_id');
            $table->dropConstrainedForeignId('owner_shop_id');
        });

        Schema::table('transfer_items', function (Blueprint $table) {
            $table->dropConstrainedForeignId('destination_product_id');
        });

        Schema::create('product_allocations', function (Blueprint $table) {
            $table->id();
            $table->foreignId('shop_id')->constrained()->cascadeOnDelete();
            $table->foreignId('product_id')->constrained()->cascadeOnDelete();
            $table->unsignedInteger('quantity')->default(0);
            $table->unsignedInteger('sold_quantity')->default(0);
            $table->timestamps();

            $table->unique(['shop_id', 'product_id']);
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('product_allocations');

        Schema::table('transfer_items', function (Blueprint $table) {
            $table->foreignId('destination_product_id')->nullable()->constrained('products')->nullOnDelete();
        });

        Schema::table('products', function (Blueprint $table) {
            $table->foreignId('owner_shop_id')->nullable()->constrained('shops')->nullOnDelete();
            $table->foreignId('source_product_id')->nullable()->constrained('products')->nullOnDelete();
        });
    }
};
