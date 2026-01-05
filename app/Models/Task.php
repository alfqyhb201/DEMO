<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Task extends Model
{
    use HasFactory;

    protected $table = 'marketing_tasks';

    protected $fillable = [
        'campaign_id',
        'objective_id',
        'title',
        'description',
        'type',
        'priority',
        'start_date',
        'due_date',
        'status',
        'progress',
        'assigned_to',
        'created_by_type', // Kept from previous migration
        'created_by_id',   // Renamed from creator_id logic if it existed, or just new field
        'action_config',
        'completed_at',
    ];

    protected $casts = [
        'start_date' => 'date',
        'due_date' => 'datetime',
        'completed_at' => 'datetime',
        'action_config' => 'array',
    ];

    public function achievements()
    {
        return $this->hasMany(Achievement::class, 'task_id');
    }

    public function campaign(): BelongsTo
    {
        return $this->belongsTo(Campaign::class, 'campaign_id');
    }

    public function objective(): BelongsTo
    {
        return $this->belongsTo(CampaignObjective::class, 'objective_id');
    }

    public function assignee(): BelongsTo
    {
        return $this->belongsTo(User::class, 'assigned_to');
    }

    public function checkpoints(): HasMany
    {
        return $this->hasMany(TaskCheckpoint::class, 'task_id');
    }

    public function updateProgress(): void
    {
        $totalCheckpoints = $this->checkpoints()->count();
        $totalTargets = $this->targets()->count();

        if ($totalTargets > 0) {
            $completedTargets = $this->targets()->where('status', 'completed')->count();
            $progress = (int) round(($completedTargets / $totalTargets) * 100);
        } elseif ($totalCheckpoints > 0) {
            $completedCheckpoints = $this->checkpoints()->where('status', 'completed')->count();
            $progress = (int) round(($completedCheckpoints / $totalCheckpoints) * 100);
        } else {
            // Manual progress or 0, do not overwrite if set manually
            return;
        }

        // Update status
        $status = $this->status;
        if ($progress === 100) {
            if ($status !== 'done' && $status !== 'completed_with_bonus') {
                $status = 'done';
            }
        } elseif ($progress > 0 && $progress < 100 && $status === 'todo') {
            $status = 'in_progress';
        }

        $this->update([
            'progress' => $progress,
            'status' => $status
        ]);
    }

    // Scopes for Task Types

    public function scopeLinkedToCampaign($query)
    {
        return $query->whereNotNull('campaign_id');
    }

    public function scopeIndividual($query)
    {
        return $query->whereNull('campaign_id')
            ->where('created_by_type', '!=', 'user'); // Assuming 'user' means personal/self-created
    }

    public function scopePersonal($query)
    {
        return $query->where('created_by_type', 'user');
    }
    public function targets(): HasMany
    {
        return $this->hasMany(TaskTarget::class, 'task_id');
    }

    public function completions(): HasMany
    {
        return $this->hasMany(TaskCompletion::class, 'task_id');
    }

    public function getActionTypeAttribute(): ?string
    {
        return $this->action_config['type'] ?? null;
    }
}
