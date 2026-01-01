<?php

namespace App\Filament\Admin\Resources\CampaignResource\RelationManagers;

use Filament\Forms;
use Filament\Forms\Form;
use Filament\Resources\RelationManagers\RelationManager;
use Filament\Tables;
use Filament\Tables\Table;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\SoftDeletingScope;

class ActivitiesRelationManager extends RelationManager
{
    protected static string $relationship = 'activities';

    protected static ?string $title = 'History & Audit Log';

    public function table(Table $table): Table
    {
        return $table
            ->recordTitleAttribute('description')
            ->columns([
                Tables\Columns\TextColumn::make('description')
                    ->label('Activity')
                    ->searchable()
                    ->wrap(),
                Tables\Columns\TextColumn::make('user.name')
                    ->label('User')
                    ->sortable(),
                Tables\Columns\TextColumn::make('platform')
                    ->badge()
                    ->colors([
                        'primary' => 'admin',
                        'success' => 'mobile',
                        'gray' => 'unknown',
                    ]),
                Tables\Columns\TextColumn::make('ip_address')
                    ->label('IP Address')
                    ->toggleable(isToggledHiddenByDefault: true),
                Tables\Columns\TextColumn::make('created_at')
                    ->dateTime()
                    ->sortable()
                    ->label('Date'),
            ])
            ->filters([
                //
            ])
            ->headerActions([
                // History is read-only
            ])
            ->actions([
                Tables\Actions\ViewAction::make()
                    ->label('View Details'),
            ])
            ->bulkActions([
                // History is read-only
            ])
            ->defaultSort('created_at', 'desc');
    }

    public function infolist(\Filament\Infolists\Infolist $infolist): \Filament\Infolists\Infolist
    {
        return $infolist
            ->schema([
                \Filament\Infolists\Components\Section::make('Activity Details')
                    ->schema([
                        \Filament\Infolists\Components\TextEntry::make('description')->columnSpanFull(),
                        \Filament\Infolists\Components\TextEntry::make('user.name')->label('User'),
                        \Filament\Infolists\Components\TextEntry::make('created_at')->dateTime(),
                        \Filament\Infolists\Components\TextEntry::make('platform')->badge(),
                        \Filament\Infolists\Components\TextEntry::make('ip_address'),
                        \Filament\Infolists\Components\TextEntry::make('user_agent')->columnSpanFull(),
                    ])->columns(3),

                \Filament\Infolists\Components\Section::make('Changes')
                    ->schema([
                        \Filament\Infolists\Components\KeyValueEntry::make('old_values')
                            ->label('Old Values')
                            ->keyLabel('Field')
                            ->valueLabel('Value'),
                        \Filament\Infolists\Components\KeyValueEntry::make('new_values')
                            ->label('New Values')
                            ->keyLabel('Field')
                            ->valueLabel('Value'),
                    ])->columns(2)
                    ->visible(fn($record) => !empty($record->old_values) || !empty($record->new_values)),
            ]);
    }
}
