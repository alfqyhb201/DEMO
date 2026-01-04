<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Achievement extends Model
{
    use HasFactory;

    protected $fillable = [
        'user_id',
        'task_id',
        'campaign_id',
        'objective_id',
        'client_id',
        'action_type',
        'score',
        'points',
        'bonus_eligible',
        'metadata',
        'type',
        'category',
    ];

    protected $casts = [
        'metadata' => 'array',
        'bonus_eligible' => 'boolean',
    ];

    public function user()
    {
        return $this->belongsTo(User::class);
    }

    public function task()
    {
        return $this->belongsTo(Task::class, 'task_id');
    }

    public function campaign()
    {
        return $this->belongsTo(Campaign::class, 'campaign_id');
    }

    public function objective()
    {
        return $this->belongsTo(CampaignObjective::class, 'objective_id');
    }

    public function client()
    {
        return $this->belongsTo(Client::class, 'client_id');
    }
}
