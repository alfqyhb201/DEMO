<?php

namespace App\Services;

use App\Models\Activity;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Request;

class ActivityLogger
{
    public function log(string $type, Model $subject, ?string $description = null, array $properties = [], array $oldValues = [], array $newValues = []): Activity
    {
        return Activity::create([
            'user_id' => Auth::id(),
            'type' => $type,
            'subject_type' => get_class($subject),
            'subject_id' => $subject->id,
            'description' => $description,
            'properties' => $properties,
            'old_values' => $oldValues,
            'new_values' => $newValues,
            'ip_address' => Request::ip(),
            'user_agent' => Request::userAgent(),
            'platform' => 'web', // Or detect from user agent
        ]);
    }
}
