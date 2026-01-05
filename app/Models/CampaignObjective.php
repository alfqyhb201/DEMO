<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class CampaignObjective extends Model
{
    use HasFactory;

    protected $table = 'marketing_campaign_objectives';

    protected $fillable = [
        'campaign_id',
        'template_id',
        'type',
        'title',
        'description',
        'is_completed',
        'properties',
    ];

    protected $casts = [
        'is_completed' => 'boolean',
        'properties' => 'array',
    ];

    public function campaign(): BelongsTo
    {
        return $this->belongsTo(Campaign::class, 'campaign_id');
    }

    public function template(): BelongsTo
    {
        return $this->belongsTo(CampaignTemplate::class, 'template_id');
    }

    public function tasks(): HasMany
    {
        return $this->hasMany(Task::class, 'objective_id');
    }
}
