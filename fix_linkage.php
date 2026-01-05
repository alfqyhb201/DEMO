<?php
require __DIR__ . '/vendor/autoload.php';
$app = require __DIR__ . '/bootstrap/app.php';
$app->make(\Illuminate\Contracts\Console\Kernel::class)->bootstrap();

$tasks = [
    'مسح المنطقة المحددة' => 18,
    'تسجيل بيانات العملاء الجدد' => 18,
    'تصوير واجهات المحلات' => 18,
    'زيارة العملاء في القائمة' => 19,
];

foreach ($tasks as $title => $objectiveId) {
    \App\Models\Task::where('title', $title)
        ->where('campaign_id', 11)
        ->update(['objective_id' => $objectiveId]);
}

echo "Tasks linked to objectives successfully.\n";
