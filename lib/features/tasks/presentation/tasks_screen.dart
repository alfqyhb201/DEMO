import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' as intl;
import '../../../core/constants/app_colors.dart';
import '../../../core/database/app_database.dart';
import '../../../core/providers/tasks_provider.dart';
import '../../../core/providers/clients_provider.dart';

class TasksScreen extends ConsumerStatefulWidget {
  const TasksScreen({super.key});

  @override
  ConsumerState<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends ConsumerState<TasksScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<Task> _filterTasks(List<Task> tasks, String status) {
    if (status == 'all') return tasks;
    return tasks.where((task) => task.status == status).toList();
  }

  @override
  Widget build(BuildContext context) {
    final tasksAsync = ref.watch(allTasksProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('مهامي'),
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          indicatorColor: Colors.white,
          isScrollable: true,
          tabs: const [
            Tab(text: 'الكل'),
            Tab(text: 'قيد التنفيذ'),
            Tab(text: 'معلقة'),
            Tab(text: 'مكتملة'),
          ],
        ),
      ),
      body: tasksAsync.when(
        data: (tasks) => TabBarView(
          controller: _tabController,
          children: [
            _buildTasksList(tasks, 'all'),
            _buildTasksList(tasks, 'in_progress'),
            _buildTasksList(tasks, 'pending'),
            _buildTasksList(tasks, 'completed'),
          ],
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/create-task'),
        icon: const Icon(Icons.add_task),
        label: const Text('مهمة جديدة'),
        backgroundColor: AppColors.jabaliRed,
      ),
    );
  }

  Widget _buildTasksList(List<Task> allTasks, String status) {
    final tasks = _filterTasks(allTasks, status);

    if (tasks.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.task_alt, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text('لا توجد مهام', style: TextStyle(color: Colors.grey)),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: tasks.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        return _buildTaskCard(tasks[index]);
      },
    );
  }

  Widget _buildTaskCard(Task task) {
    final dateFormat = intl.DateFormat('d MMM, h:mm a', 'ar');

    Color statusColor;
    String statusText;
    IconData statusIcon;

    switch (task.status) {
      case 'completed':
        statusColor = AppColors.success;
        statusText = 'مكتمل';
        statusIcon = Icons.check_circle;
        break;
      case 'in_progress':
        statusColor = AppColors.jabaliBlue;
        statusText = 'قيد التنفيذ';
        statusIcon = Icons.pending;
        break;
      case 'overdue':
        statusColor = AppColors.danger;
        statusText = 'متأخر';
        statusIcon = Icons.warning;
        break;
      default:
        statusColor = AppColors.warning;
        statusText = 'معلق';
        statusIcon = Icons.schedule;
    }

    Color priorityColor;
    switch (task.priority) {
      case 'high':
        priorityColor = AppColors.danger;
        break;
      case 'medium':
        priorityColor = AppColors.warning;
        break;
      default:
        priorityColor = AppColors.success;
    }

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () => context.push('/task-details/${task.id}'),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border(
              right: BorderSide(color: priorityColor, width: 4),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    if (task.campaignId != null)
                      Consumer(
                        builder: (context, ref, child) {
                          final campaignAsync = ref.watch(campaignByIdProvider(task.campaignId!));
                          return campaignAsync.when(
                            data: (campaign) => Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.jabaliBlue.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                campaign.title,
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: AppColors.jabaliBlue,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            loading: () => const SizedBox(),
                            error: (_, __) => const SizedBox(),
                          );
                        },
                      ),
                    const Spacer(),
                    Icon(statusIcon, color: statusColor, size: 20),
                    const SizedBox(width: 4),
                    Text(
                      statusText,
                      style: TextStyle(
                        fontSize: 12,
                        color: statusColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  task.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                if (task.clientId != null)
                  Consumer(
                    builder: (context, ref, child) {
                      final clientAsync = ref.watch(clientProvider(task.clientId!));
                      return clientAsync.when(
                        data: (client) => Row(
                          children: [
                            const Icon(Icons.person_outline, size: 16, color: Colors.grey),
                            const SizedBox(width: 4),
                            Text(
                              client.name,
                              style: const TextStyle(fontSize: 13, color: Colors.grey),
                            ),
                          ],
                        ),
                        loading: () => const SizedBox(),
                        error: (_, __) => const SizedBox(),
                      );
                    },
                  ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.access_time, size: 16, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(
                      dateFormat.format(task.dueDate),
                      style: TextStyle(
                        fontSize: 12,
                        color: task.status == 'overdue' ? AppColors.danger : Colors.grey,
                        fontWeight: task.status == 'overdue' ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
                if (task.progress > 0 && task.progress < 1) ...[
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: task.progress,
                            backgroundColor: Colors.grey.shade200,
                            valueColor: AlwaysStoppedAnimation<Color>(statusColor),
                            minHeight: 6,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '${(task.progress * 100).toInt()}%',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: statusColor,
                        ),
                      ),
                    ],
                  ),
                ],
                const SizedBox(height: 12),
                const Divider(height: 1),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    if (task.status != 'completed')
                      TextButton.icon(
                        onPressed: () {
                          ref.read(tasksControllerProvider).updateTaskStatus(task, 'in_progress');
                        },
                        icon: const Icon(Icons.play_arrow, size: 18),
                        label: const Text('بدء المهمة'),
                        style: TextButton.styleFrom(
                          foregroundColor: AppColors.jabaliBlue,
                        ),
                      ),
                    TextButton.icon(
                      onPressed: () => context.push('/task-details/${task.id}'),
                      icon: const Icon(Icons.info_outline, size: 18),
                      label: const Text('التفاصيل'),
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.grey,
                      ),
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
}
