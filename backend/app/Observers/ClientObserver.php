<?php

namespace App\Observers;

use App\Models\Client;
use App\Services\AchievementService;

class ClientObserver
{
    protected $achievementService;

    public function __construct(AchievementService $achievementService)
    {
        $this->achievementService = $achievementService;
    }

    /**
     * Handle the Client "created" event.
     */
    public function created(Client $client): void
    {
        \Illuminate\Support\Facades\Log::info('ClientObserver: Created event fired for Client ID: ' . $client->id);

        // Ensure the client has a creator (user)
        if (!$client->created_by) {
            \Illuminate\Support\Facades\Log::warning('ClientObserver: No created_by user for Client ID: ' . $client->id);
            return;
        }

        $user = \App\Models\User::find($client->created_by);

        if (!$user) {
            \Illuminate\Support\Facades\Log::warning('ClientObserver: User not found for ID: ' . $client->created_by);
            return;
        }

        // Prepare metadata
        $metadata = [
            'client_id' => $client->id,
            'client_name' => $client->name,
            // Check if photos exist (assuming 'images' or 'photos' column, or related media)
            // For now, let's assume if the client is created, the basic 'client_acquisition' is done.
            // If there are photos, we might need to check a separate 'Media' model or a column.
            // Let's assume 'store_front_image' is a column or part of the request data that was saved.
            // If not available on the model directly, we might need to rely on the Controller passing this info,
            // but Observers only see the Model.

            // Workaround: Check if specific columns are filled
            'has_photos' => !empty($client->shop_image) || !empty($client->image),
        ];

        \Illuminate\Support\Facades\Log::info('ClientObserver: Logging achievement for User ID: ' . $user->id);

        // Log 'client_acquisition' achievement
        // This will ALSO trigger 'store_front_photo' if 'has_photos' is true (handled by Service)
        $this->achievementService->log($user, 'client_acquisition', $metadata, 10);
    }

    /**
     * Handle the Client "updated" event.
     */
    public function updated(Client $client): void
    {
        //
    }

    /**
     * Handle the Client "deleted" event.
     */
    public function deleted(Client $client): void
    {
        //
    }

    /**
     * Handle the Client "restored" event.
     */
    public function restored(Client $client): void
    {
        //
    }

    /**
     * Handle the Client "force deleted" event.
     */
    public function forceDeleted(Client $client): void
    {
        //
    }
}
