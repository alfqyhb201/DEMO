import 'package:flutter/material.dart';
import '../../../../../../core/constants/app_colors.dart';
import '../../../domain/employee_model.dart';
import '../../notifiers/campaign_wizard_notifier.dart';
import 'components/premium_components.dart';

class WizardStepAssignment extends StatelessWidget {
  final CampaignWizardNotifier notifier;
  final CampaignWizardState state;

  const WizardStepAssignment({
    super.key,
    required this.notifier,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    return _AssignmentContent(
      notifier: notifier,
      state: state,
      allEmployees: state.availableEmployees,
    );
  }
}

class _AssignmentContent extends StatefulWidget {
  final CampaignWizardNotifier notifier;
  final CampaignWizardState state;
  final List<Employee> allEmployees;

  const _AssignmentContent({
    required this.notifier,
    required this.state,
    required this.allEmployees,
  });

  @override
  State<_AssignmentContent> createState() => _AssignmentContentState();
}

class _AssignmentContentState extends State<_AssignmentContent> {
  String? _locationFilter;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    // Default filter to campaign location if set
    _locationFilter = widget.state.location;
  }

  @override
  Widget build(BuildContext context) {
    // Filter Logic
    final filteredEmployees = widget.allEmployees.where((emp) {
      final matchesLocation =
          _locationFilter == null ||
          _locationFilter == 'الكل' ||
          emp.location == _locationFilter;
      final matchesSearch =
          _searchQuery.isEmpty ||
          emp.name.contains(_searchQuery) ||
          emp.role.contains(_searchQuery);
      return matchesLocation && matchesSearch;
    }).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'التعيين والجدولة',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'اختر الموظفين أو الفرق لتنفيذ الحملة',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 24),

          // Search Bar
          PremiumTextField(
            label: 'بحث عن موظف...',
            icon: Icons.search,
            onChanged: (val) => setState(() => _searchQuery = val),
          ),
          const SizedBox(height: 16),

          // Filter Bar
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildFilterChip(
                  'الكل',
                  _locationFilter == null || _locationFilter == 'الكل',
                ),
                const SizedBox(width: 8),
                if (widget.state.location != null) ...[
                  _buildFilterChip(
                    widget.state.location!,
                    _locationFilter == widget.state.location,
                  ),
                  const SizedBox(width: 8),
                ],
                // Add other locations from employees
                ...widget.allEmployees
                    .map((e) => e.location)
                    .toSet()
                    .where((loc) => loc != widget.state.location)
                    .map(
                      (loc) => Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: _buildFilterChip(loc, _locationFilter == loc),
                      ),
                    ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          const Text(
            'الموظفين المتاحين',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          if (filteredEmployees.isEmpty)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(20.0),
                child: Text('لا يوجد موظفين مطابقين للبحث'),
              ),
            )
          else
            ...filteredEmployees.map(
              (emp) => _buildEmployeeTile(
                context,
                emp.id,
                emp.name,
                emp.role,
                emp.location,
              ),
            ),

          const SizedBox(height: 24),
          SwitchListTile(
            value: widget.state.sendNotification,
            onChanged: (v) => widget.notifier.setNotification(v),
            title: const Text('إرسال إشعارات للموظفين'),
            subtitle: const Text('سيتم تنبيه الموظفين عند نشر الحملة'),
            activeColor: AppColors.jabaliBlue,
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, bool isSelected) {
    return PremiumFilterChip(
      label: label,
      isSelected: isSelected,
      onSelected: (selected) {
        setState(() {
          _locationFilter = selected ? label : 'الكل';
        });
      },
    );
  }

  Widget _buildEmployeeTile(
    BuildContext context,
    String id,
    String name,
    String role,
    String location,
  ) {
    final isSelected = widget.state.assignedEmployees.contains(id);
    final assignedTaskCount =
        widget.state.employeeTaskAssignments[id]?.length ?? 0;
    final isRecommended = location == widget.state.location;

    return PremiumEmployeeCard(
      name: name,
      role: role,
      location: location,
      isSelected: isSelected,
      isRecommended: isRecommended,
      assignedTaskCount: assignedTaskCount,
      onTap: () => widget.notifier.toggleEmployee(id),
      onAssignTasks: () => _showTaskAssignmentDialog(context, id),
    );
  }

  void _showTaskAssignmentDialog(BuildContext context, String employeeId) {
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) {
          return PremiumDialog(
            title: 'إسناد المهام',
            content: SizedBox(
              width: double.maxFinite,
              child: ListView(
                shrinkWrap: true,
                children: widget.state.generatedTasks.map((task) {
                  final isAssigned =
                      widget.state.employeeTaskAssignments[employeeId]
                          ?.contains(task.id) ??
                      false;
                  return PremiumCheckboxTile(
                    title: task.title,
                    value: isAssigned,
                    onChanged: (val) {
                      widget.notifier.toggleTaskAssignment(employeeId, task.id);
                      // Update dialog state
                      setDialogState(() {});
                      // Update parent state to reflect count changes
                      setState(() {});
                    },
                  );
                }).toList(),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('تم'),
              ),
            ],
          );
        },
      ),
    );
  }
}
