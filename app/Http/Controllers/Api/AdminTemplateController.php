<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\CampaignTemplate;
use App\Models\CampaignObjective;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class AdminTemplateController extends Controller
{
    /**
     * Display a listing of the templates.
     */
    public function index()
    {
        $templates = CampaignTemplate::withCount('objectives')->latest()->get();
        return response()->json(['data' => $templates]);
    }

    /**
     * Store a newly created template in storage.
     */
    public function store(Request $request)
    {
        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'type' => 'required|string|in:sales,marketing,awareness,other',
            'description' => 'nullable|string',
            'data' => 'nullable|array',
        ]);

        $template = CampaignTemplate::create($validated);

        return response()->json(['message' => 'Template created successfully', 'data' => $template], 201);
    }

    /**
     * Display the specified template.
     */
    public function show($id)
    {
        $template = CampaignTemplate::with('objectives')->findOrFail($id);
        return response()->json(['data' => $template]);
    }

    /**
     * Update the specified template in storage.
     */
    public function update(Request $request, $id)
    {
        $template = CampaignTemplate::findOrFail($id);

        $validated = $request->validate([
            'name' => 'sometimes|required|string|max:255',
            'type' => 'sometimes|required|string|in:sales,marketing,awareness,other',
            'description' => 'nullable|string',
            'data' => 'nullable|array',
        ]);

        $template->update($validated);

        return response()->json(['message' => 'Template updated successfully', 'data' => $template]);
    }

    /**
     * Remove the specified template from storage.
     */
    public function destroy($id)
    {
        $template = CampaignTemplate::findOrFail($id);
        $template->delete();

        return response()->json(['message' => 'Template deleted successfully']);
    }

    // --- Objectives Management ---

    /**
     * Store a newly created objective for a template.
     */
    public function storeObjective(Request $request, $templateId)
    {
        $template = CampaignTemplate::findOrFail($templateId);

        $validated = $request->validate([
            'title' => 'required|string|max:255',
            'type' => 'required|string', // e.g., visit, call, sales_target
            'description' => 'nullable|string',
            'properties' => 'nullable|array', // For storing action config like { "action_type": "visit", "count": 50 }
        ]);

        $objective = $template->objectives()->create($validated);

        return response()->json(['message' => 'Objective added successfully', 'data' => $objective], 201);
    }

    /**
     * Update the specified objective.
     */
    public function updateObjective(Request $request, $templateId, $objectiveId)
    {
        $objective = CampaignObjective::where('template_id', $templateId)->findOrFail($objectiveId);

        $validated = $request->validate([
            'title' => 'sometimes|required|string|max:255',
            'type' => 'sometimes|required|string',
            'description' => 'nullable|string',
            'properties' => 'nullable|array',
        ]);

        $objective->update($validated);

        return response()->json(['message' => 'Objective updated successfully', 'data' => $objective]);
    }

    /**
     * Remove the specified objective.
     */
    public function destroyObjective($templateId, $objectiveId)
    {
        $objective = CampaignObjective::where('template_id', $templateId)->findOrFail($objectiveId);
        $objective->delete();

        return response()->json(['message' => 'Objective deleted successfully']);
    }
}
