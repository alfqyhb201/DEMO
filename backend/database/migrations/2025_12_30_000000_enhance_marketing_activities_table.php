<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::table('marketing_activities', function (Blueprint $table) {
            $table->string('ip_address', 45)->nullable()->after('properties');
            $table->text('user_agent')->nullable()->after('ip_address');
            $table->string('platform', 20)->default('unknown')->after('user_agent'); // admin, mobile, api
            $table->json('old_values')->nullable()->after('platform');
            $table->json('new_values')->nullable()->after('old_values');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('marketing_activities', function (Blueprint $table) {
            $table->dropColumn(['ip_address', 'user_agent', 'platform', 'old_values', 'new_values']);
        });
    }
};
