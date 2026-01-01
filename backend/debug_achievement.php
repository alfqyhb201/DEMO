<?php

use App\Models\Task;
use App\Models\User;
use App\Models\Client;
use App\Services\AchievementService;

require __DIR__ . '/vendor/autoload.php';

$app = require_once __DIR__ . '/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

// 1. Get the latest task assigned to the user (assuming admin or specific user)
// You might need to adjust the user ID if you know it, or just pick the first user with tasks.
$user = User::where('email', 'admin@algabli.com')->first(); // Adjust email if needed
if (!$user) {
    echo "User not found.\n";
    exit;
}

echo "User: {$user->name} (ID: {$user->id})\n";

// 2. Find a task that requires 'client_acquisition'
$task = Task::where('assigned_to', $user->id)
    ->where('status', 'in_progress')
    ->get()
    ->filter(function ($t) {
        $actions = $t->required_actions ?? [];
        if (is_array($actions)) {
            foreach ($actions as $a) {
                if (($a['action_type'] ?? '') === 'client_acquisition') return true;
            }
        }
        return false;
    })
    ->first();

if (!$task) {
    echo "No active task found for 'client_acquisition'.\n";

    // Debug: List all tasks for this user to see what's wrong
    $allTasks = Task::where('assigned_to', $user->id)->get();
    echo "Total tasks for user: " . $allTasks->count() . "\n";
    foreach ($allTasks as $t) {
        echo "Task ID: {$t->id}, Status: {$t->status}, Required Actions: " . json_encode($t->required_actions) . "\n";
    }
    exit;
}

echo "Found Task: {$task->title} (ID: {$task->id})\n";
echo "Required Actions: " . json_encode($task->required_actions) . "\n";
echo "Current Progress: {$task->progress}%\n";

// 3. Simulate Achievement Service Log
echo "\n--- Simulating Achievement Log ---\n";
$service = new AchievementService();
$metadata = ['has_photos' => true]; // Simulate photos

// We want to see if it finds the task.
// We can't easily spy on the service without modifying it, but we can check the result.
// Let's call the log method.
$service->log($user, 'client_acquisition', $metadata);

// 4. Check if task progress updated
$task->refresh();
echo "New Progress: {$task->progress}%\n";
echo "New Status: {$task->status}\n";

// 5. Check if achievement was created
$achievement = \App\Models\Achievement::where('task_id', $task->id)->latest()->first();
if ($achievement) {
    echo "Achievement Created: ID {$achievement->id}, Category: {$achievement->category}\n";
} else {
    echo "No Achievement Created for this task.\n";
}
