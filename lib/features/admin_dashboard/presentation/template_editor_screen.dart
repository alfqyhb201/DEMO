import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/app_header.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_indicator.dart';
import '../data/admin_providers.dart';

class TemplateEditorScreen extends ConsumerWidget {
  final int templateId;

  const TemplateEditorScreen({super.key, required this.templateId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final templateAsync = ref.watch(adminTemplateDetailsProvider(templateId));

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: Column(
        children: [
          AppHeader(
            title: 'تعديل القالب',
            backgroundColor: AppColors.jabaliBlue,
            actions: [
              IconButton(
                icon: const Icon(Icons.refresh, color: Colors.white),
                onPressed: () =>
                    ref.invalidate(adminTemplateDetailsProvider(templateId)),
              ),
            ],
          ),
          Expanded(
            child: templateAsync.when(
              data: (template) {
                return SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeader(context, ref, template),
                      const SizedBox(height: 24),
                      _buildObjectivesSection(context, ref, template),
                    ],
                  ),
                );
              },
              loading: () => const LoadingIndicator(),
              error: (err, stack) => ErrorView(
                message: 'فشل تحميل تفاصيل القالب: ${err.toString()}',
                onRetry: () =>
                    ref.refresh(adminTemplateDetailsProvider(templateId)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(
    BuildContext context,
    WidgetRef ref,
    Map<String, dynamic> template,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    template['name'] ?? '',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'النوع: ${template['type']}',
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                  ),
                ],
              ),
              IconButton(
                icon: const Icon(Icons.edit_outlined),
                onPressed: () {
                  // TODO: Implement edit template details
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('تعديل التفاصيل قريباً')),
                  );
                },
              ),
            ],
          ),
          if (template['description'] != null) ...[
            const SizedBox(height: 12),
            Text(
              template['description'],
              style: TextStyle(color: Colors.grey.shade700, height: 1.5),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildObjectivesSection(
    BuildContext context,
    WidgetRef ref,
    Map<String, dynamic> template,
  ) {
    final objectives = (template['objectives'] as List?) ?? [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'الأهداف والمهام الأساسية',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            ElevatedButton.icon(
              onPressed: () => _showObjectiveDialog(context, ref),
              icon: const Icon(Icons.add, size: 18),
              label: const Text('إضافة هدف'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.jabaliBlue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (objectives.isEmpty)
          Center(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Text(
                'لا توجد أهداف مضافة لهذا القالب',
                style: TextStyle(color: Colors.grey.shade500),
              ),
            ),
          )
        else
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: objectives.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final objective = objectives[index];
              return _ObjectiveCard(
                templateId: templateId,
                objective: objective,
              );
            },
          ),
      ],
    );
  }

  void _showObjectiveDialog(
    BuildContext context,
    WidgetRef ref, {
    Map<String, dynamic>? objective,
  }) {
    final isEditing = objective != null;
    final titleController = TextEditingController(text: objective?['title']);
    final descriptionController = TextEditingController(
      text: objective?['description'],
    );
    final typeController = TextEditingController(
      text: objective?['type'] ?? 'visit',
    );
    final countController = TextEditingController(
      text: objective?['properties']?['count']?.toString() ?? '1',
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isEditing ? 'تعديل الهدف' : 'إضافة هدف جديد'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(
                  labelText: 'عنوان الهدف',
                  border: OutlineInputBorder(),
                  hintText: 'مثال: زيارة عملاء جدد',
                ),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: typeController.text,
                decoration: const InputDecoration(
                  labelText: 'نوع الإجراء (المهمة)',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(
                    value: 'visit',
                    child: Text('زيارة ميدانية'),
                  ),
                  DropdownMenuItem(value: 'call', child: Text('اتصال هاتفي')),
                  DropdownMenuItem(value: 'sales', child: Text('هدف مبيعات')),
                  DropdownMenuItem(value: 'survey', child: Text('استبيان')),
                ],
                onChanged: (value) {
                  if (value != null) typeController.text = value;
                },
              ),
              const SizedBox(height: 16),
              TextField(
                controller: countController,
                decoration: const InputDecoration(
                  labelText: 'العدد المستهدف',
                  border: OutlineInputBorder(),
                  hintText: 'مثال: 50',
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: descriptionController,
                decoration: const InputDecoration(
                  labelText: 'الوصف',
                  border: OutlineInputBorder(),
                ),
                maxLines: 2,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () async {
              if (titleController.text.isEmpty) return;

              final data = {
                'title': titleController.text,
                'type': typeController.text,
                'description': descriptionController.text,
                'properties': {
                  'count': int.tryParse(countController.text) ?? 1,
                  'action_type': typeController.text, // Linking to action
                },
              };

              try {
                if (isEditing) {
                  await ref
                      .read(adminRepositoryProvider)
                      .updateObjective(templateId, objective['id'], data);
                } else {
                  await ref
                      .read(adminRepositoryProvider)
                      .createObjective(templateId, data);
                }
                ref.invalidate(adminTemplateDetailsProvider(templateId));
                if (context.mounted) Navigator.pop(context);
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text('خطأ: $e')));
                }
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.jabaliBlue,
              foregroundColor: Colors.white,
            ),
            child: Text(isEditing ? 'حفظ' : 'إضافة'),
          ),
        ],
      ),
    );
  }
}

class _ObjectiveCard extends ConsumerWidget {
  final int templateId;
  final Map<String, dynamic> objective;

  const _ObjectiveCard({required this.templateId, required this.objective});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final properties = objective['properties'] ?? {};
    final count = properties['count'] ?? 1;
    final actionType = properties['action_type'] ?? objective['type'];

    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _buildActionIcon(actionType),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        objective['title'] ?? '',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'المستهدف: $count ${_getActionLabel(actionType)}',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.jabaliBlue,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.delete_outline, color: Colors.red),
                  onPressed: () => _confirmDelete(context, ref),
                ),
              ],
            ),
            if (objective['description'] != null) ...[
              const SizedBox(height: 8),
              Text(
                objective['description'],
                style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildActionIcon(String? type) {
    IconData icon;
    Color color;

    switch (type) {
      case 'visit':
        icon = Icons.location_on_outlined;
        color = Colors.blue;
        break;
      case 'call':
        icon = Icons.phone_outlined;
        color = Colors.green;
        break;
      case 'sales':
        icon = Icons.attach_money;
        color = Colors.orange;
        break;
      case 'survey':
        icon = Icons.assignment_outlined;
        color = Colors.purple;
        break;
      default:
        icon = Icons.task_alt;
        color = Colors.grey;
    }

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: color, size: 20),
    );
  }

  String _getActionLabel(String? type) {
    switch (type) {
      case 'visit':
        return 'زيارة';
      case 'call':
        return 'اتصال';
      case 'sales':
        return 'عملية بيع';
      case 'survey':
        return 'استبيان';
      default:
        return 'إجراء';
    }
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تأكيد الحذف'),
        content: const Text('هل أنت متأكد من حذف هذا الهدف؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('إلغاء'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('حذف', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirm == true) {
      try {
        await ref
            .read(adminRepositoryProvider)
            .deleteObjective(templateId, objective['id']);
        ref.invalidate(adminTemplateDetailsProvider(templateId));
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('خطأ: $e')));
        }
      }
    }
  }
}
