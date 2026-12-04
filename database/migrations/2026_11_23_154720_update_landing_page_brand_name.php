<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\DB;

return new class extends Migration
{
    public function up(): void
    {
        DB::table('landing_pages')
            ->where('brand_name', 'My POS')
            ->update(['brand_name' => 'Prantik']);
    }

    public function down(): void
    {
        DB::table('landing_pages')
            ->where('brand_name', 'Prantik')
            ->update(['brand_name' => 'My POS']);
    }
};
