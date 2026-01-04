<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Campaign;
use App\Models\Task;
use App\Models\User;
use App\Models\Client;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class AdminController extends Controller
{
    /**
     * Get admin dashboard statistics.
     */
    public function getDashboardStats()
    {
        $stats = [
            'active_campaigns' => Campaign::where('status', 'active')->count(),
            'total_tasks' => Task::count(),
            'pending_tasks' => Task::where('status', 'todo')->count(),
            'completed_tasks' => Task::where('status', 'done')->count(),
            'total_clients' => Client::count(),
            'active_users' => User::where('is_active', true)->count(),
        ];

        return response()->json($stats);
    }

    /**
     * Get all campaigns for admin management.
     */
    public function getCampaigns(Request $request)
    {
        $query = Campaign::withCount(['tasks', 'objectives']);

        if ($request->has('status')) {
            $query->where('status', $request->status);
        }

        $campaigns = $query->latest()->paginate(20);

        return response()->json($campaigns);
    }

    /**
     * Get all tasks for admin management.
     */
    public function getTasks(Request $request)
    {
        $query = Task::with(['assignee', 'campaign']);

        if ($request->has('status')) {
            $query->where('status', $request->status);
        }

        if ($request->has('assignee_id')) {
            $query->where('assigned_to', $request->assignee_id);
        }

        $tasks = $query->latest()->paginate(20);

        return response()->json($tasks);
    }

    /**
     * Get all users for admin management.
     */
    public function getUsers(Request $request)
    {
        $query = User::query();

        if ($request->has('role')) {
            $query->role($request->role);
        }

        if ($request->has('status')) {
            $query->where('is_active', $request->status === 'active');
        }

        $users = $query->latest()->paginate(20);

        return response()->json($users);
    }
}
