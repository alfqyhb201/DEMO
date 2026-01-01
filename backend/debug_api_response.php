<?php
require __DIR__ . '/vendor/autoload.php';
$app = require __DIR__ . '/bootstrap/app.php';
$app->make(\Illuminate\Contracts\Console\Kernel::class)->bootstrap();

$id = 11; // Campaign "محمد علي"
$campaign = \App\Models\Campaign::with(['creator', 'tasks' => function ($query) {
    $query->orderBy('due_date', 'asc');
}])->find($id);

if ($campaign) {
    echo json_encode($campaign, JSON_PRETTY_PRINT | JSON_UNESCAPED_UNICODE);
} else {
    echo "Campaign not found";
}
