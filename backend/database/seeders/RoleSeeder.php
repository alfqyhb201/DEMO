<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\User;
use Spatie\Permission\Models\Role;
use Spatie\Permission\Models\Permission;

class RoleSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        // Reset cached roles and permissions
        app()[\Spatie\Permission\PermissionRegistrar::class]->forgetCachedPermissions();

        // Create permissions
        $permissions = [
            // --- Clients (العملاء) ---
            'view_client',
            'create_client',
            'update_client',
            'delete_client',
            'view_client_locations', // عرض مواقع العملاء

            // --- Agents (الوكلاء) ---
            'view_agent',
            'create_agent',
            'update_agent',
            'delete_agent',
            'view_agent_locations', // عرض مواقع الوكلاء

            // --- Tasks (المهام) ---
            'view_task',
            'create_task',
            'update_task',
            'delete_task',
            'assign_task', // إسناد مهمة
            'approve_task', // اعتماد مهمة

            // --- Campaigns (الحملات) ---
            'view_campaign',
            'create_campaign',
            'update_campaign',
            'delete_campaign',
            'publish_campaign', // نشر حملة
            'assign_campaign', // إسناد حملة

            // --- Field Reports (التقارير الميدانية) ---
            'view_field_report',
            'create_field_report',
            'update_field_report',
            'delete_field_report',

            // --- Evaluations (التقييمات) ---
            'view_evaluation',
            'create_evaluation',
            'update_evaluation',
            'delete_evaluation',

            // --- Reports & Analytics (التقارير والتحليلات) ---
            'view_report',
            'export_report',
            'view_reports_page', // صفحة التقارير

            // --- Dashboard Widgets (الويدجت) ---
            'view_stats_widget', // إحصائيات عامة
            'view_map_widget', // الخريطة المصغرة
            'view_performance_widget', // الأداء
            'view_activities_widget', // النشاطات الأخيرة
            'view_quick_reports_widget', // تقارير سريعة

            // --- Map & Tracking (الخريطة والتتبع) ---
            'access_map_view', // الوصول للخريطة
            'track_live_location', // تتبع مباشر
            'view_map_layers', // طبقات الخريطة

            // --- System & Settings (النظام والإعدادات) ---
            'manage_roles', // إدارة الأدوار
            'manage_users', // إدارة المستخدمين
            'manage_settings', // الإعدادات العامة
            'view_audit_logs', // سجلات النظام

            // --- Features (ميزات خاصة) ---
            'distribute_gifts', // صرف الهدايا
        ];

        foreach ($permissions as $permission) {
            Permission::firstOrCreate(['name' => $permission]);
        }

        // Create roles and assign permissions

        // Super Admin - has all permissions
        $superAdmin = Role::firstOrCreate(['name' => 'super_admin']);
        $superAdmin->givePermissionTo(Permission::all());

        // Manager - can manage everything except users
        $manager = Role::firstOrCreate(['name' => 'manager']);
        $manager->givePermissionTo([
            'view_client',
            'create_client',
            'update_client',
            'delete_client',
            'view_task',
            'create_task',
            'update_task',
            'delete_task',
            // 'assign_task',
            'view_campaign',
            'create_campaign',
            'update_campaign',
            'delete_campaign',
            'view_field_report',
            'create_field_report',
            'update_field_report',
            'delete_field_report',
            'view_evaluation',
            'create_evaluation',
            'update_evaluation',
            'delete_evaluation',
            'view_report',
            'export_report',
        ]);

        // Field Agent - can view and create clients, tasks, reports
        $fieldAgent = Role::firstOrCreate(['name' => 'field_agent']);
        $fieldAgent->givePermissionTo([
            'view_client',
            'create_client',
            'update_client',
            'view_task',
            'update_task',
            'view_campaign',
            'view_field_report',
            'create_field_report',
            'update_field_report',
            'view_evaluation',
            'create_evaluation',
        ]);

        // Viewer - read-only access
        $viewer = Role::firstOrCreate(['name' => 'viewer']);
        $viewer->givePermissionTo([
            'view_client',
            'view_task',
            'view_campaign',
            'view_field_report',
            'view_evaluation',
            'view_report',
        ]);
    }
}
