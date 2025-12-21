<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\InventoryAssignment;
use App\Models\Item;
use App\Models\StockMovement;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class InventoryAssignmentController extends Controller
{
    public function index(Request $request)
    {
        $query = InventoryAssignment::with(['item', 'marketer']);

        if ($request->has('marketer_id')) {
            $query->where('marketer_id', $request->input('marketer_id'));
        }

        return response()->json([
            'success' => true,
            'data' => $query->get(),
        ]);
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'marketer_id' => 'required|exists:users,id',
            'item_id' => 'required|exists:items,id',
            'quantity' => 'required|integer|min:1',
            'notes' => 'nullable|string',
        ]);

        $item = Item::find($validated['item_id']);

        if ($item->total_stock < $validated['quantity']) {
            return response()->json([
                'success' => false,
                'message' => 'Insufficient stock.',
            ], 400);
        }

        DB::beginTransaction();
        try {
            // Create Assignment
            $assignment = InventoryAssignment::create([
                'marketer_id' => $validated['marketer_id'],
                'item_id' => $validated['item_id'],
                'quantity' => $validated['quantity'],
                'status' => 'active',
            ]);

            // Deduct from Global Stock (Movement OUT)
            StockMovement::create([
                'item_id' => $validated['item_id'],
                'type' => 'out',
                'quantity' => $validated['quantity'],
                'reference_type' => InventoryAssignment::class,
                'reference_id' => $assignment->id,
                'notes' => 'Assignment to marketer via App',
                'created_by' => $request->user()->id,
            ]);

            // Update Item Stock
            $item->decrement('total_stock', $validated['quantity']);

            DB::commit();

            return response()->json([
                'success' => true,
                'data' => $assignment,
            ], 201);
        } catch (\Exception $e) {
            DB::rollBack();
            return response()->json([
                'success' => false,
                'message' => 'Error creating assignment: ' . $e->getMessage(),
            ], 500);
        }
    }
}
