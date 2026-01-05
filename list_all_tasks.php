<?php

use App\Models\Task;

require __DIR__ . '/vendor/autoload.php';

$app = require_once __DIR__ . '/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

$tasks = Task::all();
echo "Total Tasks: " . $tasks->count() . "\n";

foreach ($tasks as $t) {
    echo "ID: {$t->id} | Title: {$t->title} | Assigned To: {$t->assigned_to} | Status: {$t->status}\n";
    echo "Required Actions: " . json_encode($t->required_actions) . "\n";
    echo "---------------------------------------------------\n";
}
