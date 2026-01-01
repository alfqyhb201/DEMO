<?php
require __DIR__ . '/vendor/autoload.php';
$app = require __DIR__ . '/bootstrap/app.php';
$app->make(\Illuminate\Contracts\Console\Kernel::class)->bootstrap();

$campaigns = \App\Models\Campaign::with('tasks')->get();

foreach ($campaigns as $campaign) {
    echo "Campaign: {$campaign->name} (ID: {$campaign->id})\n";
    echo "Tasks Count: " . $campaign->tasks->count() . "\n";
    foreach ($campaign->tasks as $task) {
        echo " - Task: {$task->title} (ID: {$task->id}, Assigned To: " . ($task->assigned_to ?? 'Unassigned') . ")\n";
    }
    echo "--------------------------------------------------\n";
}
