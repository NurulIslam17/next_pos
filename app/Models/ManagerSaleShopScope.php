<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Scope;

class ManagerSaleShopScope implements Scope
{
    public function apply(Builder $builder, Model $model): void
    {
        $user = auth()->user();

        if ($user instanceof User && $user->hasRole('manager')) {
            $shopId = $user->shop_id ?? -1;

            $builder->where(fn (Builder $query) => $query
                ->where($model->qualifyColumn('shop_id'), $shopId)
                ->orWhere($model->qualifyColumn('seller_shop_id'), $shopId));
        }
    }
}
