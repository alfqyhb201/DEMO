<?php
require __DIR__ . '/vendor/autoload.php';
$app = require __DIR__ . '/bootstrap/app.php';
$app->make(\Illuminate\Contracts\Console\Kernel::class)->bootstrap();

$campaign = \App\Models\Campaign::with(['tasks', 'objectives'])->find(11);

if ($campaign) {
    echo "Campaign: {$campaign->name}\n";
    echo "Objectives Count: " . $campaign->objectives->count() . "\n";
    foreach ($campaign->objectives as $obj) {
        echo " - Objective: {$obj->title} (ID: {$obj->id})\n";
    }
    echo "Tasks Count: " . $campaign->tasks->count() . "\n";
    foreach ($campaign->tasks as $task) {
        echo " - Task: {$task->title} (Objective ID: " . ($task->objective_id ?? 'NULL') . ")\n";
    }
}
