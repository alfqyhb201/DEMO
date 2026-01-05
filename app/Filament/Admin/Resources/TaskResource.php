<?php

namespace App\Filament\Admin\Resources;

use App\Filament\Admin\Resources\TaskResource\Pages;
use App\Filament\Admin\Resources\TaskResource\RelationManagers;
use App\Models\Task;
use Filament\Forms;
use Filament\Forms\Form;
use Filament\Resources\Resource;
use Filament\Tables;
use Filament\Tables\Table;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\SoftDeletingScope;

class TaskResource extends Resource
{
    protected static ?string $model = Task::class;

    protected static ?string $navigationIcon = 'heroicon-o-rectangle-stack';

    public static function getModelLabel(): string
    {
        return 'مهمة';
    }

    public static function getPluralModelLabel(): string
    {
        return 'المهام';
    }

    public static function form(Form $form): Form
    {
        return $form
            ->schema([
                Forms\Components\Section::make()
                    ->icon('heroicon-o-pencil-square')
                    ->schema([
                        Forms\Components\Select::make('task_type')
                            ->label('Task Type')
                            ->options([
                                'campaign' => 'Campaign Task',
                                'individual' => 'Individual Task',
                                'personal' => 'Personal Task',
                            ])
                            ->default('individual')
                            ->reactive()
                            ->afterStateUpdated(function ($state, Forms\Set $set) {
                                if ($state === 'personal') {
                                    $set('assigned_to', auth()->id());
                                    $set('campaign_id', null);
                                }
                            }),
                        Forms\Components\Hidden::make('created_by_type')
                            ->default(fn(Forms\Get $get) => match ($get('task_type')) {
                                'personal' => 'user',
                                'campaign' => 'campaign',
                                default => 'admin',
                            }),
                        Forms\Components\TextInput::make('title')
                            ->required()
                            ->maxLength(255)
                            ->columnSpan(1),
                        Forms\Components\Select::make('campaign_id')
                            ->relationship('campaign', 'name')
                            ->searchable()
                            ->preload()
                            ->columnSpan(1)
                            ->visible(fn(Forms\Get $get) => $get('task_type') === 'campaign')
                            ->required(fn(Forms\Get $get) => $get('task_type') === 'campaign'),
                        Forms\Components\Textarea::make('description')
                            ->columnSpanFull()
                            ->rows(4),
                        Forms\Components\Select::make('status')
                            ->options([
                                'todo' => 'To Do',
                                'in_progress' => 'In Progress',
                                'done' => 'Done',
                            ])
                            ->required()
                            ->default('todo')
                            ->native(false),
                        Forms\Components\Select::make('priority')
                            ->options([
                                'low' => 'Low',
                                'medium' => 'Medium',
                                'high' => 'High',
                            ])
                            ->required()
                            ->default('medium')
                            ->native(false),
                        Forms\Components\DateTimePicker::make('due_date')
                            ->native(false),
                        Forms\Components\Select::make('assigned_to')
                            ->relationship('assignee', 'name')
                            ->searchable()
                            ->preload()
                            ->native(false)
                            ->visible(fn(Forms\Get $get) => $get('task_type') !== 'personal')
                            ->required(fn(Forms\Get $get) => $get('task_type') !== 'personal'),
                        Forms\Components\Repeater::make('required_actions')
                            ->label('الإجراءات المطلوبة (أحداث النظام)')
                            ->schema([
                                Forms\Components\Select::make('action_type')
                                    ->label('نوع الحدث')
                                    ->options([
                                        'client_acquisition' => 'تسجيل بيانات عميل جديد',
                                        'store_front_photo' => 'تصوير واجهة محل',
                                        'visit' => 'زيارة ميدانية',
                                        'update_data' => 'تحديث بيانات عميل',
                                        'invoice_creation' => 'إنشاء فاتورة',
                                    ])
                                    ->required()
                                    ->native(false),
                                Forms\Components\TextInput::make('target_count')
                                    ->label('العدد المطلوب')
                                    ->numeric()
                                    ->default(1)
                                    ->required(),
                            ])
                            ->columnSpanFull()
                            ->grid(2),
                    ])
                    ->columns(2),
            ]);
    }

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                Tables\Columns\TextColumn::make('title')
                    ->searchable(),
                Tables\Columns\TextColumn::make('campaign.name')
                    ->numeric()
                    ->sortable()
                    ->placeholder('Individual/Personal'),
                Tables\Columns\TextColumn::make('assignee.name')
                    ->numeric()
                    ->sortable(),
                Tables\Columns\TextColumn::make('status')
                    ->badge()
                    ->color(fn(string $state): string => match ($state) {
                        'todo' => 'gray',
                        'in_progress' => 'warning',
                        'done' => 'success',
                    }),
                Tables\Columns\TextColumn::make('priority')
                    ->badge()
                    ->color(fn(string $state): string => match ($state) {
                        'low' => 'gray',
                        'medium' => 'info',
                        'high' => 'danger',
                    }),
                Tables\Columns\TextColumn::make('due_date')
                    ->dateTime()
                    ->sortable(),
                Tables\Columns\TextColumn::make('created_at')
                    ->dateTime()
                    ->sortable()
                    ->toggleable(isToggledHiddenByDefault: true),
                Tables\Columns\TextColumn::make('updated_at')
                    ->dateTime()
                    ->sortable()
                    ->toggleable(isToggledHiddenByDefault: true),
            ])
            ->filters([
                Tables\Filters\SelectFilter::make('status')
                    ->options([
                        'todo' => 'To Do',
                        'in_progress' => 'In Progress',
                        'done' => 'Done',
                    ]),
                Tables\Filters\SelectFilter::make('campaign_id')
                    ->relationship('campaign', 'name')
                    ->searchable()
                    ->preload()
                    ->label('Campaign'),
                Tables\Filters\SelectFilter::make('assigned_to')
                    ->relationship('assignee', 'name')
                    ->searchable()
                    ->preload()
                    ->label('Assignee'),
                Tables\Filters\Filter::make('task_type')
                    ->form([
                        Forms\Components\Select::make('type')
                            ->options([
                                'linked' => 'Linked to Campaign',
                                'individual' => 'Individual Task',
                                'personal' => 'Personal Task',
                            ]),
                    ])
                    ->query(function (Builder $query, array $data): Builder {
                        return $query->when(
                            $data['type'],
                            fn(Builder $query, $type): Builder => match ($type) {
                                'linked' => $query->linkedToCampaign(),
                                'individual' => $query->individual(),
                                'personal' => $query->personal(),
                                default => $query,
                            }
                        );
                    }),
            ])
            ->actions([
                Tables\Actions\EditAction::make(),
            ])
            ->bulkActions([
                Tables\Actions\BulkActionGroup::make([
                    Tables\Actions\DeleteBulkAction::make(),
                ]),
            ]);
    }

    public static function getRelations(): array
    {
        return [
            //
        ];
    }

    public static function getPages(): array
    {
        return [
            'index' => Pages\ListTasks::route('/'),
            'create' => Pages\CreateTask::route('/create'),
            'edit' => Pages\EditTask::route('/{record}/edit'),
        ];
    }
}
