<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;

class DeduplicateClients extends Command
{
    /**
     * The name and signature of the console command.
     *
     * @var string
     */
    protected $signature = 'clients:deduplicate';

    /**
     * The console command description.
     *
     * @var string
     */
    protected $description = 'Remove duplicate clients based on phone number, keeping the oldest record.';

    /**
     * Execute the console command.
     */
    public function handle()
    {
        $this->info('Starting client deduplication...');

        // 1. Get all clients
        $clients = \App\Models\Client::all();
        $this->info("Found {$clients->count()} total clients.");

        // 2. Group by normalized phone
        $grouped = $clients->groupBy(function ($client) {
            $phones = $client->phone; // Accessor returns array
            return $phones[0] ?? 'unknown';
        });

        $deletedCount = 0;

        foreach ($grouped as $phone => $group) {
            if ($phone === 'unknown') continue;

            if ($group->count() > 1) {
                $this->info("Found {$group->count()} duplicates for phone: $phone");

                // Sort by ID (Keep oldest)
                $sorted = $group->sortBy('id');
                $keep = $sorted->first();
                $duplicates = $sorted->skip(1);

                $this->info("Keeping Client ID: {$keep->id} ({$keep->name})");

                foreach ($duplicates as $duplicate) {
                    $this->warn("Processing Duplicate ID: {$duplicate->id}");

                    // Reassign Tasks (Skipped: Task model does not have client_id)
                    // \App\Models\Task::where('client_id', $duplicate->id)->update(['client_id' => $keep->id]);

                    // Reassign Field Reports
                    try {
                        \App\Models\FieldReport::where('client_id', $duplicate->id)->update(['client_id' => $keep->id]);
                    } catch (\Exception $e) {
                        $this->warn("Could not reassign Field Reports: " . $e->getMessage());
                    }

                    // Reassign Client Employees
                    try {
                        \App\Models\ClientEmployee::where('client_id', $duplicate->id)->update(['client_id' => $keep->id]);
                    } catch (\Exception $e) {
                        $this->warn("Could not reassign Client Employees: " . $e->getMessage());
                    }

                    // Delete Duplicate
                    $duplicate->delete();
                    $deletedCount++;
                }
            }
        }

        $this->info("Deduplication complete. Deleted $deletedCount duplicate records.");
    }
}
