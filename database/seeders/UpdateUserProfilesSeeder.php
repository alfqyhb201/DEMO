<?php

namespace Database\Seeders;

use App\Models\User;
use Illuminate\Database\Seeder;

class UpdateUserProfilesSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $users = [
            'admin@algabli.com' => [
                'location' => 'صنعاء',
                'address' => 'شارع حدة، جوار الكميم مول',
                'bio' => 'مدير النظام المسؤول عن إدارة الصلاحيات والإعدادات العامة.',
                'skills' => ['إدارة أنظمة', 'أمن سيبراني', 'تطوير برمجيات'],
            ],
            'manager@algabli.com' => [
                'location' => 'صنعاء',
                'address' => 'السبعين، شارع 14 أكتوبر',
                'bio' => 'مدير العمليات والمبيعات، يشرف على سير العمل اليومي.',
                'skills' => ['قيادة', 'تخطيط استراتيجي', 'إدارة فرق'],
            ],
            'mohamed@algabli.com' => [
                'location' => 'عدن',
                'address' => 'كريتر، شارع الملكة أروى',
                'bio' => 'مسوق محترف ذو خبرة في السوق المحلي.',
                'skills' => ['تسويق رقمي', 'تحليل سوق', 'علاقات عامة'],
            ],
            'ali@algabli.com' => [
                'location' => 'تعز',
                'address' => 'المسبح، شارع جمال',
                'bio' => 'مشرف ميداني يتابع تنفيذ الحملات على أرض الواقع.',
                'skills' => ['عمل ميداني', 'إدارة لوجستية', 'كتابة تقارير'],
            ],
            'khaled@algabli.com' => [
                'location' => 'إب',
                'address' => 'شارع العدين، جوار الجامعة',
                'bio' => 'مندوب مبيعات نشيط يغطي منطقة إب وضواحيها.',
                'skills' => ['مبيعات مباشرة', 'تفاوض', 'قيادة مركبات'],
            ],
            'viewer@algabli.com' => [
                'location' => 'صنعاء',
                'address' => 'شميلة، شارع تعز',
                'bio' => 'مراقب جودة ومراجع للتقارير والبيانات.',
                'skills' => ['تدقيق', 'تحليل بيانات', 'ضمان جودة'],
            ],
        ];

        foreach ($users as $email => $data) {
            $user = User::where('email', $email)->first();
            if ($user) {
                $user->update($data);
                $this->command->info("Updated profile for user: {$user->name}");
            } else {
                $this->command->warn("User not found: {$email}");
            }
        }
    }
}
