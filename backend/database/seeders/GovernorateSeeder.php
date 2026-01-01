<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class GovernorateSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $governorates = [
            ['name_ar' => 'أمانة العاصمة', 'name_en' => 'Amanat Al Asimah', 'code' => 'SA'],
            ['name_ar' => 'صنعاء', 'name_en' => 'Sana\'a', 'code' => 'SN'],
            ['name_ar' => 'عدن', 'name_en' => 'Aden', 'code' => 'AD'],
            ['name_ar' => 'تعز', 'name_en' => 'Taiz', 'code' => 'TA'],
            ['name_ar' => 'الحديدة', 'name_en' => 'Al Hudaydah', 'code' => 'HU'],
            ['name_ar' => 'إب', 'name_en' => 'Ibb', 'code' => 'IB'],
            ['name_ar' => 'ذمار', 'name_en' => 'Dhamar', 'code' => 'DH'],
            ['name_ar' => 'حجة', 'name_en' => 'Hajjah', 'code' => 'HA'],
            ['name_ar' => 'عمران', 'name_en' => 'Amran', 'code' => 'AM'],
            ['name_ar' => 'البيضاء', 'name_en' => 'Al Bayda', 'code' => 'BA'],
            ['name_ar' => 'صعدة', 'name_en' => 'Sa\'dah', 'code' => 'SD'],
            ['name_ar' => 'المحويت', 'name_en' => 'Al Mahwit', 'code' => 'MW'],
            ['name_ar' => 'المهرة', 'name_en' => 'Al Mahrah', 'code' => 'MR'],
            ['name_ar' => 'حضرموت', 'name_en' => 'Hadramaut', 'code' => 'HD'],
            ['name_ar' => 'شبوة', 'name_en' => 'Shabwah', 'code' => 'SH'],
            ['name_ar' => 'أبين', 'name_en' => 'Abyan', 'code' => 'AB'],
            ['name_ar' => 'لحج', 'name_en' => 'Lahj', 'code' => 'LA'],
            ['name_ar' => 'الضالع', 'name_en' => 'Ad Dali\'', 'code' => 'DA'],
            ['name_ar' => 'ريمة', 'name_en' => 'Raymah', 'code' => 'RY'],
            ['name_ar' => 'الجوف', 'name_en' => 'Al Jawf', 'code' => 'JA'],
            ['name_ar' => 'مأرب', 'name_en' => 'Ma\'rib', 'code' => 'MA'],
            ['name_ar' => 'سقطرى', 'name_en' => 'Socotra', 'code' => 'SO'],
        ];

        foreach ($governorates as $governorate) {
            \App\Models\Governorate::updateOrCreate(
                ['name_en' => $governorate['name_en']],
                $governorate
            );
        }
    }
}
