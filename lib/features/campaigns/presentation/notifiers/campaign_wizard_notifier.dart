import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/employee_model.dart';
import '../../data/campaign_repository.dart';
import '../../domain/wizard_models.dart';
import '../../../../core/services/auth_service.dart';

class CampaignWizardState {
  final int currentStep;
  final String name;
  final CampaignType type;
  final String? description;
  final DateTime? startDate;
  final DateTime? endDate;

  // Changed: Multiple templates
  final List<String> selectedTemplates;
  // Added: Custom templates created by user
  final List<CampaignTemplate> customTemplates;

  // Added: Track available sub-tasks per objective (to allow editing/deleting defaults)
  final Map<String, List<String>> availableSubTasks;

  final List<String> selectedObjectives;
  final Map<String, List<String>> selectedSubTasks;
  final List<WizardTask> customTasks;
  final List<WizardTask> generatedTasks;
  final List<String> assignedEmployees;
  final Map<String, List<String>> employeeTaskAssignments;
  final List<SmartSuggestion> smartSuggestions;
  final Map<String, String> suggestionFeedback;
  final bool isTemplate;
  final bool sendNotification;
  final String? location;
  final List<Employee> availableEmployees;

  CampaignWizardState({
    this.currentStep = 0,
    this.name = '',
    this.type = CampaignType.field_marketing,
    this.description,
    this.location,
    this.startDate,
    this.endDate,
    this.selectedTemplates = const [],
    this.customTemplates = const [],
    this.selectedObjectives = const [],
    this.selectedSubTasks = const {},
    this.availableSubTasks = const {}, // Init
    this.customTasks = const [],
    this.generatedTasks = const [],
    this.assignedEmployees = const [],
    this.employeeTaskAssignments = const {},
    this.smartSuggestions = const [],
    this.suggestionFeedback = const {},
    this.availableEmployees = const [],
    this.sendNotification = true,
    this.isTemplate = false,
  });

  CampaignWizardState copyWith({
    int? currentStep,
    String? name,
    CampaignType? type,
    String? description,
    String? location,
    DateTime? startDate,
    DateTime? endDate,
    List<String>? selectedTemplates,
    List<CampaignTemplate>? customTemplates,
    List<String>? selectedObjectives,
    Map<String, List<String>>? selectedSubTasks,
    Map<String, List<String>>? availableSubTasks,
    List<WizardTask>? customTasks,
    List<WizardTask>? generatedTasks,
    List<String>? assignedEmployees,
    Map<String, List<String>>? employeeTaskAssignments,
    List<SmartSuggestion>? smartSuggestions,
    Map<String, String>? suggestionFeedback,
    List<Employee>? availableEmployees,
    bool? sendNotification,
    bool? isTemplate,
  }) {
    return CampaignWizardState(
      currentStep: currentStep ?? this.currentStep,
      name: name ?? this.name,
      type: type ?? this.type,
      description: description ?? this.description,
      location: location ?? this.location,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      selectedTemplates: selectedTemplates ?? this.selectedTemplates,
      customTemplates: customTemplates ?? this.customTemplates,
      selectedObjectives: selectedObjectives ?? this.selectedObjectives,
      selectedSubTasks: selectedSubTasks ?? this.selectedSubTasks,
      availableSubTasks: availableSubTasks ?? this.availableSubTasks,
      customTasks: customTasks ?? this.customTasks,
      generatedTasks: generatedTasks ?? this.generatedTasks,
      assignedEmployees: assignedEmployees ?? this.assignedEmployees,
      employeeTaskAssignments:
          employeeTaskAssignments ?? this.employeeTaskAssignments,
      smartSuggestions: smartSuggestions ?? this.smartSuggestions,
      suggestionFeedback: suggestionFeedback ?? this.suggestionFeedback,
      availableEmployees: availableEmployees ?? this.availableEmployees,
      sendNotification: sendNotification ?? this.sendNotification,
      isTemplate: isTemplate ?? this.isTemplate,
    );
  }
}

class CampaignWizardNotifier extends Notifier<CampaignWizardState> {
  @override
  CampaignWizardState build() {
    Future.microtask(() => fetchEmployees());
    return CampaignWizardState();
  }

  Future<void> fetchEmployees() async {
    try {
      final employees = await ref
          .read(campaignRepositoryProvider)
          .getEmployees();
      state = state.copyWith(availableEmployees: employees);
    } catch (e) {
      debugPrint('Error fetching employees: $e');
    }
  }

  void nextStep() {
    if (state.currentStep < 5) {
      if (state.currentStep == 2) {
        _generateMockTasks();
      }
      if (state.currentStep == 3) {
        _initializeAssignments();
      }
      state = state.copyWith(currentStep: state.currentStep + 1);
    }
  }

  void previousStep() {
    if (state.currentStep > 0) {
      state = state.copyWith(currentStep: state.currentStep - 1);
    }
  }

  void updateBasicInfo({
    String? name,
    CampaignType? type,
    String? description,
    String? location,
    DateTime? startDate,
    DateTime? endDate,
  }) {
    // Check if type is changing
    bool typeChanged = type != null && type != state.type;

    state = state.copyWith(
      name: name,
      type: type,
      description: description,
      location: location,
      startDate: startDate,
      endDate: endDate,
      // If type changed, reset objectives and tasks
      selectedObjectives: typeChanged ? [] : null,
      selectedSubTasks: typeChanged ? {} : null,
      availableSubTasks: typeChanged ? {} : null,
      generatedTasks: typeChanged ? [] : null,
      customTasks: typeChanged ? [] : null,
      assignedEmployees: typeChanged ? [] : null,
      employeeTaskAssignments: typeChanged ? {} : null,
    );
  }

  void reset() {
    state = CampaignWizardState();
  }

  // --- Smart Template Logic ---

  void loadTemplate(CampaignTemplate template) {
    // Mock Smart Suggestions
    final suggestions = [
      SmartSuggestion(
        id: 'date_update',
        message:
            'لاحظنا أن القالب يستخدم تواريخ من عام 2024. هل تريد تحديثها إلى الشهر الحالي؟',
        field: 'date',
        originalValue: '2024-01-01',
        suggestedValue: DateTime.now(),
      ),
      SmartSuggestion(
        id: 'location_update',
        message:
            'القالب يستهدف "صنعاء القديمة". هل تريد تغيير المنطقة بناءً على موقعك الحالي؟',
        field: 'location',
        originalValue: 'Old Sanaa',
        suggestedValue: 'Hadda',
      ),
    ];

    state = state.copyWith(
      name: template.name,
      type: template.type,
      description: template.description,
      startDate: template.defaultStartDate,
      endDate: template.defaultEndDate,
      selectedObjectives: template.defaultObjectives,
      generatedTasks: template.defaultTasks,
      assignedEmployees: template.defaultEmployees,
      selectedTemplates: [template.id],
      smartSuggestions: suggestions,
      // If suggestions exist, go to Smart Review step (Step 1)
      // If not, go directly to Objectives (Step 2)
      currentStep: suggestions.isNotEmpty ? 1 : 2,
    );
  }

  void addSuggestionFeedback(String id, String message) {
    final newFeedback = Map<String, String>.from(state.suggestionFeedback);
    newFeedback[id] = message;
    state = state.copyWith(suggestionFeedback: newFeedback);
  }

  void skipSuggestion(String id) {
    final suggestion = state.smartSuggestions.firstWhere((s) => s.id == id);
    addSuggestionFeedback(id, 'تم تجاهل الاقتراح: ${suggestion.message}');

    final newSuggestions = state.smartSuggestions
        .where((s) => s.id != id)
        .toList();
    state = state.copyWith(smartSuggestions: newSuggestions);
  }

  void completeSuggestion(String id, String feedback) {
    addSuggestionFeedback(id, feedback);
    final newSuggestions = state.smartSuggestions
        .where((s) => s.id != id)
        .toList();
    state = state.copyWith(smartSuggestions: newSuggestions);
  }

  void acceptSuggestion(String id) {
    final suggestion = state.smartSuggestions.firstWhere((s) => s.id == id);
    addSuggestionFeedback(id, 'تم تطبيق الاقتراح: ${suggestion.message}');

    if (suggestion.field == 'date') {
      final now = DateTime.now();
      state = state.copyWith(
        startDate: now,
        endDate: now.add(const Duration(days: 30)),
      );
    }
    // Handle other suggestions...

    final newSuggestions = state.smartSuggestions
        .where((s) => s.id != id)
        .toList();
    state = state.copyWith(smartSuggestions: newSuggestions);
  }

  void toggleTemplateMode(bool value) {
    state = state.copyWith(isTemplate: value);
  }

  // --- Template Management ---

  void toggleTemplate(String templateId) {
    final current = List<String>.from(state.selectedTemplates);
    if (current.contains(templateId)) {
      current.remove(templateId);
    } else {
      current.add(templateId);
    }

    // Auto-merge objectives from all selected templates
    final newObjectives = <String>{};
    // Add existing manual selections (optional, or reset? let's keep manual selections)
    newObjectives.addAll(state.selectedObjectives);

    // Add objectives from predefined templates
    if (current.contains('new_region')) {
      newObjectives.addAll([
        'discover_new_clients',
        'distribute_flyers',
        'measure_signage',
      ]);
    }
    if (current.contains('product_launch')) {
      newObjectives.addAll([
        'visit_current_clients',
        'distribute_samples',
        'collect_feedback',
      ]);
    }

    // Add objectives from custom templates
    for (var t in state.customTemplates) {
      if (current.contains(t.id)) {
        newObjectives.addAll(t.defaultObjectives);
      }
    }

    state = state.copyWith(
      selectedTemplates: current,
      selectedObjectives: newObjectives.toList(),
    );
  }

  void createCustomTemplate(String name, List<String> objectives) {
    final newTemplate = CampaignTemplate(
      id: 'custom_${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      description: 'قالب مخصص',
      icon: '✨',
      defaultObjectives: objectives,
    );

    state = state.copyWith(
      customTemplates: [...state.customTemplates, newTemplate],
      selectedTemplates: [...state.selectedTemplates, newTemplate.id],
      selectedObjectives: {...state.selectedObjectives, ...objectives}.toList(),
    );
  }

  void saveTemplate(String name) {
    final newTemplate = CampaignTemplate(
      id: 'custom_tpl_${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      description: state.description ?? 'قالب مخصص',
      icon: '✨',
      type: state.type,
      defaultObjectives: state.selectedObjectives,
      defaultStartDate: state.startDate,
      defaultEndDate: state.endDate,
      defaultEmployees: state.assignedEmployees,
      defaultTasks: state.generatedTasks,
    );

    state = state.copyWith(
      customTemplates: [...state.customTemplates, newTemplate],
      isTemplate: false, // Reset flag
    );
  }

  void deleteTemplate(String templateId) {
    state = state.copyWith(
      customTemplates: state.customTemplates
          .where((t) => t.id != templateId)
          .toList(),
    );
  }

  void addCustomObjective(String title, String description) {
    // For now, we treat custom objectives as IDs that start with 'custom_'
    // In a real app, we'd add them to a list of available objectives
    final id = 'custom_${DateTime.now().millisecondsSinceEpoch}';
    // We might need to store the details of this custom objective in the state
    // so the UI can render it. For now, let's assume the UI handles it or we add a field.
    // Let's just add it to selected for now.
    final current = List<String>.from(state.selectedObjectives);
    current.add(id);
    state = state.copyWith(selectedObjectives: current);
  }

  void toggleObjective(String objectiveId) {
    final current = List<String>.from(state.selectedObjectives);
    final subTasks = Map<String, List<String>>.from(state.selectedSubTasks);
    final available = Map<String, List<String>>.from(state.availableSubTasks);

    if (current.contains(objectiveId)) {
      current.remove(objectiveId);
      subTasks.remove(objectiveId);
      available.remove(objectiveId);
    } else {
      current.add(objectiveId);

      // Initialize available tasks if not present
      if (!available.containsKey(objectiveId)) {
        available[objectiveId] = _getDefaultTasksForObjective(objectiveId);
      }

      // Auto-select all available tasks for this objective
      subTasks[objectiveId] = List<String>.from(available[objectiveId]!);
    }
    state = state.copyWith(
      selectedObjectives: current,
      selectedSubTasks: subTasks,
      availableSubTasks: available,
    );
  }

  void toggleSubTask(String objectiveId, String taskTitle) {
    final subTasks = Map<String, List<String>>.from(state.selectedSubTasks);
    final objectiveTasks = List<String>.from(subTasks[objectiveId] ?? []);

    if (objectiveTasks.contains(taskTitle)) {
      objectiveTasks.remove(taskTitle);
    } else {
      objectiveTasks.add(taskTitle);
    }

    subTasks[objectiveId] = objectiveTasks;
    state = state.copyWith(selectedSubTasks: subTasks);
  }

  void updateSubTaskTitle(
    String objectiveId,
    String oldTitle,
    String newTitle,
  ) {
    final available = Map<String, List<String>>.from(state.availableSubTasks);
    final subTasks = Map<String, List<String>>.from(state.selectedSubTasks);

    // Update available list
    if (available.containsKey(objectiveId)) {
      final list = List<String>.from(available[objectiveId]!);
      final index = list.indexOf(oldTitle);
      if (index != -1) {
        list[index] = newTitle;
        available[objectiveId] = list;
      }
    }

    // Update selected list
    if (subTasks.containsKey(objectiveId)) {
      final list = List<String>.from(subTasks[objectiveId]!);
      final index = list.indexOf(oldTitle);
      if (index != -1) {
        list[index] = newTitle;
        subTasks[objectiveId] = list;
      }
    }

    state = state.copyWith(
      availableSubTasks: available,
      selectedSubTasks: subTasks,
    );
  }

  void deleteSubTask(String objectiveId, String taskTitle) {
    final available = Map<String, List<String>>.from(state.availableSubTasks);
    final subTasks = Map<String, List<String>>.from(state.selectedSubTasks);

    // Remove from available
    if (available.containsKey(objectiveId)) {
      final list = List<String>.from(available[objectiveId]!);
      list.remove(taskTitle);
      available[objectiveId] = list;
    }

    // Remove from selected
    if (subTasks.containsKey(objectiveId)) {
      final list = List<String>.from(subTasks[objectiveId]!);
      list.remove(taskTitle);
      subTasks[objectiveId] = list;
    }

    state = state.copyWith(
      availableSubTasks: available,
      selectedSubTasks: subTasks,
    );
  }

  void addCustomTaskToObjective(String objectiveId, String taskTitle) {
    final available = Map<String, List<String>>.from(state.availableSubTasks);
    final subTasks = Map<String, List<String>>.from(state.selectedSubTasks);

    // Add to available
    if (!available.containsKey(objectiveId)) {
      available[objectiveId] = [];
    }
    final availableList = List<String>.from(available[objectiveId]!);
    availableList.add(taskTitle);
    available[objectiveId] = availableList;

    // Add to selected (auto-select)
    if (!subTasks.containsKey(objectiveId)) {
      subTasks[objectiveId] = [];
    }
    final selectedList = List<String>.from(subTasks[objectiveId]!);
    selectedList.add(taskTitle);
    subTasks[objectiveId] = selectedList;

    state = state.copyWith(
      availableSubTasks: available,
      selectedSubTasks: subTasks,
    );
  }

  void addCustomTask(WizardTask task) {
    state = state.copyWith(customTasks: [...state.customTasks, task]);
  }

  // Helper to get default tasks (moved from UI to here or duplicated? Better to have it here or in a shared place)
  // For now, I'll duplicate the logic or just use a placeholder if I can't access the UI method.
  // Wait, I can't access `WizardStepObjectives` methods here.
  // I should move `_getDefaultTasksForObjective` to this Notifier or a Model.
  // For this refactor, I will implement it here.

  List<String> _getDefaultTasksForObjective(String objectiveId) {
    switch (objectiveId) {
      case 'discover_new_clients':
        return [
          'مسح المنطقة المحددة',
          'تسجيل بيانات العملاء الجدد',
          'تصوير واجهات المحلات',
        ];
      case 'visit_current_clients':
        return [
          'زيارة العملاء في القائمة',
          'عرض المنتجات الجديدة',
          'تحصيل الديون',
        ];
      case 'distribute_flyers':
        return [
          'توزيع 500 بروشور',
          'توزيع في الشوارع الرئيسية',
          'توثيق التوزيع',
        ];
      case 'measure_signage':
        return ['أخذ مقاسات اللوحة', 'تصوير الموقع', 'تعبئة استمارة الطلب'];
      case 'contact_by_location':
        return ['تأكيد العنوان', 'عرض العروض الجديدة'];
      case 'product_launch_call':
        return ['شرح مميزات المنتج', 'إرسال الكتالوج واتساب'];
      case 'mass_messaging':
        return ['تجهيز نص الرسالة', 'تصفية قائمة الأرقام', 'بدء الإرسال'];
      case 'paid_ads':
        return ['تصميم الإعلان', 'تحديد الجمهور', 'تحديد الميزانية'];
      case 'data_entry':
        return ['التحقق من الموقع', 'تحديث رقم الهاتف'];
      case 'install_signage':
        return ['تجهيز اللوحة', 'التركيب', 'تصوير بعد التركيب'];
      default:
        return [];
    }
  }

  void _generateMockTasks() {
    final tasks = <WizardTask>[];
    int idCounter = 1;

    // 1. Generate tasks from selected objectives and their selected sub-tasks
    for (var objId in state.selectedObjectives) {
      final selectedSubs = state.selectedSubTasks[objId];
      // If selectedSubs is null or empty, maybe we should skip?
      // But the user said "if I didn't select subtasks... it selects all".
      // However, my `toggleObjective` now initializes it with ALL.
      // So if it's empty, it means user explicitly deselected all.
      if (selectedSubs != null) {
        for (var taskTitle in selectedSubs) {
          tasks.add(
            WizardTask(
              id: 'task_${idCounter++}',
              title: taskTitle,
              description: 'مهمة تابعة للهدف: $objId',
              checkpoints: [
                {'title': 'إنجاز المهمة', 'isChecked': false},
                {'title': 'توثيق العمل', 'isChecked': false},
              ],
            ),
          );
        }
      }
    }

    // 2. Add Custom Tasks
    tasks.addAll(state.customTasks);

    state = state.copyWith(generatedTasks: tasks);
  }

  void addTask(WizardTask task) {
    state = state.copyWith(generatedTasks: [...state.generatedTasks, task]);
  }

  void updateTask(WizardTask task) {
    final index = state.generatedTasks.indexWhere((t) => t.id == task.id);
    if (index != -1) {
      final newTasks = List<WizardTask>.from(state.generatedTasks);
      newTasks[index] = task;
      state = state.copyWith(generatedTasks: newTasks);
    }
  }

  void deleteTask(String taskId) {
    state = state.copyWith(
      generatedTasks: state.generatedTasks
          .where((t) => t.id != taskId)
          .toList(),
    );
  }

  // --- Assignment Management ---

  void toggleEmployee(String employeeId) {
    final current = List<String>.from(state.assignedEmployees);
    if (current.contains(employeeId)) {
      current.remove(employeeId);
      // Also remove their assignments
      final newAssignments = Map<String, List<String>>.from(
        state.employeeTaskAssignments,
      );
      newAssignments.remove(employeeId);
      state = state.copyWith(
        assignedEmployees: current,
        employeeTaskAssignments: newAssignments,
      );
    } else {
      current.add(employeeId);
      // Auto-assign all tasks initially
      final newAssignments = Map<String, List<String>>.from(
        state.employeeTaskAssignments,
      );
      newAssignments[employeeId] = state.generatedTasks
          .map((t) => t.id)
          .toList();
      state = state.copyWith(
        assignedEmployees: current,
        employeeTaskAssignments: newAssignments,
      );
    }
  }

  void _initializeAssignments() {
    // Ensure all currently assigned employees have their tasks map initialized
    final newAssignments = Map<String, List<String>>.from(
      state.employeeTaskAssignments,
    );
    for (var empId in state.assignedEmployees) {
      if (!newAssignments.containsKey(empId)) {
        newAssignments[empId] = state.generatedTasks.map((t) => t.id).toList();
      }
    }
    state = state.copyWith(employeeTaskAssignments: newAssignments);
  }

  void toggleTaskForEmployee(String employeeId, String taskId) {
    if (!state.employeeTaskAssignments.containsKey(employeeId)) return;

    final currentTasks = List<String>.from(
      state.employeeTaskAssignments[employeeId]!,
    );
    if (currentTasks.contains(taskId)) {
      currentTasks.remove(taskId);
    } else {
      currentTasks.add(taskId);
    }

    final newAssignments = Map<String, List<String>>.from(
      state.employeeTaskAssignments,
    );
    newAssignments[employeeId] = currentTasks;
    state = state.copyWith(employeeTaskAssignments: newAssignments);
  }

  // Alias for compatibility with new UI
  void toggleTaskAssignment(String employeeId, String taskId) =>
      toggleTaskForEmployee(employeeId, taskId);

  Future<void> submitCampaign(BuildContext context) async {
    // Show loading
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (c) => const Center(child: CircularProgressIndicator()),
    );

    try {
      var currentUser = ref.read(currentUserProvider);

      // Fallback: If provider is empty, try to fetch from storage
      if (currentUser == null) {
        print('DEBUG: currentUserProvider is null. Attempting fallback...');
        final authService = ref.read(authServiceProvider);
        currentUser = await authService.getCurrentUserData();
        if (currentUser != null) {
          print('DEBUG: Fallback successful. Found user data.');
          ref.read(currentUserProvider.notifier).setUser(currentUser);
        } else {
          print('DEBUG: Fallback failed. No user data found in storage.');
        }
      }

      print('DEBUG: Current User Data: $currentUser');

      // Handle both flat and nested user structures
      final creatorId = currentUser?['id'] ?? currentUser?['user']?['id'];
      print('DEBUG: Final creatorId: $creatorId');

      if (creatorId == null) {
        throw Exception(
          'المستخدم غير مسجل دخول (ID not found). Data: $currentUser',
        );
      }

      final campaignData = {
        'name': state.name,
        'type': state.type.toString().split('.').last,
        'description': state.description,
        'location': state.location,
        'start_date': state.startDate?.toIso8601String(),
        'end_date': state.endDate?.toIso8601String(),
        'status': 'active', // Default status for new campaigns
        'creator_id': creatorId,
        'objectives': state.selectedObjectives,
        'tasks': state.generatedTasks
            .map(
              (t) => {
                'id': t.id, // Send frontend ID for assignment mapping
                'title': t.title,
                'description': t.description,
                'checkpoints': t.checkpoints,
              },
            )
            .toList(),
        'assignments': state.employeeTaskAssignments,
        'send_notification': state.sendNotification,
        'is_template': state.isTemplate,
      };

      await ref.read(campaignRepositoryProvider).createCampaign(campaignData);

      if (context.mounted) {
        Navigator.pop(context); // Pop loading dialog

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('تم إنشاء الحملة وإشعار الموظفين بنجاح'),
            backgroundColor: Colors.green,
          ),
        );

        // Reset state for next use
        reset();

        Navigator.pop(context); // Pop wizard
      }
    } catch (e) {
      if (context.mounted) {
        Navigator.pop(context); // Pop loading dialog

        // Show detailed error dialog
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text(
              'فشل إنشاء الحملة',
              style: TextStyle(color: Colors.red),
            ),
            content: Text(
              'حدث خطأ أثناء الاتصال بالخادم:\n$e\n\nيرجى التحقق من الاتصال وإعادة المحاولة.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('إلغاء'),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  submitCampaign(context);
                },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                child: const Text('إعادة المحاولة'),
              ),
            ],
          ),
        );
      }
    }
  }

  void setNotification(bool value) {
    state = state.copyWith(sendNotification: value);
  }
}

final campaignWizardProvider =
    NotifierProvider<CampaignWizardNotifier, CampaignWizardState>(
      () => CampaignWizardNotifier(),
    );
