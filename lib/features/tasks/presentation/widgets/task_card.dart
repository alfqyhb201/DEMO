import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/database/app_database.dart' show Task;

class TaskCard extends StatelessWidget {
  final Task task;

  const TaskCard({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    final progress = task.progressPercentage / 100.0;
    final isBonus = task.status == 'done' && task.progressPercentage >= 100;
    final isCompleted = task.status == 'done';

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.06),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
        border: Border.all(color: Colors.white, width: 1),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          onTap: () {
            context.push('/task-details/${task.id}');
          },
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header: Icon + Title + Priority
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Task Icon
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: isCompleted
                            ? AppColors.success.withOpacity(0.1)
                            : AppColors.jabaliBlue.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        isCompleted
                            ? Icons.check_circle_outline_rounded
                            : Icons.assignment_outlined,
                        color: isCompleted
                            ? AppColors.success
                            : AppColors.jabaliBlue,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 16),
                    // Title & Type
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            task.title,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                              height: 1.3,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              if (task.campaignId != null)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.jabaliGold.withOpacity(
                                      0.1,
                                    ),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: const Text(
                                    'حملة',
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: AppColors.jabaliGold,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              if (task.campaignId != null)
                                const SizedBox(width: 8),
                              Text(
                                task.campaignId != null
                                    ? 'تابع لحملة تسويقية'
                                    : 'مهمة مستقلة',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    // Priority Dot
                    _buildPriorityIndicator(task.priority),
                  ],
                ),

                const SizedBox(height: 16),
                const Divider(height: 1, color: AppColors.lightBorder),
                const SizedBox(height: 16),

                // Progress Section
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          isBonus ? 'إنجاز إضافي!' : 'التقدم',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: isBonus
                                ? AppColors.jabaliGold
                                : AppColors.textSecondary,
                          ),
                        ),
                        Text(
                          '${(progress * 100).toInt()}%',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: isBonus
                                ? AppColors.jabaliGold
                                : (isCompleted
                                      ? AppColors.success
                                      : AppColors.jabaliBlue),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Container(
                      height: 8,
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: progress > 1.0 ? 1.0 : progress,
                          backgroundColor: Colors.transparent,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            isBonus
                                ? AppColors.jabaliGold
                                : (isCompleted
                                      ? AppColors.success
                                      : AppColors.jabaliBlue),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Footer: Date & Status
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    if (task.dueAt != null)
                      Row(
                        children: [
                          Icon(
                            Icons.calendar_today_outlined,
                            size: 14,
                            color: AppColors.textSecondary.withOpacity(0.7),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            DateFormat('d MMM', 'ar').format(task.dueAt!),
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    _buildStatusBadge(task.status, isBonus),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPriorityIndicator(String priority) {
    Color color;
    switch (priority) {
      case 'high':
        color = AppColors.danger;
        break;
      case 'medium':
        color = AppColors.warning;
        break;
      case 'low':
        color = AppColors.success;
        break;
      default:
        color = AppColors.textSecondary;
    }

    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.4),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(String status, bool isBonus) {
    Color color;
    String text;
    Color bgColor;

    if (isBonus) {
      color = AppColors.jabaliGold;
      text = 'إنجاز إضافي';
      bgColor = AppColors.jabaliGold.withOpacity(0.1);
    } else {
      switch (status) {
        case 'todo':
          color = AppColors.textSecondary;
          text = 'قيد الانتظار';
          bgColor = AppColors.textSecondary.withOpacity(0.1);
          break;
        case 'in_progress':
          color = AppColors.warning;
          text = 'جاري العمل';
          bgColor = AppColors.warning.withOpacity(0.1);
          break;
        case 'done':
          color = AppColors.success;
          text = 'مكتمل';
          bgColor = AppColors.success.withOpacity(0.1);
          break;
        default:
          color = AppColors.textSecondary;
          text = status;
          bgColor = AppColors.textSecondary.withOpacity(0.1);
      }
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
