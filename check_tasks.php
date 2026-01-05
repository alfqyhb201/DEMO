<?php
$campaign = \App\Models\Campaign::with('tasks')->latest()->first();
if ($campaign) {
    echo "Campaign: {$campaign->name} (ID: {$campaign->id})\n";
    echo "Tasks Count: " . $campaign->tasks->count() . "\n";
    foreach ($campaign->tasks as $task) {
        echo " - Task: {$task->title} (ID: {$task->id})\n";
    }
} else {
    echo "No campaigns found.\n";
}
