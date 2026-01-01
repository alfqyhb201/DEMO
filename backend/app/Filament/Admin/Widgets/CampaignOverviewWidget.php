<?php

namespace App\Filament\Admin\Widgets;

use App\Models\Campaign;
use App\Models\Task;
use Filament\Widgets\StatsOverviewWidget as BaseWidget;
use Filament\Widgets\StatsOverviewWidget\Stat;

class CampaignOverviewWidget extends BaseWidget
{
    protected function getStats(): array
    {
        return [
            Stat::make('Active Campaigns', Campaign::active()->count())
                ->description('Currently running')
                ->descriptionIcon('heroicon-m-play')
                ->color('success'),

            Stat::make('Total Tasks', Task::count())
                ->description('All time tasks')
                ->descriptionIcon('heroicon-m-clipboard-document-list')
                ->color('primary'),

            Stat::make('Pending Tasks', Task::where('status', '!=', 'done')->count())
                ->description('Tasks needing attention')
                ->descriptionIcon('heroicon-m-clock')
                ->color('warning'),
        ];
    }
}
