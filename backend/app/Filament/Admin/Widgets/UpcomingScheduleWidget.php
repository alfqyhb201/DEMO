<?php

namespace App\Filament\Admin\Widgets;

use App\Models\Task;
use Filament\Tables;
use Filament\Tables\Table;
use Filament\Widgets\TableWidget as BaseWidget;

class UpcomingScheduleWidget extends BaseWidget
{
    protected static ?string $heading = 'Upcoming Schedule (Next 7 Days)';

    protected int | string | array $columnSpan = 'full';

    protected static ?int $sort = 2;

    public static function canView(): bool
    {
        return auth()->user()->can('view_activities_widget');
    }

    public function table(Table $table): Table
    {
        return $table
            ->query(
                Task::query()
                    ->where('due_date', '>=', now())
                    ->where('due_date', '<=', now()->addDays(7))
                    ->orderBy('due_date', 'asc')
            )
            ->columns([
                Tables\Columns\TextColumn::make('title')
                    ->label('Task')
                    ->searchable()
                    ->weight('bold'),
                Tables\Columns\TextColumn::make('campaign.name')
                    ->label('Campaign')
                    ->badge()
                    ->color('gray'),
                Tables\Columns\TextColumn::make('due_date')
                    ->label('Due')
                    ->dateTime('l, d M h:i A')
                    ->color('danger')
                    ->weight('bold'),
                Tables\Columns\TextColumn::make('priority')
                    ->badge()
                    ->color(fn(string $state): string => match ($state) {
                        'high' => 'danger',
                        'medium' => 'warning',
                        'low' => 'success',
                        default => 'gray',
                    }),
                Tables\Columns\TextColumn::make('assignee.name')
                    ->label('Assigned To')
                    ->icon('heroicon-m-user'),
            ])
            ->actions([
                Tables\Actions\Action::make('view')
                    ->url(fn(Task $record): string => route('filament.admin.resources.tasks.edit', $record))
                    ->icon('heroicon-m-eye'),
            ]);
    }
}
