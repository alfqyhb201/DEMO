import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/database/app_database.dart' show Campaign;
import 'package:intl/intl.dart' as intl;

class CampaignCard extends StatelessWidget {
  final Campaign campaign;
  final int completedTasksCount;
  final int tasksCount;
  final VoidCallback onTap;

  const CampaignCard({
    super.key,
    required this.campaign,
    required this.completedTasksCount,
    required this.tasksCount,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final dateFormat = intl.DateFormat('d MMM yyyy', 'ar');
    final progress = campaign.progress / 100.0;

    // Brand Colors
    const activeColor = AppColors.jabaliBlue;
    const bonusColor = AppColors.jabaliGold;

    // Determine status color based on progress and dates
    Color statusColor;
    String statusText;

    if (campaign.status == 'completed' || progress >= 1.0) {
      statusColor = AppColors.success;
      statusText = 'مكتمل';
    } else if (campaign.endDate != null &&
        campaign.endDate!.isBefore(DateTime.now())) {
      statusColor = AppColors.danger;
      statusText = 'متأخر';
    } else {
      statusColor = activeColor;
      statusText = 'نشط';
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.08),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
        border: Border.all(color: AppColors.lightBorder),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: statusColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: statusColor.withOpacity(0.2)),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.circle, size: 8, color: statusColor),
                          const SizedBox(width: 6),
                          Text(
                            statusText,
                            style: TextStyle(
                              color: statusColor,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (campaign.endDate != null)
                      Row(
                        children: [
                          const Icon(
                            Icons.calendar_today_outlined,
                            size: 14,
                            color: AppColors.textSecondary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            dateFormat.format(campaign.endDate!),
                            style: const TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  campaign.title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                if (campaign.description != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    campaign.description!,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
                const SizedBox(height: 12),

                // Progress Section
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'التقدم العام',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey[600],
                          ),
                        ),
                        Text(
                          '${campaign.progress}%',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: statusColor,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: LinearProgressIndicator(
                        value: progress > 1.0 ? 1.0 : progress,
                        backgroundColor: Colors.grey[100],
                        valueColor: AlwaysStoppedAnimation<Color>(statusColor),
                        minHeight: 8,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),
                const Divider(height: 1, color: Color(0xFFEEEEEE)),
                const SizedBox(height: 12),

                // Stats Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildStatItem(
                      Icons.assignment_turned_in_outlined,
                      '$completedTasksCount/$tasksCount',
                      'المهام المنجزة',
                      color: AppColors.jabaliBlue,
                    ),
                    Container(
                      height: 30,
                      width: 1,
                      color: AppColors.lightBorder,
                    ),
                    _buildStatItem(
                      Icons.star_rounded,
                      '0', // Placeholder
                      'إنجازات إضافية',
                      isBonus: true,
                      color: bonusColor,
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

  Widget _buildStatItem(
    IconData icon,
    String value,
    String label, {
    bool isBonus = false,
    Color? color,
  }) {
    final itemColor = color ?? AppColors.textSecondary;
    final textColor = color ?? AppColors.textPrimary;

    return Column(
      children: [
        Row(
          children: [
            Icon(icon, size: 16, color: itemColor),
            const SizedBox(width: 4),
            Text(
              value,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: isBonus
                ? itemColor.withOpacity(0.7)
                : AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
