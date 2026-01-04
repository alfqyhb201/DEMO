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
        // Use raw SQL to bypass Doctrine/Enum issues

        // Handle action_config rename
        $hasRequiredActions = count(\Illuminate\Support\Facades\DB::select("SHOW COLUMNS FROM marketing_tasks LIKE 'required_actions'")) > 0;
        if ($hasRequiredActions) {
            try {
                \Illuminate\Support\Facades\DB::statement("ALTER TABLE marketing_tasks RENAME COLUMN required_actions TO action_config");
            } catch (\Exception $e) {
                \Illuminate\Support\Facades\DB::statement("ALTER TABLE marketing_tasks CHANGE required_actions action_config JSON NULL");
            }
        }

        // Handle creator_id -> created_by_id
        $hasCreatorId = count(\Illuminate\Support\Facades\DB::select("SHOW COLUMNS FROM marketing_tasks LIKE 'creator_id'")) > 0;
        $hasCreatedById = count(\Illuminate\Support\Facades\DB::select("SHOW COLUMNS FROM marketing_tasks LIKE 'created_by_id'")) > 0;

        if ($hasCreatorId) {
            try {
                \Illuminate\Support\Facades\DB::statement("ALTER TABLE marketing_tasks RENAME COLUMN creator_id TO created_by_id");
            } catch (\Exception $e) {
                \Illuminate\Support\Facades\DB::statement("ALTER TABLE marketing_tasks CHANGE creator_id created_by_id BIGINT UNSIGNED NULL");
            }
        } elseif (!$hasCreatedById) {
            \Illuminate\Support\Facades\DB::statement("ALTER TABLE marketing_tasks ADD COLUMN created_by_id BIGINT UNSIGNED NULL");
        }

        // Add new columns if they don't exist
        $hasType = count(\Illuminate\Support\Facades\DB::select("SHOW COLUMNS FROM marketing_tasks LIKE 'type'")) > 0;
        if (!$hasType) {
            \Illuminate\Support\Facades\DB::statement("ALTER TABLE marketing_tasks ADD COLUMN type VARCHAR(255) DEFAULT 'generic' AFTER description");
        }

        $hasStartDate = count(\Illuminate\Support\Facades\DB::select("SHOW COLUMNS FROM marketing_tasks LIKE 'start_date'")) > 0;
        if (!$hasStartDate) {
            \Illuminate\Support\Facades\DB::statement("ALTER TABLE marketing_tasks ADD COLUMN start_date DATE NULL AFTER due_date");
        }

        $hasCompletedAt = count(\Illuminate\Support\Facades\DB::select("SHOW COLUMNS FROM marketing_tasks LIKE 'completed_at'")) > 0;
        if (!$hasCompletedAt) {
            \Illuminate\Support\Facades\DB::statement("ALTER TABLE marketing_tasks ADD COLUMN completed_at TIMESTAMP NULL AFTER progress");
        }
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('marketing_tasks', function (Blueprint $table) {
            $table->renameColumn('action_config', 'required_actions');
            $table->renameColumn('created_by_id', 'creator_id');

            $table->dropColumn(['type', 'start_date', 'completed_at']);
        });
    }
};
