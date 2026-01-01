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
        // 1. Marketing Campaigns
        Schema::table('marketing_campaigns', function (Blueprint $table) {
            // Check if foreign key exists before adding (unlikely given the analysis, but safe)
            if (!Schema::hasColumn('marketing_campaigns', 'creator_id')) {
                // Should exist, but just in case
            }

            // We use a try-catch block or check constraints if possible, but Laravel doesn't easily check constraint existence.
            // We assume they don't exist because they were commented out.

            $table->foreign('creator_id')->references('id')->on('users')->cascadeOnDelete();
            $table->foreign('template_id')->references('id')->on('marketing_campaign_templates')->nullOnDelete();
        });

        // 2. Marketing Campaign Objectives
        Schema::table('marketing_campaign_objectives', function (Blueprint $table) {
            $table->foreign('campaign_id')->references('id')->on('marketing_campaigns')->cascadeOnDelete();
            $table->foreign('template_id')->references('id')->on('marketing_campaign_templates')->cascadeOnDelete();
        });

        // 3. Marketing Tasks
        Schema::table('marketing_tasks', function (Blueprint $table) {
            $table->foreign('campaign_id')->references('id')->on('marketing_campaigns')->cascadeOnDelete();
            $table->foreign('assigned_to')->references('id')->on('users')->nullOnDelete();
            $table->foreign('objective_id')->references('id')->on('marketing_campaign_objectives')->cascadeOnDelete();
        });

        // 4. Marketing Task Checkpoints
        Schema::table('marketing_task_checkpoints', function (Blueprint $table) {
            $table->foreign('task_id')->references('id')->on('marketing_tasks')->cascadeOnDelete();
            $table->foreign('completed_by')->references('id')->on('users')->nullOnDelete();
        });

        // 5. Marketing Activities
        Schema::table('marketing_activities', function (Blueprint $table) {
            $table->foreign('user_id')->references('id')->on('users')->cascadeOnDelete();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('marketing_activities', function (Blueprint $table) {
            $table->dropForeign(['user_id']);
        });

        Schema::table('marketing_task_checkpoints', function (Blueprint $table) {
            $table->dropForeign(['task_id']);
            $table->dropForeign(['completed_by']);
        });

        Schema::table('marketing_tasks', function (Blueprint $table) {
            $table->dropForeign(['campaign_id']);
            $table->dropForeign(['assigned_to']);
            $table->dropForeign(['objective_id']);
        });

        Schema::table('marketing_campaign_objectives', function (Blueprint $table) {
            $table->dropForeign(['campaign_id']);
            $table->dropForeign(['template_id']);
        });

        Schema::table('marketing_campaigns', function (Blueprint $table) {
            $table->dropForeign(['creator_id']);
            $table->dropForeign(['template_id']);
        });
    }
};
