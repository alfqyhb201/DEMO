<?php

namespace Tests\Feature;

use App\Models\Client;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class ClientDuplicationTest extends TestCase
{
    // use RefreshDatabase; // Commented out to avoid wiping the database if not intended, but usually good for tests. 
    // Since I am running on user's local env, I should be careful. 
    // Better to just create a client and try to create another one, then delete both.

    public function test_cannot_create_duplicate_client_via_api()
    {
        $user = User::first(); // Assuming there is at least one user
        if (!$user) {
            $this->markTestSkipped('No users found to authenticate.');
        }

        $phone = '779999999';

        // Ensure clean state
        Client::whereJsonContains('phone', $phone)->delete();

        // Create first client
        $response = $this->actingAs($user)->postJson('/api/clients', [
            'name' => 'Test Client 1',
            'phone' => [$phone],
            'type' => 'individual',
        ]);

        $response->assertStatus(201);

        // Try to create second client with same phone
        $response2 = $this->actingAs($user)->postJson('/api/clients', [
            'name' => 'Test Client 2',
            'phone' => [$phone],
            'type' => 'individual',
        ]);

        $response2->assertStatus(422);
        $response2->assertJsonValidationErrors(['phone']);

        // Cleanup
        Client::whereJsonContains('phone', $phone)->delete();
    }
}
