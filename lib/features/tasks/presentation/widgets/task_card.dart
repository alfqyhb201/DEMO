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
    final isBonus =
        task.status == 'done' &&
        task.progressPercentage >= 100; // Simplified bonus logic

    // Brand Colors
    const bonusColor = AppColors.jabaliGold;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: AppColors.lightBorder),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: () {
            context.push('/task-details/${task.id}');
          },
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _buildPriorityIcon(task.priority),
                    const SizedBox(width: 12),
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
                            ),
                          ),
                          const SizedBox(height: 4),
                          _buildTypeBadge(task),
                        ],
                      ),
                    ),
                    _buildStatusBadge(task.status, isBonus, bonusColor),
                  ],
                ),
                const SizedBox(height: 12),
                if (task.description != null) ...[
                  Text(
                    task.description!,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                _buildProgressSection(progress, isBonus, bonusColor),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    if (task.dueAt != null)
                      _buildDateInfo(
                        Icons.calendar_today_outlined,
                        DateFormat('d MMM, HH:mm', 'ar').format(task.dueAt!),
                        isOverdue:
                            task.dueAt!.isBefore(DateTime.now()) &&
                            task.status != 'done',
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPriorityIcon(String priority) {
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
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(Icons.assignment_rounded, color: color, size: 20),
    );
  }

  Widget _buildTypeBadge(Task task) {
    bool isCampaign = task.campaignId != null;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: isCampaign
            ? AppColors.jabaliBlue.withOpacity(0.1)
            : AppColors.textSecondary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        isCampaign ? 'حملة' : 'مستقلة',
        style: TextStyle(
          fontSize: 10,
          color: isCampaign ? AppColors.jabaliBlue : AppColors.textSecondary,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildStatusBadge(String status, bool isBonus, Color bonusColor) {
    Color color;
    String text;

    if (isBonus) {
      color = bonusColor; // Bonus color
      text = 'إنجاز إضافي';
    } else {
      switch (status) {
        case 'todo':
          color = AppColors.textSecondary;
          text = 'قيد الانتظار';
          break;
        case 'in_progress':
          color = AppColors.warning;
          text = 'جاري العمل';
          break;
        case 'done':
          color = AppColors.success;
          text = 'مكتمل';
          break;
        default:
          color = AppColors.textSecondary;
          text = status;
      }
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildProgressSection(
    double progress,
    bool isBonus,
    Color bonusColor,
  ) {
    final color = isBonus
        ? bonusColor
        : (progress >= 1.0 ? AppColors.success : AppColors.jabaliBlue);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'التقدم',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: AppColors.textSecondary,
              ),
            ),
            Text(
              '${(progress * 100).toInt()}%',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: progress > 1.0 ? 1.0 : progress, // Cap visual at 100%
            backgroundColor: Colors.grey[100],
            valueColor: AlwaysStoppedAnimation<Color>(color),
            minHeight: 6,
          ),
        ),
      ],
    );
  }

  Widget _buildDateInfo(IconData icon, String text, {bool isOverdue = false}) {
    return Row(
      children: [
        Icon(icon, size: 14, color: isOverdue ? Colors.red : Colors.grey[500]),
        const SizedBox(width: 4),
        Text(
          text,
          style: TextStyle(
            fontSize: 12,
            color: isOverdue ? Colors.red : Colors.grey[600],
            fontWeight: isOverdue ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }
}
