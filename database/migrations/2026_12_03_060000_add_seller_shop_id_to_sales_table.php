<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * For products transferred to another shop, the sale belongs to the owning shop (shop_id) and the shop
     * that only helped sell it is recorded here.
     */
    public function up(): void
    {
        Schema::table('sales', function (Blueprint $table) {
            $table->foreignId('seller_shop_id')->nullable()->after('shop_id')->constrained('shops')->nullOnDelete();
        });
    }

    public function down(): void
    {
        Schema::table('sales', function (Blueprint $table) {
            $table->dropConstrainedForeignId('seller_shop_id');
        });
    }
};
