<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('pos_settings', function (Blueprint $table) {
            $table->id();
            $table->decimal('invoice_width_mm', 5, 1)->default(76);
            $table->decimal('font_size', 4, 1)->default(5.5);
            $table->decimal('line_height', 3, 2)->default(1.15);
            $table->unsignedSmallInteger('font_weight')->default(700);
            $table->decimal('letter_spacing', 3, 2)->default(0.25);
            $table->decimal('padding_left_mm', 4, 1)->default(1);
            $table->decimal('padding_right_mm', 4, 1)->default(7);
            $table->string('footer_text')->nullable()->default('Thank you for your purchase.');
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('pos_settings');
    }
};
