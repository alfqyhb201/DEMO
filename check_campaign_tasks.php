<?php

use App\Models\Task;
use App\Models\User;
use App\Models\Campaign;

require __DIR__ . '/vendor/autoload.php';
$app = require_once __DIR__ . '/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

// Assuming admin user ID is 1 (based on seeder)
$userId = 1;
$user = User::find($userId);

if (!$user) {
    echo "User ID $userId not found.\n";
    exit;
}

echo "Checking tasks for user: {$user->name} (ID: $userId)\n";

$tasks = Task::where('assigned_to', $userId)->get();

echo "Found " . $tasks->count() . " tasks assigned to user.\n";

foreach ($tasks as $task) {
    echo "Task ID: {$task->id} | Title: {$task->title} | Campaign ID: " . ($task->campaign_id ?? 'NULL') . "\n";
}

echo "\nChecking Campaigns:\n";
$campaigns = Campaign::all();
foreach ($campaigns as $campaign) {
    echo "Campaign ID: {$campaign->id} | Name: {$campaign->name}\n";
}
