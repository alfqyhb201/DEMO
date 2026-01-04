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
        $sql = "ALTER TABLE achievements 
                ADD COLUMN objective_id BIGINT UNSIGNED NULL AFTER task_id,
                ADD COLUMN client_id BIGINT UNSIGNED NULL AFTER objective_id,
                ADD COLUMN action_type VARCHAR(255) NULL AFTER client_id,
                ADD COLUMN score INT DEFAULT 0 AFTER points,
                ADD COLUMN bonus_eligible TINYINT(1) DEFAULT 0 AFTER score,
                ADD CONSTRAINT achievements_objective_id_foreign FOREIGN KEY (objective_id) REFERENCES marketing_campaign_objectives(id) ON DELETE SET NULL,
                ADD CONSTRAINT achievements_client_id_foreign FOREIGN KEY (client_id) REFERENCES clients(id) ON DELETE SET NULL";

        \Illuminate\Support\Facades\DB::statement($sql);
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('achievements', function (Blueprint $table) {
            $table->dropForeign(['objective_id']);
            $table->dropForeign(['client_id']);
            $table->dropColumn(['objective_id', 'client_id', 'action_type', 'score', 'bonus_eligible']);
        });
    }
};
