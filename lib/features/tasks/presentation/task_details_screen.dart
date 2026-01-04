import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/shimmer_loading.dart';
import '../../tasks/data/task_repository.dart';
import '../../tasks/domain/task_model.dart';
import '../../tasks/domain/task_checkpoint_model.dart';
import '../../../core/providers/database_provider.dart';

final localTaskProvider = StreamProvider.family<Task?, String>((ref, taskId) {
  final db = ref.watch(appDatabaseProvider);
  return (db.select(
    db.tasks,
  )..where((t) => t.id.equals(taskId))).watchSingleOrNull().map((row) {
    if (row == null) return null;
    return Task(
      id: int.tryParse(row.id) ?? 0,
      title: row.title,
      status: row.status,
      priority: row.priority,
      progress: row.progressPercentage,
      // Other fields are not critical for immediate status update
      // We rely on API for full details
    );
  });
});

class TaskDetailsScreen extends ConsumerStatefulWidget {
  final String taskId;

  const TaskDetailsScreen({super.key, required this.taskId});

  @override
  ConsumerState<TaskDetailsScreen> createState() => _TaskDetailsScreenState();
}

class _TaskDetailsScreenState extends ConsumerState<TaskDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    final taskAsync = ref.watch(taskDetailsProvider(widget.taskId));
    final localTaskAsync = ref.watch(localTaskProvider(widget.taskId));

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text('تفاصيل المهمة'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: AppColors.textPrimary,
          ),
          onPressed: () => context.pop(),
        ),
        titleTextStyle: const TextStyle(
          color: AppColors.textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.bold,
          fontFamily: 'Tajawal',
        ),
      ),
      body: taskAsync.when(
        data: (task) {
          // Merge local data if available
          Task displayTask = task;
          localTaskAsync.whenData((local) {
            if (local != null) {
              displayTask = task.copyWith(
                status: local.status,
                progress: local.progress,
              );
            }
          });
          return _buildContent(context, displayTask);
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('Error: $error')),
      ),
    );
  }
  // ... (rest of methods)

  Widget _buildContent(BuildContext context, Task task) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(task),
          const SizedBox(height: 24),
          _buildCheckpointsList(task),
          _buildAdminActions(task),
        ],
      ),
    );
  }

  Widget _buildHeader(Task task) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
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
              _buildTypeBadge(task.createdByType),
              _buildStatusBadge(task.status),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            task.title,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          if (task.description != null) ...[
            const SizedBox(height: 8),
            Text(
              task.description!,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
                height: 1.5,
              ),
            ),
          ],
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: Column(
                  children: [
                    _buildInfoRow(
                      Icons.flag_rounded,
                      'الأولوية',
                      task.priority,
                      _getPriorityColor(task.priority),
                    ),
                    const SizedBox(height: 12),
                    _buildInfoRow(
                      Icons.calendar_today_rounded,
                      'تاريخ الاستحقاق',
                      task.dueDate != null
                          ? DateFormat('yyyy-MM-dd').format(task.dueDate!)
                          : 'غير محدد',
                      Colors.blue,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              _buildProgressRing(task.progress),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProgressRing(int progress) {
    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          width: 80,
          height: 80,
          child: CircularProgressIndicator(
            value: progress / 100.0,
            backgroundColor: Colors.grey[100],
            color: AppColors.jabaliBlue,
            strokeWidth: 8,
            strokeCap: StrokeCap.round,
          ),
        ),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '$progress%',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.jabaliBlue,
              ),
            ),
            const Text(
              'إنجاز',
              style: TextStyle(fontSize: 10, color: Colors.grey),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTypeBadge(String? type) {
    String label = 'مهمة';
    Color color = Colors.grey;
    IconData icon = Icons.task_alt;

    if (type == 'campaign') {
      label = 'حملة';
      color = Colors.purple;
      icon = Icons.campaign;
    } else if (type == 'admin') {
      label = 'إدارية';
      color = Colors.orange;
      icon = Icons.admin_panel_settings;
    } else if (type == 'system') {
      label = 'نظام';
      color = Colors.blue;
      icon = Icons.settings_system_daydream;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value, Color color) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 16, color: color),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(fontSize: 10, color: Colors.grey[500]),
            ),
            Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCheckpointsList(Task task) {
    final checkpoints = task.checkpoints ?? [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'قائمة التحقق',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        if (checkpoints.isEmpty)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(32.0),
              child: Text('لا توجد عناصر في قائمة التحقق'),
            ),
          )
        else
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: checkpoints.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              return _buildCheckpointItem(task, checkpoints[index]);
            },
          ),
      ],
    );
  }

  Widget _buildCheckpointItem(Task task, TaskCheckpoint checkpoint) {
    final isCompleted = checkpoint.status == 'completed';

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isCompleted
              ? Colors.green.withOpacity(0.3)
              : Colors.grey[200]!,
          width: 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    checkpoint.title,
                    style: TextStyle(
                      decoration: isCompleted
                          ? TextDecoration.lineThrough
                          : null,
                      color: isCompleted ? Colors.grey : Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  if (checkpoint.completedAt != null)
                    Text(
                      'تم في ${DateFormat('HH:mm').format(checkpoint.completedAt!)}',
                      style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                    ),
                ],
              ),
            ),
            if (!isCompleted && task.status != 'done')
              ElevatedButton.icon(
                onPressed: () => _executeTaskAction(context, task, checkpoint),
                icon: const Icon(Icons.play_arrow_rounded, size: 16),
                label: const Text('إنجاز'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.jabaliBlue,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              )
            else if (isCompleted || task.status == 'done')
              // Bonus Achievement Button
              ElevatedButton.icon(
                onPressed: () => _executeTaskAction(context, task, checkpoint),
                icon: const Icon(Icons.star_rounded, size: 16),
                label: const Text('إنجاز إضافي'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.withOpacity(0.1),
                  foregroundColor: Colors.green,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                    side: BorderSide(color: Colors.green.withOpacity(0.5)),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _executeTaskAction(
    BuildContext context,
    Task task,
    TaskCheckpoint checkpoint,
  ) {
    // 1. Check for dynamic action type
    final actionType = task.actionType;

    if (actionType != null) {
      if (task.isMultiClient) {
        // Show Client Selector
        _showClientSelector(context, task, actionType);
      } else if (task.clientId != null) {
        // Direct Action for Single Client
        _performActionForClient(context, task, actionType, task.clientId!);
      } else {
        // Fallback or Error
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('خطأ في تكوين المهمة: لا يوجد عميل محدد'),
          ),
        );
      }
      return;
    }

    // Legacy Fallback Logic
    // Determine action based on task metadata or title
    final actionConfig = task.actionConfig;
    String action = 'unknown';

    if (actionConfig != null && actionConfig.containsKey('type')) {
      final type = actionConfig['type'];
      if (type == 'client_acquisition' ||
          type == 'visit' ||
          type == 'store_front_photo') {
        action = type;
      }
    }

    // Fallback to title matching if no structured action found (legacy support)
    if (action == 'unknown') {
      if (task.title.contains('عميل')) {
        action = 'client_acquisition';
      } else if (task.title.contains('زيارة')) {
        action = 'visit';
      }
    }

    if (action == 'client_acquisition') {
      context.push(
        '/add-client',
        extra: {
          'type': 'client',
          'taskId': task.id.toString(),
          'campaignId': task.campaignId?.toString(),
        },
      );
    } else if (action == 'visit') {
      // Navigate to visit screen (if exists) or map
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('سيتم فتح شاشة الزيارات قريباً')),
      );
    } else if (action == 'store_front_photo') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('يرجى التقاط صورة واجهة المحل')),
      );
    } else {
      // Default fallback or show error
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('لا يوجد إجراء تلقائي لهذه المهمة')),
      );
    }
  }

  void _showClientSelector(BuildContext context, Task task, String actionType) {
    // TODO: Implement Client Selector Dialog
    // For now, show a placeholder
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('اختيار العميل'),
        content: const Text(
          'سيتم تنفيذ هذا الإجراء لعميل محدد. يرجى الاختيار من القائمة.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          // In real implementation, this would be a list of clients
        ],
      ),
    );
  }

  void _performActionForClient(
    BuildContext context,
    Task task,
    String actionType,
    int clientId,
  ) {
    // Navigate based on action type
    if (actionType == 'measurement') {
      // Navigate to Client Details -> Measurement Tab/Dialog
      // For now, we can navigate to Client Details and pass an "action" extra
      context.push(
        '/clients/$clientId',
        extra: {'action': 'measurement', 'taskId': task.id},
      );
    } else if (actionType == 'gift') {
      context.push(
        '/clients/$clientId',
        extra: {'action': 'gift', 'taskId': task.id},
      );
    } else {
      context.push('/clients/$clientId');
    }
  }

  Future<void> _completeCheckpoint(Task task, TaskCheckpoint checkpoint) async {
    try {
      // Show loading or optimistic update?
      // For now, just call API and refresh
      await ref
          .read(taskRepositoryProvider)
          .completeCheckpoint(
            task.id.toString(),
            checkpoint.id,
            null, // No extra data for simple checkbox yet
          );

      // Refresh task details
      ref.invalidate(taskDetailsProvider(widget.taskId));

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('تم إكمال الخطوة بنجاح'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('حدث خطأ: $e'), backgroundColor: Colors.red),
        );
      }
    }
  }

  Future<void> _forceCompleteTask(Task task) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تأكيد الإنهاء القسري'),
        content: const Text('هل أنت متأكد من رغبتك في إنهاء هذه المهمة قسراً؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('إلغاء'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('نعم، إنهاء'),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    try {
      await ref
          .read(taskRepositoryProvider)
          .forceCompleteTask(task.id.toString());

      ref.invalidate(taskDetailsProvider(widget.taskId));

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('تم إنهاء المهمة بنجاح'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('فشل الإنهاء: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Widget _buildAdminActions(Task task) {
    // In a real app, check user role here.
    // For now, we assume the user is authorized if they can see this screen (or we just show it).
    // The backend will enforce permissions.
    return Column(
      children: [
        const SizedBox(height: 32),
        const Divider(),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () => _forceCompleteTask(task),
            icon: const Icon(Icons.admin_panel_settings_rounded),
            label: const Text('إنهاء المهمة (إداري)'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red[50],
              foregroundColor: Colors.red,
              elevation: 0,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: Colors.red.withOpacity(0.2)),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatusBadge(String status) {
    Color color;
    String text;

    switch (status) {
      case 'todo':
        color = Colors.grey;
        text = 'قيد الانتظار';
        break;
      case 'in_progress':
        color = Colors.orange;
        text = 'جاري العمل';
        break;
      case 'done':
        color = Colors.green;
        text = 'مكتمل';
        break;
      default:
        color = Colors.grey;
        text = status;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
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

  Widget _buildInfoChip(IconData icon, String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Color _getPriorityColor(String priority) {
    switch (priority) {
      case 'high':
        return Colors.red;
      case 'medium':
        return Colors.orange;
      case 'low':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }
}

final taskDetailsProvider = FutureProvider.family<Task, String>((
  ref,
  taskId,
) async {
  final repository = ref.watch(taskRepositoryProvider);
  return repository.getTask(taskId);
});
