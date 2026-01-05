<?php

namespace App\Observers;

use App\Models\Task;

class TaskObserver
{
    protected $logger;

    public function __construct(\App\Services\ActivityLogger $logger)
    {
        $this->logger = $logger;
    }

    /**
     * Handle the Task "created" event.
     */
    public function created(Task $task): void
    {
        $this->logger->log(
            type: 'task_created',
            subject: $task,
            description: "Task '{$task->title}' was created.",
            properties: ['title' => $task->title, 'campaign_id' => $task->campaign_id],
            newValues: $task->toArray()
        );
    }

    /**
     * Handle the Task "updated" event.
     */
    public function updated(Task $task): void
    {
        // Get changed attributes
        $changes = $task->getChanges();
        $original = $task->getOriginal();

        // Filter out timestamps
        unset($changes['updated_at']);

        if (empty($changes)) {
            return;
        }

        $oldValues = [];
        foreach ($changes as $key => $value) {
            $oldValues[$key] = $original[$key] ?? null;
        }

        $this->logger->log(
            type: 'task_updated',
            subject: $task,
            description: "Task '{$task->title}' was updated.",
            properties: ['changes_count' => count($changes)],
            oldValues: $oldValues,
            newValues: $changes
        );
    }

    /**
     * Handle the Task "saved" event.
     */
    public function saved(Task $task): void
    {
        if ($task->campaign) {
            $task->campaign->updateProgress();
        }
    }

    /**
     * Handle the Task "deleted" event.
     */
    public function deleted(Task $task): void
    {
        $this->logger->log(
            type: 'task_deleted',
            subject: $task,
            description: "Task '{$task->title}' was deleted.",
            oldValues: $task->toArray()
        );

        if ($task->campaign) {
            $task->campaign->updateProgress();
        }
    }

    /**
     * Handle the Task "restored" event.
     */
    public function restored(Task $task): void
    {
        $this->logger->log(
            type: 'task_restored',
            subject: $task,
            description: "Task '{$task->title}' was restored."
        );
    }

    /**
     * Handle the Task "force deleted" event.
     */
    public function forceDeleted(Task $task): void
    {
        $this->logger->log(
            type: 'task_force_deleted',
            subject: $task,
            description: "Task '{$task->title}' was permanently deleted.",
            oldValues: $task->toArray()
        );
    }
}
