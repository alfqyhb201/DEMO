<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Campaign;
use Illuminate\Http\Request;

class CampaignController extends Controller
{
    /**
     * Display a listing of active campaigns.
     */
    public function index(Request $request)
    {
        $user = $request->user();

        $query = Campaign::with('creator')
            ->where('status', '!=', 'draft')
            ->where(function ($q) use ($user) {
                // User is the creator
                $q->where('creator_id', $user->id)
                    // OR User is assigned to the campaign
                    ->orWhereHas('users', function ($subQ) use ($user) {
                        $subQ->where('users.id', $user->id);
                    });
            });

        // Filter by type
        if ($request->has('type')) {
            $query->where('type', $request->type);
        }

        // Search by name
        if ($request->has('search')) {
            $query->where('name', 'like', '%' . $request->search . '%');
        }

        $campaigns = $query->orderBy('created_at', 'desc')->paginate(20);

        return response()->json($campaigns);
    }

    /**
     * Store a newly created campaign in storage.
     */
    public function store(Request $request)
    {
        if (!$request->user()->can('create_campaign')) {
            return response()->json(['message' => 'Unauthorized'], 403);
        }

        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'type' => 'required|string',
            'start_date' => 'required|date',
            'end_date' => 'required|date|after_or_equal:start_date',
            'description' => 'nullable|string',
            'status' => 'required|string',
            'objectives' => 'nullable|array',
            'tasks' => 'nullable|array',
            'assignments' => 'nullable|array',
        ]);

        \Illuminate\Support\Facades\DB::beginTransaction();

        try {
            $campaign = Campaign::create([
                'name' => $validated['name'],
                'type' => $validated['type'],
                'start_date' => $validated['start_date'],
                'end_date' => $validated['end_date'],
                'description' => $validated['description'] ?? null,
                'status' => $validated['status'],
                'creator_id' => $request->user()->id,
            ]);

            // Save Objectives
            if (!empty($validated['objectives'])) {
                foreach ($validated['objectives'] as $objectiveTitle) {
                    \App\Models\CampaignObjective::create([
                        'campaign_id' => $campaign->id,
                        'title' => $objectiveTitle,
                        'type' => 'primary', // Default to primary for now
                        'is_completed' => false,
                    ]);
                }
            }

            // Save Tasks
            $frontendIdToTaskMap = [];
            if (!empty($validated['tasks'])) {
                foreach ($validated['tasks'] as $taskData) {
                    $task = \App\Models\Task::create([
                        'campaign_id' => $campaign->id,
                        'title' => $taskData['title'],
                        'description' => $taskData['description'] ?? null,
                        'status' => 'todo',
                        'priority' => 'medium',
                        'due_date' => $validated['end_date'], // Default to campaign end date
                    ]);

                    // Map frontend ID to backend Task for assignments
                    if (isset($taskData['id'])) {
                        $frontendIdToTaskMap[$taskData['id']] = $task;
                    }

                    // Save Checkpoints
                    if (!empty($taskData['checkpoints'])) {
                        foreach ($taskData['checkpoints'] as $checkpoint) {
                            \App\Models\TaskCheckpoint::create([
                                'task_id' => $task->id,
                                'title' => $checkpoint['title'],
                                'is_required' => true, // Default to required
                                'status' => ($checkpoint['isChecked'] ?? false) ? 'completed' : 'pending',
                            ]);
                        }
                    }
                }
            }

            // Assign Employees (Users)
            if (!empty($validated['assignments'])) {
                // 1. Link users to campaign (Fixes SQL Error by using keys)
                $userIds = array_keys($validated['assignments']);
                $campaign->users()->sync($userIds);

                // 2. Assign tasks to users
                foreach ($validated['assignments'] as $userId => $taskIds) {
                    foreach ($taskIds as $frontendTaskId) {
                        if (isset($frontendIdToTaskMap[$frontendTaskId])) {
                            $task = $frontendIdToTaskMap[$frontendTaskId];
                            $task->assigned_to = $userId;
                            $task->save();
                        }
                    }
                }
            }

            \Illuminate\Support\Facades\DB::commit();

            return response()->json([
                'message' => 'Campaign created successfully',
                'data' => $campaign->load('tasks', 'objectives'),
            ], 201);
        } catch (\Exception $e) {
            \Illuminate\Support\Facades\DB::rollBack();
            return response()->json([
                'message' => 'Failed to create campaign',
                'error' => $e->getMessage(),
            ], 500);
        }
    }

    /**
     * Display the specified campaign.
     */
    public function show($id)
    {
        $campaign = Campaign::with(['creator', 'objectives', 'tasks' => function ($query) {
            $query->orderBy('due_date', 'asc');
        }])->find($id);

        if (!$campaign) {
            return response()->json([
                'message' => 'Campaign not found'
            ], 404);
        }

        return response()->json($campaign);
    }

    /**
     * Update the specified campaign in storage.
     */
    public function update(Request $request, $id)
    {
        $campaign = Campaign::find($id);

        if (!$campaign) {
            return response()->json(['message' => 'Campaign not found'], 404);
        }

        // Check authorization (creator or super_admin)
        if ($request->user()->id !== $campaign->creator_id && !$request->user()->hasRole('super_admin')) {
            return response()->json(['message' => 'Unauthorized'], 403);
        }

        $validated = $request->validate([
            'name' => 'sometimes|required|string|max:255',
            'type' => 'sometimes|required|string',
            'start_date' => 'sometimes|required|date',
            'end_date' => 'sometimes|required|date|after_or_equal:start_date',
            'description' => 'nullable|string',
            'status' => 'sometimes|required|string',
        ]);

        $campaign->update($validated);

        return response()->json([
            'message' => 'Campaign updated successfully',
            'data' => $campaign
        ]);
    }

    /**
     * Remove the specified campaign from storage.
     */
    public function destroy(Request $request, $id)
    {
        $campaign = Campaign::find($id);

        if (!$campaign) {
            return response()->json(['message' => 'Campaign not found'], 404);
        }

        // Check authorization
        if ($request->user()->id !== $campaign->creator_id && !$request->user()->hasRole('super_admin')) {
            return response()->json(['message' => 'Unauthorized'], 403);
        }

        $campaign->delete();

        return response()->json(['message' => 'Campaign deleted successfully']);
    }

    /**
     * Get campaign statistics.
     */
    public function statistics($id)
    {
        $campaign = Campaign::find($id);

        if (!$campaign) {
            return response()->json([
                'message' => 'Campaign not found'
            ], 404);
        }

        $tasks = $campaign->tasks;

        $stats = [
            'total_tasks' => $tasks->count(),
            'completed_tasks' => $tasks->where('status', 'done')->count(),
            'in_progress_tasks' => $tasks->where('status', 'in_progress')->count(),
            'todo_tasks' => $tasks->where('status', 'todo')->count(),
            'high_priority_tasks' => $tasks->where('priority', 'high')->count(),
            'progress_percentage' => $campaign->progress,
        ];

        return response()->json($stats);
    }
}
