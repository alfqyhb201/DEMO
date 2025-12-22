<?php

namespace App\Filament\Admin\Resources;

use App\Filament\Admin\Resources\StockMovementResource\Pages;
use App\Filament\Admin\Resources\StockMovementResource\RelationManagers;
use App\Models\StockMovement;
use Filament\Forms;
use Filament\Forms\Form;
use Filament\Resources\Resource;
use Filament\Tables;
use Filament\Tables\Table;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\SoftDeletingScope;

class StockMovementResource extends Resource
{
    protected static ?string $model = StockMovement::class;

    protected static ?string $navigationIcon = 'heroicon-o-rectangle-stack';

    protected static ?string $navigationGroup = 'إدارة المخزون';

    protected static ?string $navigationLabel = 'حركات المخزون';

    protected static ?string $modelLabel = 'حركة مخزون';

    protected static ?string $pluralModelLabel = 'حركات المخزون';

    public static function form(Form $form): Form
    {
        return $form
            ->schema([
                Forms\Components\Select::make('item_id')
                    ->label('الصنف')
                    ->relationship('item', 'name')
                    ->searchable()
                    ->preload()
                    ->required(),
                Forms\Components\Select::make('type')
                    ->label('نوع الحركة')
                    ->options([
                        'in' => 'إضافة للمخزون (شراء/توريد)',
                        'out' => 'صرف من المخزون (تالف/استخدام)',
                        'adjustment' => 'تسويه جردية',
                        'return' => 'مرتجع',
                    ])
                    ->required(),
                Forms\Components\TextInput::make('quantity')
                    ->label('الكمية')
                    ->numeric()
                    ->required()
                    ->minValue(1),
                Forms\Components\Textarea::make('notes')
                    ->label('ملاحظات')
                    ->maxLength(65535)
                    ->columnSpanFull(),
            ]);
    }

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                Tables\Columns\TextColumn::make('item.name')
                    ->label('الصنف')
                    ->searchable()
                    ->sortable(),
                Tables\Columns\TextColumn::make('type')
                    ->label('نوع الحركة')
                    ->badge()
                    ->color(fn(string $state): string => match ($state) {
                        'in' => 'success',
                        'out' => 'danger',
                        'adjustment' => 'warning',
                        'return' => 'info',
                    })
                    ->formatStateUsing(fn(string $state): string => match ($state) {
                        'in' => 'إضافة',
                        'out' => 'صرف',
                        'adjustment' => 'تسويه',
                        'return' => 'مرتجع',
                        default => $state,
                    }),
                Tables\Columns\TextColumn::make('source_type')
                    ->label('المصدر')
                    ->formatStateUsing(function ($state, $record) {
                        if (!$record->source) return 'مخزون رئيسي';
                        return class_basename($state) . ': ' . ($record->source->name ?? $record->source->id);
                    }),
                Tables\Columns\TextColumn::make('destination_type')
                    ->label('الوجهة')
                    ->formatStateUsing(function ($state, $record) {
                        if (!$record->destination) return '-';
                        return class_basename($state) . ': ' . ($record->destination->name ?? $record->destination->id);
                    }),
                Tables\Columns\TextColumn::make('quantity')
                    ->label('الكمية')
                    ->numeric()
                    ->sortable(),
                Tables\Columns\TextColumn::make('creator.name')
                    ->label('بواسطة')
                    ->sortable(),
                Tables\Columns\TextColumn::make('created_at')
                    ->label('التاريخ')
                    ->dateTime()
                    ->sortable(),
            ])
            ->filters([
                Tables\Filters\SelectFilter::make('item')
                    ->relationship('item', 'name')
                    ->label('الصنف'),
                Tables\Filters\SelectFilter::make('type')
                    ->options([
                        'in' => 'إضافة',
                        'out' => 'صرف',
                        'adjustment' => 'تسويه',
                        'return' => 'مرتجع',
                    ])
                    ->label('النوع'),
            ])
            ->actions([
                // View only, usually movements are immutable log
                Tables\Actions\ViewAction::make(),
            ])
            ->bulkActions([
                // No bulk delete for audit trail usually
            ])
            ->defaultSort('created_at', 'desc');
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
            'index' => Pages\ListStockMovements::route('/'),
            'create' => Pages\CreateStockMovement::route('/create'),
            'edit' => Pages\EditStockMovement::route('/{record}/edit'),
        ];
    }
}
