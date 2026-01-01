import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../../../core/constants/app_colors.dart';
import '../../../domain/wizard_models.dart';
import '../../notifiers/campaign_wizard_notifier.dart';

class WizardStepSummary extends StatelessWidget {
  final CampaignWizardNotifier notifier;
  final CampaignWizardState state;

  const WizardStepSummary({
    super.key,
    required this.notifier,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'ملخص الحملة (محدث)',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'راجع التفاصيل قبل النشر النهائي',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 24),

          _buildSummaryCard(
            title: 'المعلومات الأساسية',
            icon: Icons.info_outline,
            children: [
              _buildSummaryRow('الاسم', state.name),
              _buildSummaryRow('النوع', _getTypeLabel(state.type)),
              if (state.startDate != null && state.endDate != null)
                _buildSummaryRow(
                  'التاريخ',
                  '${DateFormat('yyyy-MM-dd').format(state.startDate!)} - ${DateFormat('yyyy-MM-dd').format(state.endDate!)}',
                ),
            ],
          ),
          const SizedBox(height: 16),

          _buildSummaryCard(
            title: 'المهام والأهداف',
            icon: Icons.task_alt,
            children: [
              _buildSummaryRow(
                'الأهداف',
                '${state.selectedObjectives.length} أهداف محددة',
              ),
              _buildSummaryRow(
                'المهام المولدة',
                '${state.generatedTasks.length} مهام',
              ),
            ],
          ),
          const SizedBox(height: 16),

          _buildSummaryCard(
            title: 'التعيين',
            icon: Icons.people_outline,
            children: [
              _buildSummaryRow(
                'الموظفين',
                '${state.assignedEmployees.length} موظفين',
              ),
              _buildSummaryRow(
                'الإشعارات',
                state.sendNotification ? 'مفعلة' : 'معطلة',
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Save as Template Option
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: CheckboxListTile(
              value: state.isTemplate,
              onChanged: (value) => notifier.toggleTemplateMode(value ?? false),
              title: const Text('حفظ كقالب'),
              subtitle: const Text(
                'سيتم حفظ هذه الحملة كقالب لاستخدامه لاحقاً',
              ),
              activeColor: AppColors.jabaliBlue,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColors.jabaliBlue, size: 20),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.jabaliBlue,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const Divider(height: 24),
          ...children,
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: Colors.grey[600])),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  String _getTypeLabel(CampaignType type) {
    switch (type) {
      case CampaignType.field_marketing:
        return 'تسويق ميداني';
      case CampaignType.telemarketing:
        return 'تسويق هاتفي';
      case CampaignType.digital_marketing:
        return 'تسويق إلكتروني';
      case CampaignType.sales:
        return 'مبيعات';
      case CampaignType.advertising:
        return 'دعاية وإعلان';
    }
  }
}
