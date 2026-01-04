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

    /**
     * Remove the specified user from storage.
     */
    public function destroy(Request $request, $id)
    {
        $currentUser = $request->user();

        // Only Super Admin or Manager can delete users
        if (!$currentUser->hasRole(['super_admin', 'manager'])) {
            return response()->json(['message' => 'Unauthorized'], 403);
        }

        $user = User::find($id);

        if (!$user) {
            return response()->json(['message' => 'User not found'], 404);
        }

        // Prevent deleting self
        if ($user->id === $currentUser->id) {
            return response()->json(['message' => 'Cannot delete yourself'], 400);
        }

        // Prevent Manager from deleting Super Admin
        if ($currentUser->hasRole('manager') && $user->hasRole('super_admin')) {
            return response()->json(['message' => 'Unauthorized'], 403);
        }

        $user->delete();

        return response()->json(['message' => 'User deleted successfully']);
    }
}
