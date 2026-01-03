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
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              context.push('/task-details/${task.id}');
            },
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Gradient Strip Indicator
                  Container(
                    width: 6,
                    decoration: BoxDecoration(
                      gradient: _getPriorityGradient(task.priority),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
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
                              _buildStatusBadge(task.status, isBonus),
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
                          _buildProgressSection(progress, isBonus),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              if (task.dueAt != null)
                                _buildDateInfo(
                                  Icons.calendar_today_outlined,
                                  DateFormat(
                                    'd MMM, HH:mm',
                                    'ar',
                                  ).format(task.dueAt!),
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
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Gradient _getPriorityGradient(String priority) {
    switch (priority) {
      case 'high':
        return const LinearGradient(
          colors: [AppColors.danger, Color(0xFFFF6B6B)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );
      case 'medium':
        return const LinearGradient(
          colors: [AppColors.warning, Color(0xFFFFD93D)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );
      case 'low':
        return const LinearGradient(
          colors: [AppColors.success, Color(0xFF6BCB77)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );
      default:
        return const LinearGradient(
          colors: [AppColors.textSecondary, Colors.grey],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );
    }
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

  Widget _buildStatusBadge(String status, bool isBonus) {
    Color color;
    String text;
    Gradient? gradient;

    if (isBonus) {
      color = AppColors.jabaliGold;
      text = 'إنجاز إضافي';
      gradient = AppColors.goldGradient;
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
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: gradient == null ? color.withOpacity(0.1) : null,
        gradient: gradient,
        borderRadius: BorderRadius.circular(20),
        border: gradient == null
            ? Border.all(color: color.withOpacity(0.2))
            : null,
      ),
      child: Text(
        text,
        style: TextStyle(
          color: gradient == null ? color : Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.bold,
          shadows: gradient != null
              ? [
                  Shadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ]
              : null,
        ),
      ),
    );
  }

  Widget _buildProgressSection(double progress, bool isBonus) {
    final color = isBonus
        ? AppColors.jabaliGold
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
            backgroundColor: AppColors.background,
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
