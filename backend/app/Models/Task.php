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
        'priority',
        'due_date',
        'status',
        'progress',
        'assigned_to',
        'created_by_type',
        'required_actions',
    ];

    protected $casts = [
        'due_date' => 'datetime',
        'required_actions' => 'array',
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

        if ($totalCheckpoints === 0) {
            $this->update(['progress' => 0]);
            return;
        }

        $completedCheckpoints = $this->checkpoints()->where('status', 'completed')->count();
        $progress = (int) round(($completedCheckpoints / $totalCheckpoints) * 100);

        $this->update(['progress' => $progress]);

        // Also update status if progress is 100
        if ($progress === 100 && $this->status !== 'done') {
            $this->update(['status' => 'done']);
        } elseif ($progress > 0 && $progress < 100 && $this->status === 'todo') {
            $this->update(['status' => 'in_progress']);
        }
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
}
