<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Campaign;
use App\Models\Task;
use App\Models\User;
use Illuminate\Http\Request;

class AdminDashboardController extends Controller
{
    public function getStats()
    {
        $user = auth()->user();

        // if (!$user->hasRole(['super_admin', 'manager'])) {
        //     return response()->json(['message' => 'Unauthorized'], 403);
        // }

        $stats = [
            'active_campaigns' => Campaign::where('status', 'active')->count(),
            'total_campaigns' => Campaign::count(),
            'pending_tasks' => Task::where('status', 'todo')->count(),
            'in_progress_tasks' => Task::where('status', 'in_progress')->count(),
            'completed_tasks' => Task::where('status', 'done')->count(),
            'total_users' => User::count(),

            'urgent_tasks' => Task::with(['assignee', 'campaign'])
                ->where('status', '!=', 'done')
                ->whereDate('due_date', '<=', now()->addDays(3))
                ->orderBy('due_date')
                ->limit(5)
                ->get(),

            'recent_activities' => \App\Models\Activity::with('user')
                ->latest()
                ->limit(10)
                ->get(),

            'top_performers' => User::withSum('achievements', 'points')
                ->orderByDesc('achievements_sum_points')
                ->limit(5)
                ->get(),
        ];

        return response()->json($stats);
    }
}
