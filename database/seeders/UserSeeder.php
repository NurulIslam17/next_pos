<?php

namespace Database\Seeders;

use App\Models\Shop;
use App\Models\User;
use Illuminate\Database\Seeder;

class UserSeeder extends Seeder
{
    private const PASSWORD = 'prantik@2026';

    public function run(): void
    {

        $cities = [
            ['code' => 'DHK', 'name' => 'ঢাকা', 'name_en' => 'dhaka'],
            ['code' => 'CTG', 'name' => 'চট্টগ্রাম', 'name_en' => 'chittagong'],
            ['code' => 'KHL', 'name' => 'খুলনা', 'name_en' => 'khulna'],
            ['code' => 'RAJ', 'name' => 'রাজশাহী', 'name_en' => 'rajshahi'],
            ['code' => 'SYL', 'name' => 'সিলেট', 'name_en' => 'sylhet'],
            ['code' => 'BAR', 'name' => 'বরিশাল', 'name_en' => 'barisal'],
            ['code' => 'RNG', 'name' => 'রংপুর', 'name_en' => 'rangpur'],
            ['code' => 'MYM', 'name' => 'ময়মনসিংহ', 'name_en' => 'mymensingh'],
        ];
        // Super admin: full access across every shop.
        User::updateOrCreate(
            ['email' => 'admin@prantikdss.govt.bd'],
            $this->profile('Super Admin', 0, null, 80000),
        )->syncRoles('super_admin');

        // Viewer: read-only access to the whole system.
        User::updateOrCreate(
            ['email' => 'viewer@prantikdss.govt.bd'],
            $this->profile('Viewer', 9, null, 25000),
        )->syncRoles('viewer');

        // One manager per shop.
        foreach (Shop::orderBy('id')->get() as $i => $shop) {
            User::updateOrCreate(
                ['email' => $cities[$i]['name_en'].'@prantikdss.govt.bd'],
                $this->profile("পরিচালক - {$cities[$i]['name']}", $i + 1, $shop->id, 35000),
            )->syncRoles('manager');
        }
    }

    /**
     * Placeholder profile data; replace with real employee details.
     */
    private function profile(string $name, int $n, ?int $shopId, float $salary): array
    {
        return [
            'name' => $name,
            'password' => self::PASSWORD,
            'shop_id' => $shopId,
            'phone' => sprintf('0171000%04d', $n),
            'nid_number' => sprintf('199012345%04d', $n),
            'date_of_birth' => '1990-01-01',
            'permanent_address' => 'Village, Upazila, District',
            'present_address' => 'Dhaka, Bangladesh',
            'salary_account_name' => $name,
            'salary_account_number' => sprintf('1020030%05d', $n),
            'bank_name' => 'Sample Bank Ltd.',
            'salary' => $salary,
            'joining_date' => '2024-01-01',
            'is_active' => true,
        ];
    }
}
