<?php

namespace App\Observers;

use App\Models\CampaignUser;
use App\Models\Campaign;
use App\Models\User;

class CampaignUserObserver
{
    protected $logger;

    public function __construct(\App\Services\ActivityLogger $logger)
    {
        $this->logger = $logger;
    }

    /**
     * Handle the CampaignUser "created" event.
     */
    public function created(CampaignUser $pivot): void
    {
        $campaign = Campaign::find($pivot->campaign_id);
        $user = User::find($pivot->user_id);

        if ($campaign && $user) {
            $this->logger->log(
                type: 'campaign_user_assigned',
                subject: $campaign,
                description: "User '{$user->name}' was assigned to campaign '{$campaign->name}'.",
                properties: [
                    'user_id' => $user->id,
                    'user_name' => $user->name,
                    'campaign_id' => $campaign->id,
                    'campaign_name' => $campaign->name
                ]
            );
        }
    }

    /**
     * Handle the CampaignUser "deleted" event.
     */
    public function deleted(CampaignUser $pivot): void
    {
        $campaign = Campaign::find($pivot->campaign_id);
        $user = User::find($pivot->user_id);

        if ($campaign && $user) {
            $this->logger->log(
                type: 'campaign_user_removed',
                subject: $campaign,
                description: "User '{$user->name}' was removed from campaign '{$campaign->name}'.",
                properties: [
                    'user_id' => $user->id,
                    'user_name' => $user->name,
                    'campaign_id' => $campaign->id,
                    'campaign_name' => $campaign->name
                ]
            );
        }
    }
}
