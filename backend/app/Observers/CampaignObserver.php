<?php

namespace App\Observers;

use App\Models\Campaign;

class CampaignObserver
{
    protected $logger;

    public function __construct(\App\Services\ActivityLogger $logger)
    {
        $this->logger = $logger;
    }

    /**
     * Handle the Campaign "created" event.
     */
    public function created(Campaign $campaign): void
    {
        $this->logger->log(
            type: 'campaign_created',
            subject: $campaign,
            description: "Campaign '{$campaign->name}' was created.",
            properties: ['name' => $campaign->name, 'type' => $campaign->type],
            newValues: $campaign->toArray()
        );
    }

    /**
     * Handle the Campaign "updated" event.
     */
    public function updated(Campaign $campaign): void
    {
        // Get changed attributes
        $changes = $campaign->getChanges();
        $original = $campaign->getOriginal();

        \Illuminate\Support\Facades\Log::info('CampaignObserver updated triggered', [
            'id' => $campaign->id,
            'changes' => $changes,
            'original' => $original,
            'dirty' => $campaign->getDirty(),
        ]);

        // Filter out timestamps
        unset($changes['updated_at']);

        if (empty($changes)) {
            return;
        }

        $oldValues = [];
        foreach ($changes as $key => $value) {
            $oldValues[$key] = $original[$key] ?? null;
        }

        $this->logger->log(
            type: 'campaign_updated',
            subject: $campaign,
            description: "Campaign '{$campaign->name}' was updated.",
            properties: ['changes_count' => count($changes)],
            oldValues: $oldValues,
            newValues: $changes
        );
    }

    /**
     * Handle the Campaign "deleted" event.
     */
    public function deleted(Campaign $campaign): void
    {
        $this->logger->log(
            type: 'campaign_deleted',
            subject: $campaign,
            description: "Campaign '{$campaign->name}' was deleted.",
            oldValues: $campaign->toArray()
        );
    }

    /**
     * Handle the Campaign "restored" event.
     */
    public function restored(Campaign $campaign): void
    {
        $this->logger->log(
            type: 'campaign_restored',
            subject: $campaign,
            description: "Campaign '{$campaign->name}' was restored."
        );
    }

    /**
     * Handle the Campaign "force deleted" event.
     */
    public function forceDeleted(Campaign $campaign): void
    {
        $this->logger->log(
            type: 'campaign_force_deleted',
            subject: $campaign,
            description: "Campaign '{$campaign->name}' was permanently deleted.",
            oldValues: $campaign->toArray()
        );
    }
}
