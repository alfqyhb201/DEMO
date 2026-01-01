<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\User;
use Illuminate\Http\Request;

class UserController extends Controller
{
    public function index(Request $request)
    {
        $query = User::query();

        if ($request->has('role')) {
            $role = $request->input('role');
            $query->whereHas('roles', function ($q) use ($role) {
                $q->where('name', $role);
            });
        } else {
            // Default filter: Exclude super_admin and manager
            $query->whereDoesntHave('roles', function ($q) {
                $q->whereIn('name', ['super_admin', 'manager']);
            });
        }

        // Search by name or email
        if ($request->has('search')) {
            $search = $request->input('search');
            $query->where(function ($q) use ($search) {
                $q->where('name', 'like', "%{$search}%")
                    ->orWhere('email', 'like', "%{$search}%");
            });
        }

        $users = $query->with('roles')->get();

        $users->transform(function ($user) {
            return [
                'id' => $user->id,
                'name' => $user->name,
                'email' => $user->email,
                'role' => $user->roles->first()?->name ?? 'موظف', // Get first role or default
                'location' => $user->location,
                'address' => $user->address,
                'profile_image' => $user->profile_image,
                'bio' => $user->bio,
                'skills' => $user->skills,
            ];
        });

        return response()->json([
            'success' => true,
            'data' => $users,
        ]);
    }
}
