import 'package:flutter/material.dart';
import '../../../../../../core/constants/app_colors.dart';
import '../../../domain/wizard_models.dart';
import '../../notifiers/campaign_wizard_notifier.dart';
import 'components/premium_components.dart';

class WizardStepObjectives extends StatelessWidget {
  final CampaignWizardNotifier notifier;
  final CampaignWizardState state;

  const WizardStepObjectives({
    super.key,
    required this.notifier,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    final objectives = state.objectiveDetails.values.toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'تحديد الأهداف والمهام',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'اختر الأهداف والمهام التي تريد تنفيذها في حملة ${_getTypeLabel(state.type)}',
            style: const TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 24),
          ...objectives.map((obj) => _buildObjectiveCard(context, obj)),
          const SizedBox(height: 16),
          Center(
            child: TextButton.icon(
              onPressed: () {
                final controller = TextEditingController();
                showDialog(
                  context: context,
                  builder: (context) => PremiumDialog(
                    title: 'إضافة هدف مخصص',
                    content: PremiumTextField(
                      controller: controller,
                      label: 'عنوان الهدف',
                      icon: Icons.flag,
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('إلغاء'),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          if (controller.text.isNotEmpty) {
                            notifier.addCustomObjective(
                              controller.text,
                              'هدف مخصص',
                            );
                            Navigator.pop(context);
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.jabaliBlue,
                          foregroundColor: Colors.white,
                        ),
                        child: const Text('إضافة'),
                      ),
                    ],
                  ),
                );
              },
              icon: const Icon(Icons.add),
              label: const Text('إضافة هدف مخصص'),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.jabaliBlue,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildObjectiveCard(BuildContext context, WizardObjective obj) {
    final isSelected = state.selectedObjectives.contains(obj.id);
    // Use available tasks from state, or empty if not selected/initialized
    final availableTasks = state.availableSubTasks[obj.id] ?? [];

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isSelected ? AppColors.jabaliBlue : Colors.transparent,
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: isSelected
                ? AppColors.jabaliBlue.withOpacity(0.1)
                : Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          ListTile(
            leading: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.jabaliBlue.withOpacity(0.1)
                    : Colors.grey.shade100,
                shape: BoxShape.circle,
              ),
              child: Icon(
                isSelected ? Icons.check : Icons.circle_outlined,
                color: isSelected ? AppColors.jabaliBlue : Colors.grey,
              ),
            ),
            title: Text(
              obj.title,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isSelected ? AppColors.jabaliBlue : Colors.black,
              ),
            ),
            subtitle: Text(obj.description),
            onTap: () => notifier.toggleObjective(obj.id),
          ),
          if (isSelected) ...[
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'المهام المقترحة:',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 8),
                  if (availableTasks.isEmpty)
                    const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text('لا توجد مهام متاحة لهذا الهدف'),
                    ),
                  ...availableTasks.map((taskTitle) {
                    final selectedSubTasks =
                        state.selectedSubTasks[obj.id] ?? [];
                    final isTaskSelected = selectedSubTasks.contains(taskTitle);

                    return Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      decoration: BoxDecoration(
                        color: isTaskSelected
                            ? AppColors.jabaliBlue.withOpacity(0.05)
                            : Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isTaskSelected
                              ? AppColors.jabaliBlue.withOpacity(0.3)
                              : Colors.grey.shade200,
                        ),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                        ),
                        leading: Checkbox(
                          value: isTaskSelected,
                          activeColor: AppColors.jabaliBlue,
                          onChanged: (val) {
                            notifier.toggleSubTask(obj.id, taskTitle);
                          },
                        ),
                        title: Text(
                          taskTitle,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: isTaskSelected
                                ? FontWeight.bold
                                : FontWeight.normal,
                            color: isTaskSelected
                                ? AppColors.jabaliBlue
                                : Colors.black87,
                          ),
                        ),
                        trailing: PopupMenuButton<String>(
                          icon: const Icon(
                            Icons.more_vert,
                            size: 20,
                            color: Colors.grey,
                          ),
                          onSelected: (value) {
                            if (value == 'edit') {
                              _showEditTaskDialog(context, obj.id, taskTitle);
                            } else if (value == 'delete') {
                              notifier.deleteSubTask(obj.id, taskTitle);
                            }
                          },
                          itemBuilder: (context) => [
                            const PopupMenuItem(
                              value: 'edit',
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.edit,
                                    size: 18,
                                    color: Colors.blue,
                                  ),
                                  SizedBox(width: 8),
                                  Text('تعديل'),
                                ],
                              ),
                            ),
                            const PopupMenuItem(
                              value: 'delete',
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.delete,
                                    size: 18,
                                    color: Colors.red,
                                  ),
                                  SizedBox(width: 8),
                                  Text('حذف'),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: () {
                      _showAddCustomTaskDialog(context, obj.id);
                    },
                    icon: const Icon(Icons.add, size: 16),
                    label: const Text('إضافة مهمة مخصصة'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.jabaliBlue,
                      side: const BorderSide(color: AppColors.jabaliBlue),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  void _showEditTaskDialog(
    BuildContext context,
    String objectiveId,
    String oldTitle,
  ) {
    final controller = TextEditingController(text: oldTitle);
    showDialog(
      context: context,
      builder: (context) => PremiumDialog(
        title: 'تعديل المهمة',
        content: PremiumTextField(
          controller: controller,
          label: 'عنوان المهمة',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                notifier.updateSubTaskTitle(
                  objectiveId,
                  oldTitle,
                  controller.text,
                );
                Navigator.pop(context);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.jabaliBlue,
              foregroundColor: Colors.white,
            ),
            child: const Text('حفظ'),
          ),
        ],
      ),
    );
  }

  void _showAddCustomTaskDialog(BuildContext context, String objectiveId) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => PremiumDialog(
        title: 'إضافة مهمة جديدة',
        content: PremiumTextField(
          controller: controller,
          label: 'عنوان المهمة',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                notifier.addCustomTaskToObjective(objectiveId, controller.text);
                Navigator.pop(context);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.jabaliBlue,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
            child: const Text('إضافة'),
          ),
        ],
      ),
    );
  }

  // Removed _getDefaultTasksForObjective as it is now handled by the notifier

  String _getTypeLabel(CampaignType type) {
    switch (type) {
      case CampaignType.field_marketing:
        return 'التسويق الميداني';
      case CampaignType.telemarketing:
        return 'التسويق الهاتفي';
      case CampaignType.digital_marketing:
        return 'التسويق الإلكتروني';
      case CampaignType.sales:
        return 'المبيعات';
      case CampaignType.advertising:
        return 'الدعاية والإعلان';
    }
  }
}
