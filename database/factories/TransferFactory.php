<?php

namespace Database\Factories;

use App\Models\Shop;
use App\Models\Transfer;
use Illuminate\Database\Eloquent\Factories\Factory;

/**
 * @extends Factory<Transfer>
 */
class TransferFactory extends Factory
{
    public function definition(): array
    {
        return [
            'transfer_no' => fake()->unique()->numerify('TRF-######'),
            'transfer_date' => fake()->date(),
            'from_shop_id' => fn (): int => $this->newShop(),
            'to_shop_id' => fn (): int => $this->newShop(),
            'note' => fake()->optional()->sentence(),
            'created_by' => null,
        ];
    }

    private function newShop(): int
    {
        return Shop::create([
            'name' => fake()->unique()->company(),
            'code' => strtoupper(fake()->unique()->lexify('????')),
        ])->id;
    }
}
