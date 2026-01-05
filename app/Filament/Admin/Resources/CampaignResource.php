<?php

namespace App\Filament\Admin\Resources;

use App\Filament\Admin\Resources\CampaignResource\Pages;
use App\Filament\Admin\Resources\CampaignResource\RelationManagers;
use App\Models\Campaign;
use Filament\Forms;
use Filament\Forms\Form;
use Filament\Resources\Resource;
use Filament\Tables;
use Filament\Tables\Table;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\SoftDeletingScope;
use Illuminate\Database\Eloquent\Collection;

class CampaignResource extends Resource
{
    protected static ?string $model = Campaign::class;

    protected static ?string $navigationIcon = 'heroicon-o-rectangle-stack';

    public static function canCreate(): bool
    {
        return auth()->user()->can('create_campaign');
    }

    public static function getModelLabel(): string
    {
        return 'حملة';
    }

    public static function getPluralModelLabel(): string
    {
        return 'الحملات';
    }

    public static function form(Form $form): Form
    {
        return $form
            ->schema([
                Forms\Components\Wizard::make([
                    Forms\Components\Wizard\Step::make('Basic Info')
                        ->icon('heroicon-o-information-circle')
                        ->schema([
                            Forms\Components\TextInput::make('name')
                                ->required()
                                ->maxLength(255)
                                ->columnSpan(1),
                            Forms\Components\Select::make('type')
                                ->options([
                                    'field' => 'Field Marketing',
                                    'phone' => 'Phone Campaign',
                                    'digital' => 'Digital Marketing',
                                    'sales' => 'Sales',
                                    'ads' => 'Ads',
                                ])
                                ->required()
                                ->columnSpan(1)
                                ->native(false),
                            Forms\Components\Select::make('status')
                                ->options([
                                    'draft' => 'Draft',
                                    'active' => 'Active',
                                    'paused' => 'Paused',
                                    'completed' => 'Completed',
                                ])
                                ->default('draft')
                                ->required()
                                ->columnSpan(1)
                                ->native(false),
                            Forms\Components\Select::make('template_id')
                                ->relationship('template', 'name')
                                ->searchable()
                                ->preload()
                                ->columnSpan(1)
                                ->native(false),
                            Forms\Components\DatePicker::make('start_date')
                                ->native(false),
                            Forms\Components\DatePicker::make('end_date')
                                ->native(false),
                            Forms\Components\Select::make('users')
                                ->relationship('users', 'name')
                                ->multiple()
                                ->preload()
                                ->searchable()
                                ->columnSpanFull(),
                            Forms\Components\Textarea::make('description')
                                ->columnSpanFull()
                                ->rows(3),
                            Forms\Components\Hidden::make('creator_id')
                                ->default(\Illuminate\Support\Facades\Auth::id()),
                        ])
                        ->columns(2),
                    Forms\Components\Wizard\Step::make('Objectives')
                        ->icon('heroicon-o-eye')
                        ->schema([
                            Forms\Components\Repeater::make('objectives')
                                ->relationship()
                                ->schema([
                                    Forms\Components\Select::make('type')
                                        ->options([
                                            'primary' => 'Primary',
                                            'secondary' => 'Secondary',
                                        ])
                                        ->default('primary')
                                        ->required(),
                                    Forms\Components\TextInput::make('title')->required()->live(onBlur: true),
                                    Forms\Components\Textarea::make('description'),
                                ])
                                ->columns(2)
                                ->live(), // Make the repeater live so tasks can see changes
                        ]),
                    Forms\Components\Wizard\Step::make('Tasks')
                        ->icon('heroicon-o-clipboard-document-list')
                        ->schema([
                            Forms\Components\Repeater::make('tasks')
                                ->relationship()
                                ->schema([
                                    Forms\Components\Select::make('objective_id')
                                        ->label('Linked Objective')
                                        ->relationship('objective', 'title')
                                        ->searchable()
                                        ->preload()
                                        ->hidden(fn(string $operation) => $operation === 'create')
                                        ->helperText('You can link tasks to objectives after creating the campaign.'),
                                    Forms\Components\TextInput::make('title')->required(),
                                    Forms\Components\Textarea::make('description'),
                                    Forms\Components\Select::make('priority')
                                        ->options(['low' => 'Low', 'medium' => 'Medium', 'high' => 'High'])
                                        ->default('medium'),
                                    Forms\Components\DateTimePicker::make('due_date'),

                                    // Add Checkpoints Repeater
                                    Forms\Components\Repeater::make('checkpoints')
                                        ->relationship()
                                        ->schema([
                                            Forms\Components\TextInput::make('title')->required(),
                                            Forms\Components\Select::make('type')
                                                ->options([
                                                    'checkbox' => 'Checkbox',
                                                    'text' => 'Text',
                                                    'photo' => 'Photo',
                                                    'location' => 'Location',
                                                ])
                                                ->default('checkbox'),
                                            Forms\Components\Toggle::make('is_required')->default(true),
                                        ])
                                        ->columnSpanFull(),
                                ])
                                ->columns(2)
                                ->defaultItems(0),
                        ]),
                    Forms\Components\Wizard\Step::make('Review')
                        ->icon('heroicon-o-check-badge')
                        ->schema([
                            Forms\Components\Placeholder::make('review_text')
                                ->content('Please review the campaign details before creating.'),
                        ]),
                ])->columnSpanFull(),
            ]);
    }

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                Tables\Columns\TextColumn::make('id')->sortable(),
                Tables\Columns\TextColumn::make('name')->searchable()->sortable(),
                Tables\Columns\TextColumn::make('type')
                    ->badge()
                    ->color(fn(string $state): string => match ($state) {
                        'field' => 'success',
                        'phone' => 'info',
                        'digital' => 'warning',
                        'sales' => 'danger',
                        'ads' => 'primary',
                        default => 'gray',
                    }),
                Tables\Columns\TextColumn::make('status')
                    ->badge()
                    ->color(fn(string $state): string => match ($state) {
                        'active' => 'success',
                        'paused' => 'warning',
                        'completed' => 'info',
                        'archived' => 'danger',
                        'draft' => 'gray',
                        default => 'gray',
                    }),
                Tables\Columns\TextColumn::make('progress')
                    ->label('Progress')
                    ->numeric()
                    ->sortable()
                    ->formatStateUsing(fn($state) => $state . '%')
                    ->color(fn($state) => $state >= 100 ? 'success' : ($state > 50 ? 'warning' : 'danger')),
                Tables\Columns\TextColumn::make('start_date')->date()->sortable(),
                Tables\Columns\TextColumn::make('end_date')->date()->sortable(),
                Tables\Columns\TextColumn::make('created_at')->dateTime()->sortable()->toggleable(isToggledHiddenByDefault: true),
            ])
            ->filters([
                Tables\Filters\SelectFilter::make('status')
                    ->options([
                        'draft' => 'Draft',
                        'active' => 'Active',
                        'paused' => 'Paused',
                        'completed' => 'Completed',
                        'archived' => 'Archived',
                    ]),
                Tables\Filters\Filter::make('start_date')
                    ->form([
                        Forms\Components\DatePicker::make('from'),
                        Forms\Components\DatePicker::make('until'),
                    ])
                    ->query(function (Builder $query, array $data): Builder {
                        return $query
                            ->when(
                                $data['from'],
                                fn(Builder $query, $date): Builder => $query->whereDate('start_date', '>=', $date),
                            )
                            ->when(
                                $data['until'],
                                fn(Builder $query, $date): Builder => $query->whereDate('start_date', '<=', $date),
                            );
                    }),
            ])
            ->actions([
                Tables\Actions\EditAction::make(),
                Tables\Actions\Action::make('publish')
                    ->label('Publish')
                    ->icon('heroicon-o-rocket-launch')
                    ->color('success')
                    ->requiresConfirmation()
                    ->action(fn(Campaign $record) => $record->update(['status' => 'active']))
                    ->visible(fn(Campaign $record) => $record->status === 'draft'),
                Tables\Actions\Action::make('archive')
                    ->label('Archive')
                    ->icon('heroicon-o-archive-box')
                    ->color('danger')
                    ->requiresConfirmation()
                    ->action(fn(Campaign $record) => $record->update(['status' => 'archived']))
                    ->visible(fn(Campaign $record) => $record->status !== 'archived'),
                Tables\Actions\Action::make('restore')
                    ->label('Restore')
                    ->icon('heroicon-o-arrow-path')
                    ->color('success')
                    ->requiresConfirmation()
                    ->action(fn(Campaign $record) => $record->update(['status' => 'draft']))
                    ->visible(fn(Campaign $record) => $record->status === 'archived'),
            ])
            ->bulkActions([
                Tables\Actions\BulkActionGroup::make([
                    Tables\Actions\DeleteBulkAction::make(),
                    Tables\Actions\BulkAction::make('archive')
                        ->label('Archive Selected')
                        ->icon('heroicon-o-archive-box')
                        ->color('danger')
                        ->requiresConfirmation()
                        ->action(fn(Collection $records) => $records->each->update(['status' => 'archived'])),
                ]),
            ]);
    }

    public static function getRelations(): array
    {
        return [
            RelationManagers\UsersRelationManager::class,
            RelationManagers\ActivitiesRelationManager::class,
        ];
    }

    public static function getPages(): array
    {
        return [
            'index' => Pages\ListCampaigns::route('/'),
            'create' => Pages\CreateCampaign::route('/create'),
            'edit' => Pages\EditCampaign::route('/{record}/edit'),
        ];
    }
}
