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
        Schema::create('marketing_task_targets', function (Blueprint $table) {
            $table->id();
            $table->foreignId('task_id')->constrained('marketing_tasks')->cascadeOnDelete();
            $table->foreignId('client_id')->constrained('clients')->cascadeOnDelete();
            $table->string('status')->default('pending'); // pending, completed
            $table->timestamp('completed_at')->nullable();
            $table->timestamps();

            $table->unique(['task_id', 'client_id']);
        });

        Schema::create('marketing_task_completions', function (Blueprint $table) {
            $table->id();
            $table->foreignId('task_id')->constrained('marketing_tasks')->cascadeOnDelete();
            $table->foreignId('client_id')->nullable()->constrained('clients')->nullOnDelete();
            $table->foreignId('user_id')->constrained('users')->cascadeOnDelete(); // The employee who completed it

            $table->string('action_type'); // measurement, gift, visit, etc.
            $table->json('data')->nullable(); // Any extra data (measurements, gift details)
            $table->text('notes')->nullable();

            $table->timestamp('completed_at');
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('marketing_task_completions');
        Schema::dropIfExists('marketing_task_targets');
    }
};
