<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Task;
use App\Models\TaskCheckpoint;
use App\Models\Achievement;
use App\Services\ActivityLogger;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class TaskController extends Controller
{
    /**
     * List tasks assigned to the current user.
     */
    public function index(Request $request)
    {
        $user = auth()->user();
        $query = Task::with(['campaign', 'checkpoints']);

        // Only filter by assigned_to if NOT admin/manager
        if (!$user->hasRole(['super_admin', 'manager'])) {
            $query->where('assigned_to', $user->id);
        }

        // Filter by status
        if ($request->has('status')) {
            $query->where('status', $request->status);
        }

        // Filter by date (e.g., today)
        if ($request->has('date')) {
            $query->whereDate('due_date', $request->date);
        }

        $tasks = $query->orderBy('due_date', 'asc')->paginate(20);

        return response()->json($tasks);
    }

    /**
     * Show task details.
     */
    public function show($id)
    {
        $user = auth()->user();
        $query = Task::with(['campaign', 'checkpoints', 'assignee']);

        // Only filter by assigned_to if NOT admin/manager
        if (!$user->hasRole(['super_admin', 'manager'])) {
            $query->where('assigned_to', $user->id);
        }

        $task = $query->find($id);

        if (!$task) {
            return response()->json(['message' => 'Task not found or not assigned to you'], 404);
        }

        return response()->json($task);
    }

    /**
     * Complete a checkpoint.
     */
    public function completeCheckpoint(Request $request, $taskId, $checkpointId, ActivityLogger $activityLogger)
    {
        $task = Task::where('assigned_to', auth()->id())->find($taskId);

        if (!$task) {
            return response()->json(['message' => 'Task not found'], 404);
        }

        $checkpoint = TaskCheckpoint::where('task_id', $task->id)->find($checkpointId);

        if (!$checkpoint) {
            return response()->json(['message' => 'Checkpoint not found'], 404);
        }

        $request->validate([
            'data' => 'nullable|array', // For photo paths, text input, etc.
        ]);

        DB::transaction(function () use ($checkpoint, $request, $activityLogger, $task) {
            $checkpoint->update([
                'status' => 'completed',
                'completed_at' => now(),
                'completed_by' => auth()->id(),
                'data' => $request->data,
            ]);

            // Log activity
            $activityLogger->log(
                'checkpoint_completed',
                $task,
                "Completed checkpoint: {$checkpoint->title}",
                ['checkpoint_id' => $checkpoint->id]
            );
        });

        // Refresh task to get updated progress
        $task->refresh();

        return response()->json([
            'message' => 'Checkpoint completed',
            'task' => $task->load('checkpoints'),
        ]);
    }
    /**
     * Force complete a task (Admin only).
     */
    public function forceComplete(Request $request, $id)
    {
        $user = auth()->user();

        if (!$user->hasRole(['super_admin', 'manager'])) {
            return response()->json(['message' => 'Unauthorized'], 403);
        }

        $task = Task::find($id);

        if (!$task) {
            return response()->json(['message' => 'Task not found'], 404);
        }

        $task->update([
            'status' => 'done',
            'progress' => 100,
        ]);

        return response()->json(['message' => 'Task force completed', 'task' => $task]);
    }
    /**
     * Complete a task action for a specific client.
     */
    public function completeAction(Request $request, $taskId)
    {
        $request->validate([
            'client_id' => 'required|exists:clients,id',
            'action_type' => 'required|string',
            'data' => 'nullable|array',
            'notes' => 'nullable|string',
        ]);

        $task = Task::findOrFail($taskId);
        $user = auth()->user();

        // Check if task is assigned to this user (or user is admin)
        if (!$user->hasRole(['super_admin', 'manager']) && $task->assigned_to != $user->id) {
            return response()->json(['message' => 'Unauthorized'], 403);
        }

        // Validate Action Config
        $actionConfig = $task->action_config;
        if ($actionConfig && isset($actionConfig['type'])) {
            if ($actionConfig['type'] !== $request->action_type) {
                return response()->json(['message' => 'Invalid action type for this task'], 400);
            }
            // Check roles if defined
            if (isset($actionConfig['allowed_roles']) && is_array($actionConfig['allowed_roles'])) {
                if (!$user->hasRole($actionConfig['allowed_roles']) && !$user->hasRole('super_admin')) {
                    // Allow override if explicitly assigned
                    if ($task->assigned_to != $user->id) {
                        return response()->json(['message' => 'Action not allowed for your role'], 403);
                    }
                }
            }
        }

        // Check if this client is a target for this task
        $target = $task->targets()->where('client_id', $request->client_id)->first();
        if (!$target) {
            return response()->json(['message' => 'Client not targeted for this task'], 404);
        }

        DB::transaction(function () use ($task, $request, $user, $target, $actionConfig) {
            // 1. Record Completion
            $task->completions()->create([
                'client_id' => $request->client_id,
                'user_id' => $user->id,
                'action_type' => $request->action_type,
                'data' => $request->data,
                'notes' => $request->notes,
                'completed_at' => now(),
            ]);

            // 2. Record Achievement
            $score = $actionConfig['score'] ?? 10;
            $bonusEligible = false;
            // Future: Implement complex bonus logic here based on $request->data or $actionConfig['bonus_rules']

            Achievement::create([
                'user_id' => $user->id,
                'task_id' => $task->id,
                'campaign_id' => $task->campaign_id,
                'objective_id' => $task->objective_id,
                'client_id' => $request->client_id,
                'action_type' => $request->action_type,
                'score' => $score,
                'bonus_eligible' => $bonusEligible,
                'metadata' => $request->data,
            ]);

            // 3. Update Target Status
            $target->update([
                'status' => 'completed',
                'completed_at' => now(),
            ]);

            // 4. Update Task Progress (using model method which handles status)
            $task->updateProgress();

            // 5. Update Campaign Progress
            if ($task->campaign) {
                $task->campaign->updateProgress();
            }
        });

        return response()->json(['message' => 'Action completed successfully', 'task' => $task->fresh()]);
    }

    /**
     * Get active tasks for a specific client.
     */
    public function getClientTasks(Request $request, $clientId)
    {
        $user = auth()->user();

        $tasks = Task::whereHas('targets', function ($query) use ($clientId) {
            $query->where('client_id', $clientId)
                ->where('status', '!=', 'completed');
        })
            ->where('assigned_to', $user->id)
            ->where('status', '!=', 'done')
            ->with('campaign') // Eager load campaign for context
            ->get();

        return response()->json($tasks);
    }
    /**
     * Update the specified task in storage.
     */
    public function update(Request $request, $id)
    {
        $user = auth()->user();

        if (!$user->hasRole(['super_admin', 'manager'])) {
            return response()->json(['message' => 'Unauthorized'], 403);
        }

        $task = Task::find($id);

        if (!$task) {
            return response()->json(['message' => 'Task not found'], 404);
        }

        $validated = $request->validate([
            'title' => 'sometimes|required|string|max:255',
            'description' => 'nullable|string',
            'status' => 'sometimes|required|string',
            'priority' => 'sometimes|required|string',
            'due_date' => 'sometimes|nullable|date',
        ]);

        $task->update($validated);

        return response()->json([
            'message' => 'Task updated successfully',
            'data' => $task,
        ]);
    }

    /**
     * Remove the specified task from storage.
     */
    public function destroy(Request $request, $id)
    {
        $user = auth()->user();

        if (!$user->hasRole(['super_admin', 'manager'])) {
            return response()->json(['message' => 'Unauthorized'], 403);
        }

        $task = Task::find($id);

        if (!$task) {
            return response()->json(['message' => 'Task not found'], 404);
        }

        $task->delete();

        return response()->json(['message' => 'Task deleted successfully']);
    }
}
