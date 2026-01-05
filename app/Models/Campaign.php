<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Campaign extends Model
{
    use HasFactory;

    protected $table = 'marketing_campaigns';

    protected $fillable = [
        'name',
        'type',
        'description',
        'status',
        'start_date',
        'end_date',
        'creator_id',
        'template_id',
        'is_template',
        'template_data',
        'metadata',
        'properties',
        'progress',
    ];

    protected $casts = [
        'start_date' => 'date',
        'end_date' => 'date',
        'is_template' => 'boolean',
        'template_data' => 'array',
        'metadata' => 'array',
        'properties' => 'array',
    ];

    public function creator(): BelongsTo
    {
        return $this->belongsTo(User::class, 'creator_id');
    }

    public function template(): BelongsTo
    {
        return $this->belongsTo(CampaignTemplate::class, 'template_id');
    }

    public function objectives(): HasMany
    {
        return $this->hasMany(CampaignObjective::class, 'campaign_id');
    }

    public function tasks(): HasMany
    {
        return $this->hasMany(Task::class, 'campaign_id');
    }

    public function users()
    {
        return $this->belongsToMany(User::class, 'campaign_user', 'campaign_id', 'user_id')
            ->using(CampaignUser::class)
            ->withTimestamps();
    }

    public function activities(): \Illuminate\Database\Eloquent\Relations\MorphMany
    {
        return $this->morphMany(Activity::class, 'subject');
    }

    public function updateProgress(): void
    {
        // Don't update progress for archived campaigns
        if ($this->status === 'archived') {
            return;
        }

        $totalTasks = $this->tasks()->count();

        if ($totalTasks === 0) {
            $this->update(['progress' => 0]);
            return;
        }

        // Calculate average progress of all tasks
        $totalProgress = $this->tasks()->sum('progress');
        $averageProgress = (int) round($totalProgress / $totalTasks);

        $this->update(['progress' => $averageProgress]);

        // Update status based on progress
        if ($averageProgress === 100 && $this->status !== 'completed') {
            $this->update(['status' => 'completed']);
        } elseif ($averageProgress > 0 && $averageProgress < 100 && $this->status === 'draft') {
            $this->update(['status' => 'active']);
        }
    }

    public function scopeActive($query)
    {
        return $query->where('status', 'active');
    }

    public function scopeArchived($query)
    {
        return $query->where('status', 'archived');
    }
}
