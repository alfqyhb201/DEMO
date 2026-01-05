<?php

namespace App\Filament\Admin\Widgets;

use App\Models\User;
use Filament\Tables;
use Filament\Tables\Table;
use Filament\Widgets\TableWidget as BaseWidget;
use Illuminate\Database\Eloquent\Builder;

class UserPerformanceWidget extends BaseWidget
{
    protected static ?string $heading = 'User Performance Leaderboard';

    protected int | string | array $columnSpan = 'full';

    public function table(Table $table): Table
    {
        return $table
            ->query(
                User::query()->withSum('achievements', 'points')
                    ->orderByDesc('achievements_sum_points')
                    ->take(10)
            )
            ->columns([
                Tables\Columns\TextColumn::make('name')
                    ->label('User')
                    ->sortable(),
                Tables\Columns\TextColumn::make('achievements_sum_points')
                    ->label('Total Points')
                    ->numeric()
                    ->sortable()
                    ->badge()
                    ->color('success'),
                Tables\Columns\TextColumn::make('achievements_count') // Requires withCount in query or separate relationship
                    ->counts('achievements')
                    ->label('Achievements Count'),
            ]);
    }
}
