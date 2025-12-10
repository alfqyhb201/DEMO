import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/database/app_database.dart';
import '../../../core/providers/clients_provider.dart';
import 'client_employee_form_dialog.dart';
import 'employee_details_screen.dart';

class ClientEmployeesScreen extends ConsumerWidget {
  final int clientId;
  final String clientName;

  const ClientEmployeesScreen({
    super.key,
    required this.clientId,
    required this.clientName,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final employeesAsync = ref.watch(clientEmployeesProvider(clientId));
    final clientAsync = ref.watch(clientProvider(clientId));

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: Text('موظفي $clientName')),
      body: employeesAsync.when(
        data: (employees) {
          if (employees.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.people_outline, size: 80, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    'لا يوجد موظفين مضافين',
                    style: TextStyle(color: Colors.grey, fontSize: 18),
                  ),
                ],
              ),
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: employees.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              return clientAsync.when(
                data: (client) =>
                    _EmployeeCard(employee: employees[index], client: client),
                loading: () => _EmployeeCard(
                  employee: employees[index],
                  client: null, // Loading state or partial data
                ),
                error: (_, __) =>
                    _EmployeeCard(employee: employees[index], client: null),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => ClientEmployeeFormDialog(clientId: clientId),
          );
        },
        label: const Text('إضافة موظف'),
        icon: const Icon(Icons.add),
        backgroundColor: AppColors.jabaliBlue,
      ),
    );
  }
}

class _EmployeeCard extends ConsumerWidget {
  final ClientEmployee employee;
  final Client? client;

  const _EmployeeCard({required this.employee, required this.client});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          if (client != null) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => EmployeeDetailsScreen(
                  employeeWithClient: EmployeeWithClient(
                    employee: employee,
                    client: client,
                    // We don't have previous client here easily, but that's okay for this view
                    // If needed, we could fetch it, but for now let's stick to the current client context
                  ),
                ),
              ),
            );
          }
        },
        borderRadius: BorderRadius.circular(12),
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: AppColors.jabaliBlue.withValues(alpha: 0.1),
            child: Text(
              employee.name.isNotEmpty ? employee.name[0].toUpperCase() : '?',
              style: const TextStyle(
                color: AppColors.jabaliBlue,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          title: Row(
            children: [
              Text(
                employee.name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              if (employee.isDecisionMaker) ...[
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.jabaliGold.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(
                    'صانع قرار',
                    style: TextStyle(
                      fontSize: 10,
                      color: AppColors.jabaliGold,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ],
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (employee.role != null && employee.role!.isNotEmpty)
                Text(employee.role!),
              if (employee.phone != null && employee.phone!.isNotEmpty)
                Text(
                  employee.phone!,
                  style: const TextStyle(color: Colors.grey),
                ),
            ],
          ),
          trailing: PopupMenuButton(
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'edit', child: Text('تعديل')),
              const PopupMenuItem(
                value: 'delete',
                child: Text('حذف', style: TextStyle(color: AppColors.danger)),
              ),
            ],
            onSelected: (value) {
              if (value == 'edit') {
                showDialog(
                  context: context,
                  builder: (context) => ClientEmployeeFormDialog(
                    clientId: employee.clientId,
                    employeeToEdit: employee,
                  ),
                );
              } else if (value == 'delete') {
                _showDeleteDialog(context, ref, employee);
              }
            },
          ),
        ),
      ),
    );
  }

  void _showDeleteDialog(
    BuildContext context,
    WidgetRef ref,
    ClientEmployee employee,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('حذف الموظف'),
        content: Text('هل أنت متأكد من حذف ${employee.name}؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          TextButton(
            onPressed: () async {
              await ref
                  .read(clientEmployeesControllerProvider.notifier)
                  .deleteEmployee(employee.id);
              if (context.mounted) Navigator.pop(context);
            },
            style: TextButton.styleFrom(foregroundColor: AppColors.danger),
            child: const Text('حذف'),
          ),
        ],
      ),
    );
  }
}
