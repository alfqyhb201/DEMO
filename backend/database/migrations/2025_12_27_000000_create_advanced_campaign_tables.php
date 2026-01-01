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
        Schema::create('marketing_campaign_templates', function (Blueprint $table) {
            $table->id();
            $table->string('name');
            $table->string('type'); // field, phone, digital, sales, ads
            $table->text('description')->nullable();
            $table->json('data')->nullable(); // Stores default settings, smart suggestions data
            $table->timestamps();
        });

        Schema::create('marketing_campaign_objectives', function (Blueprint $table) {
            $table->id();

            $table->unsignedBigInteger('campaign_id')->nullable();
            // $table->foreign('campaign_id')->references('id')->on('marketing_campaigns')->cascadeOnDelete();

            $table->unsignedBigInteger('template_id')->nullable();
            // $table->foreign('template_id')->references('id')->on('marketing_campaign_templates')->cascadeOnDelete();

            $table->string('type')->default('primary'); // primary, secondary
            $table->string('title');
            $table->text('description')->nullable();
            $table->boolean('is_completed')->default(false);
            $table->json('properties')->nullable(); // For specific objective data (e.g. flyer count)

            $table->timestamps();
        });

        Schema::table('marketing_campaigns', function (Blueprint $table) {
            $table->unsignedBigInteger('template_id')->nullable()->after('type');
            // $table->foreign('template_id')->references('id')->on('marketing_campaign_templates')->nullOnDelete();

            // Ensure properties column exists if not already (metadata was used before, let's add properties for clarity or use metadata)
            if (!Schema::hasColumn('marketing_campaigns', 'properties')) {
                $table->json('properties')->nullable()->after('description');
            }
        });

        Schema::table('marketing_tasks', function (Blueprint $table) {
            $table->unsignedBigInteger('objective_id')->nullable()->after('campaign_id');
            // $table->foreign('objective_id')->references('id')->on('marketing_campaign_objectives')->cascadeOnDelete();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('marketing_tasks', function (Blueprint $table) {
            $table->dropColumn('objective_id');
        });

        Schema::table('marketing_campaigns', function (Blueprint $table) {
            $table->dropColumn('template_id');
            if (Schema::hasColumn('marketing_campaigns', 'properties')) {
                $table->dropColumn('properties');
            }
        });

        Schema::dropIfExists('marketing_campaign_objectives');
        Schema::dropIfExists('marketing_campaign_templates');
    }
};
