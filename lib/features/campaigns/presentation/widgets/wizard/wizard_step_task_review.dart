import 'package:flutter/material.dart';
import '../../../../../../core/constants/app_colors.dart';
import '../../../domain/wizard_models.dart';
import '../../notifiers/campaign_wizard_notifier.dart';
import 'components/premium_components.dart';

class WizardStepTaskReview extends StatelessWidget {
  final CampaignWizardNotifier notifier;
  final CampaignWizardState state;

  const WizardStepTaskReview({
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
            'مراجعة المهام',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'تم توليد هذه المهام بناءً على الأهداف المختارة',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 24),

          ...state.generatedTasks.map((task) => _buildTaskCard(context, task)),

          Center(
            child: TextButton.icon(
              onPressed: () => _showEditTaskDialog(context),
              icon: const Icon(Icons.add),
              label: const Text('إضافة مهمة يدوياً'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTaskCard(BuildContext context, WizardTask task) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ExpansionTile(
        title: Text(
          task.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          task.description,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(color: Colors.grey, fontSize: 12),
        ),
        leading: const Icon(Icons.task_alt, color: AppColors.jabaliGold),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.edit, size: 20, color: Colors.grey),
              onPressed: () => _showEditTaskDialog(context, task: task),
            ),
            IconButton(
              icon: const Icon(Icons.delete, size: 20, color: Colors.redAccent),
              onPressed: () => notifier.deleteTask(task.id),
            ),
          ],
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: task.checkpoints.map((cp) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.check_circle_outline,
                        size: 16,
                        color: Colors.grey,
                      ),
                      const SizedBox(width: 8),
                      Text(cp['title'] ?? ''),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  void _showEditTaskDialog(BuildContext context, {WizardTask? task}) {
    final titleController = TextEditingController(text: task?.title ?? '');
    final descController = TextEditingController(text: task?.description ?? '');

    showDialog(
      context: context,
      builder: (context) => PremiumDialog(
        title: task == null ? 'إضافة مهمة' : 'تعديل المهمة',
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            PremiumTextField(
              controller: titleController,
              label: 'عنوان المهمة',
            ),
            const SizedBox(height: 12),
            PremiumTextField(
              controller: descController,
              label: 'الوصف',
              maxLines: 2,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              if (titleController.text.isNotEmpty) {
                if (task == null) {
                  // Create new
                  notifier.addTask(
                    WizardTask(
                      id: 'manual_${DateTime.now().millisecondsSinceEpoch}',
                      title: titleController.text,
                      description: descController.text,
                      checkpoints: [],
                    ),
                  );
                } else {
                  // Update existing
                  notifier.updateTask(
                    task.copyWith(
                      title: titleController.text,
                      description: descController.text,
                    ),
                  );
                }
                Navigator.pop(context);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.jabaliBlue,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('حفظ'),
          ),
        ],
      ),
    );
  }
}
