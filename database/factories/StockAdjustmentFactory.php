<?php

namespace Database\Factories;

use App\Models\StockAdjustment;
use Illuminate\Database\Eloquent\Factories\Factory;

/**
 * @extends Factory<StockAdjustment>
 */
class StockAdjustmentFactory extends Factory
{
    /** @return array<string, mixed> */
    public function definition(): array
    {
        $before = fake()->numberBetween(0, 100);
        $quantity = fake()->numberBetween(1, 20);

        return [
            'adjustment_no' => fake()->unique()->numerify('ADJ-######'),
            'adjustment_date' => fake()->date(),
            'product_id' => 1,
            'shop_id' => null,
            'product_name' => fake()->words(2, true),
            'product_sku' => fake()->optional()->bothify('SKU-####'),
            'type' => StockAdjustment::TYPE_INCREASE,
            'quantity' => $quantity,
            'stock_before' => $before,
            'stock_after' => $before + $quantity,
            'reason' => fake()->optional()->word(),
            'note' => fake()->optional()->sentence(),
            'created_by' => null,
        ];
    }
}
