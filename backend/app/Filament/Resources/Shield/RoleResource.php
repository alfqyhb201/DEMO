<?php

namespace App\Filament\Resources\Shield;

use BezhanSalleh\FilamentShield\Resources\RoleResource as BaseRoleResource;
use Filament\Forms;
use Filament\Forms\Form;
use BezhanSalleh\FilamentShield\Support\Utils;
use BezhanSalleh\FilamentShield\Forms\ShieldSelectAllToggle;
use Illuminate\Validation\Rules\Unique;
use Filament\Facades\Filament;
use Illuminate\Support\HtmlString;
use Illuminate\Database\Eloquent\Model;
use App\Filament\Resources\Shield\RoleResource\Pages;

class RoleResource extends BaseRoleResource
{
    protected static ?string $navigationGroup = 'إدارة المستخدمين';

    public static function form(Form $form): Form
    {
        return $form
            ->schema([
                Forms\Components\Tabs::make('Role Details')
                    ->tabs([
                        Forms\Components\Tabs\Tab::make('البيانات الأساسية')
                            ->icon('heroicon-o-identification')
                            ->schema([
                                Forms\Components\Grid::make()
                                    ->schema([
                                        Forms\Components\TextInput::make('name')
                                            ->label('اسم الدور')
                                            ->unique(ignoreRecord: true)
                                            ->required()
                                            ->maxLength(255),
                                        Forms\Components\TextInput::make('guard_name')
                                            ->label('Guard Name')
                                            ->default(Utils::getFilamentAuthGuard())
                                            ->nullable()
                                            ->maxLength(255)
                                            ->hidden(), // Hide guard name as it's technical
                                        ShieldSelectAllToggle::make('select_all')
                                            ->onIcon('heroicon-s-shield-check')
                                            ->offIcon('heroicon-s-shield-exclamation')
                                            ->label('تحديد الكل')
                                            ->helperText('منح جميع الصلاحيات لهذا الدور')
                                            ->dehydrated(fn(bool $state): bool => $state),
                                    ])
                                    ->columns(2),
                            ]),

                        Forms\Components\Tabs\Tab::make('إدارة العملاء والوكلاء')
                            ->icon('heroicon-o-users')
                            ->schema([
                                Forms\Components\Section::make('العملاء')
                                    ->schema([
                                        Forms\Components\CheckboxList::make('permissions_clients')
                                            ->label('')
                                            ->options([
                                                'view_client' => 'عرض العملاء',
                                                'create_client' => 'إضافة عميل جديد',
                                                'update_client' => 'تعديل بيانات العميل',
                                                'delete_client' => 'حذف العميل',
                                                'view_client_locations' => 'عرض مواقع العملاء على الخريطة',
                                            ])
                                            ->bulkToggleable()
                                            ->columns(2)
                                            ->afterStateHydrated(fn(Forms\Components\CheckboxList $component, ?Model $record) => $record ? $component->state($record->permissions->pluck('name')->toArray()) : null)
                                            ->dehydrated(false),
                                    ]),
                                Forms\Components\Section::make('الوكلاء')
                                    ->schema([
                                        Forms\Components\CheckboxList::make('permissions_agents')
                                            ->label('')
                                            ->options([
                                                'view_agent' => 'عرض الوكلاء',
                                                'create_agent' => 'إضافة وكيل جديد',
                                                'update_agent' => 'تعديل بيانات الوكيل',
                                                'delete_agent' => 'حذف الوكيل',
                                                'view_agent_locations' => 'عرض مواقع الوكلاء',
                                            ])
                                            ->bulkToggleable()
                                            ->columns(2)
                                            ->afterStateHydrated(fn(Forms\Components\CheckboxList $component, ?Model $record) => $record ? $component->state($record->permissions->pluck('name')->toArray()) : null)
                                            ->dehydrated(false),
                                    ]),
                            ]),

                        Forms\Components\Tabs\Tab::make('الحملات والمهام')
                            ->icon('heroicon-o-clipboard-document-list')
                            ->schema([
                                Forms\Components\Section::make('الحملات')
                                    ->schema([
                                        Forms\Components\CheckboxList::make('permissions_campaigns')
                                            ->label('')
                                            ->options([
                                                'view_campaign' => 'عرض الحملات',
                                                'create_campaign' => 'إنشاء حملة جديدة',
                                                'update_campaign' => 'تعديل الحملة',
                                                'delete_campaign' => 'حذف الحملة',
                                                'publish_campaign' => 'نشر الحملة',
                                                'assign_campaign' => 'إسناد الحملة',
                                            ])
                                            ->bulkToggleable()
                                            ->columns(2)
                                            ->afterStateHydrated(fn(Forms\Components\CheckboxList $component, ?Model $record) => $record ? $component->state($record->permissions->pluck('name')->toArray()) : null)
                                            ->dehydrated(false),
                                    ]),
                                Forms\Components\Section::make('المهام')
                                    ->schema([
                                        Forms\Components\CheckboxList::make('permissions_tasks')
                                            ->label('')
                                            ->options([
                                                'view_task' => 'عرض المهام',
                                                'create_task' => 'إنشاء مهمة جديدة',
                                                'update_task' => 'تعديل المهمة',
                                                'delete_task' => 'حذف المهمة',
                                                'assign_task' => 'إسناد المهمة',
                                                'approve_task' => 'اعتماد المهمة',
                                            ])
                                            ->bulkToggleable()
                                            ->options([
                                                'view_evaluation' => 'عرض التقييمات',
                                                'create_evaluation' => 'إنشاء تقييم',
                                                'update_evaluation' => 'تعديل التقييم',
                                                'delete_evaluation' => 'حذف التقييم',
                                            ])
                                            ->bulkToggleable()
                                            ->columns(2)
                                            ->afterStateHydrated(fn(Forms\Components\CheckboxList $component, ?Model $record) => $record ? $component->state($record->permissions->pluck('name')->toArray()) : null)
                                            ->dehydrated(false),
                                    ]),
                            ]),

                        Forms\Components\Tabs\Tab::make('لوحة التحكم والنظام')
                            ->icon('heroicon-o-computer-desktop')
                            ->schema([
                                Forms\Components\Section::make('الويدجت (Widgets)')
                                    ->schema([
                                        Forms\Components\CheckboxList::make('permissions_widgets')
                                            ->label('')
                                            ->options([
                                                'view_stats_widget' => 'إحصائيات عامة',
                                                'view_map_widget' => 'الخريطة المصغرة',
                                                'view_performance_widget' => 'مؤشرات الأداء',
                                                'view_activities_widget' => 'النشاطات الأخيرة',
                                                'view_quick_reports_widget' => 'تقارير سريعة',
                                            ])
                                            ->bulkToggleable()
                                            ->columns(2)
                                            ->afterStateHydrated(fn(Forms\Components\CheckboxList $component, ?Model $record) => $record ? $component->state($record->permissions->pluck('name')->toArray()) : null)
                                            ->dehydrated(false),
                                    ]),
                                Forms\Components\Section::make('الخريطة والتتبع')
                                    ->schema([
                                        Forms\Components\CheckboxList::make('permissions_map')
                                            ->label('')
                                            ->options([
                                                'access_map_view' => 'الوصول للخريطة',
                                                'track_live_location' => 'تتبع مباشر',
                                                'view_map_layers' => 'عرض طبقات الخريطة',
                                                'app_view_map' => 'عرض الخريطة (تطبيق)',
                                            ])
                                            ->bulkToggleable()
                                            ->columns(2)
                                            ->afterStateHydrated(fn(Forms\Components\CheckboxList $component, ?Model $record) => $record ? $component->state($record->permissions->pluck('name')->toArray()) : null)
                                            ->dehydrated(false),
                                    ]),
                                Forms\Components\Section::make('إعدادات النظام')
                                    ->schema([
                                        Forms\Components\CheckboxList::make('permissions_system')
                                            ->label('')
                                            ->options([
                                                'manage_roles' => 'إدارة الأدوار والصلاحيات',
                                                'manage_users' => 'إدارة المستخدمين',
                                                'manage_settings' => 'الإعدادات العامة',
                                                'view_audit_logs' => 'سجلات النظام',
                                                'distribute_gifts' => 'صرف الهدايا',
                                            ])
                                            ->bulkToggleable()
                                            ->columns(2)
                                            ->afterStateHydrated(fn(Forms\Components\CheckboxList $component, ?Model $record) => $record ? $component->state($record->permissions->pluck('name')->toArray()) : null)
                                            ->dehydrated(false),
                                    ]),
                            ]),
                    ])->columnSpanFull(),
            ]);
    }

    public static function getPages(): array
    {
        return [
            'index' => Pages\ListRoles::route('/'),
            'create' => Pages\CreateRole::route('/create'),
            'edit' => Pages\EditRole::route('/{record}/edit'),
        ];
    }
}
