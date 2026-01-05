<?php

namespace App\Services;

use App\Models\Achievement;
use App\Models\Task;
use App\Models\User;

class AchievementService
{
    /**
     * Award points for completing a task.
     */
    public function awardTaskCompletion(Task $task, User $user): void
    {
        // Determine points based on task type and priority
        $points = $this->calculateTaskPoints($task);

        $type = $task->created_by_type === 'user' ? 'self_initiated' : 'assigned';

        // If it's a personal task not linked to anything, we might give fewer points or track it differently
        // For now, we treat 'user' created tasks as self-initiated/initiative.

        Achievement::create([
            'user_id' => $user->id,
            'type' => $type,
            'category' => 'task_completion',
            'task_id' => $task->id,
            'campaign_id' => $task->campaign_id,
            'points' => $points,
            'metadata' => [
                'task_title' => $task->title,
                'priority' => $task->priority,
                'completion_time' => now(),
            ],
        ]);
    }

    /**
     * Calculate points based on task properties.
     */
    protected function calculateTaskPoints(Task $task): int
    {
        $basePoints = 10;

        // Priority multiplier
        $multiplier = match ($task->priority) {
            'high' => 2.0,
            'medium' => 1.5,
            'low' => 1.0,
            default => 1.0,
        };

        // Bonus for campaign tasks
        if ($task->campaign_id) {
            $basePoints += 5;
        }

        // Adjustment for self-initiated tasks (maybe slightly less for standard tasks, but high for specific initiatives?)
        // The user said: "Self-initiated... Calculated as positive independent activity. Different weight."
        // Let's assume for now they get full calculated points to encourage initiative.

        return (int) round($basePoints * $multiplier);
    }

    /**
     * Award points for specific system actions (e.g. Client Acquisition).
     */
    public function awardActionPoints(User $user, string $actionType, int $count = 1): void
    {
        $pointsPerAction = match ($actionType) {
            'client_acquisition' => 50,
            'store_front_photo' => 10,
            'visit' => 20,
            'update_data' => 5,
            'invoice_creation' => 15,
            default => 1,
        };

        $totalPoints = $pointsPerAction * $count;

        Achievement::create([
            'user_id' => $user->id,
            'type' => 'self_initiated', // Actions are usually initiatives unless part of a specific task mandate
            'category' => $actionType,
            'points' => $totalPoints,
            'metadata' => [
                'count' => $count,
                'action_date' => now(),
            ],
        ]);
    }

    /**
     * Generic log method for achievements.
     */
    public function log(User $user, string $type, array $metadata = [], int $points = 0): void
    {
        Achievement::create([
            'user_id' => $user->id,
            'type' => 'self_initiated',
            'category' => $type,
            'points' => $points,
            'metadata' => $metadata,
        ]);
    }
}
