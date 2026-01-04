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
  // Added: System templates fetched from backend
  final List<CampaignTemplate> availableTemplates;

  // Added: Track available sub-tasks per objective (to allow editing/deleting defaults)
  final Map<String, List<String>> availableSubTasks;

  // Added: Store details of objectives (from templates) for looking up default tasks
  final Map<String, WizardObjective> objectiveDetails;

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
    this.availableTemplates = const [],
    this.objectiveDetails = const {},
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
    List<CampaignTemplate>? availableTemplates,
    Map<String, WizardObjective>? objectiveDetails,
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
      availableTemplates: availableTemplates ?? this.availableTemplates,
      objectiveDetails: objectiveDetails ?? this.objectiveDetails,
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
    // Initialize with default objectives for the default type
    final defaultObjectives = _getSuggestedObjectives(
      CampaignType.field_marketing,
    );
    return CampaignWizardState(
      objectiveDetails: {for (var obj in defaultObjectives) obj.id: obj},
    );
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

  Future<void> fetchTemplates() async {
    try {
      final templates = await ref
          .read(campaignRepositoryProvider)
          .getTemplates();
      state = state.copyWith(availableTemplates: templates);
    } catch (e) {
      debugPrint('Error fetching templates: $e');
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
      objectiveDetails: typeChanged
          ? {for (var obj in _getSuggestedObjectives(type)) obj.id: obj}
          : null,
    );
  }

  void reset() {
    state = CampaignWizardState();
    // Re-fetch data
    fetchEmployees();
    fetchTemplates();
  }

  // --- Smart Template Logic ---

  void loadTemplate(CampaignTemplate template) {
    // Populate objective details from template
    final details = Map<String, WizardObjective>.from(state.objectiveDetails);
    for (var obj in template.objectives) {
      details[obj.id] = obj;
    }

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
      selectedObjectives: template.defaultObjectives, // Uses getter for IDs
      objectiveDetails: details,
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

    // Add objectives from predefined templates (legacy check, can remove if all are dynamic)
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

    // Add objectives from custom/available templates
    final allTemplates = [
      ...state.customTemplates,
      ...state.availableTemplates,
    ];
    final details = Map<String, WizardObjective>.from(state.objectiveDetails);

    for (var t in allTemplates) {
      if (current.contains(t.id)) {
        newObjectives.addAll(t.defaultObjectives);
        // Also populate details
        for (var obj in t.objectives) {
          details[obj.id] = obj;
        }
      }
    }

    state = state.copyWith(
      selectedTemplates: current,
      selectedObjectives: newObjectives.toList(),
      objectiveDetails: details,
    );
  }

  void createCustomTemplate(String name, List<String> objectives) {
    // Map string IDs back to WizardObjective objects if possible
    // For now, custom templates created in UI might just store IDs if we don't have full objects
    // But CampaignTemplate requires List<WizardObjective>.
    // We should look up details from state.objectiveDetails

    final objectiveObjects = objectives.map((id) {
      return state.objectiveDetails[id] ??
          WizardObjective(
            id: id,
            title: id, // Fallback
            description: '',
            type: 'custom',
            defaultTasks: [],
          );
    }).toList();

    final newTemplate = CampaignTemplate(
      id: 'custom_${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      description: 'قالب مخصص',
      icon: '✨',
      objectives: objectiveObjects,
    );

    state = state.copyWith(
      customTemplates: [...state.customTemplates, newTemplate],
      selectedTemplates: [...state.selectedTemplates, newTemplate.id],
      selectedObjectives: {...state.selectedObjectives, ...objectives}.toList(),
    );
  }

  void saveTemplate(String name) {
    final objectiveObjects = state.selectedObjectives.map((id) {
      return state.objectiveDetails[id] ??
          WizardObjective(
            id: id,
            title: id,
            description: '',
            type: 'custom',
            defaultTasks: [],
          );
    }).toList();

    final newTemplate = CampaignTemplate(
      id: 'custom_tpl_${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      description: state.description ?? 'قالب مخصص',
      icon: '✨',
      type: state.type,
      objectives: objectiveObjects,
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

    // Add to details
    final details = Map<String, WizardObjective>.from(state.objectiveDetails);
    details[id] = WizardObjective(
      id: id,
      title: title,
      description: description,
      type: 'custom',
      defaultTasks: [],
    );

    final current = List<String>.from(state.selectedObjectives);
    current.add(id);
    state = state.copyWith(
      selectedObjectives: current,
      objectiveDetails: details,
    );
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

  List<String> _getDefaultTasksForObjective(String objectiveId) {
    // Check if we have details for this objective
    if (state.objectiveDetails.containsKey(objectiveId)) {
      return state.objectiveDetails[objectiveId]!.defaultTasks
          .map((t) => t.title)
          .toList();
    }

    // Fallback is now handled by initializing objectiveDetails with suggestions
    return [];
  }

  List<WizardObjective> _getSuggestedObjectives(CampaignType type) {
    List<WizardObjective> objectives = [];

    switch (type) {
      case CampaignType.field_marketing:
        objectives = [
          WizardObjective(
            id: 'discover_new_clients',
            title: 'اكتشاف عملاء جدد',
            description: 'مسح ميداني لمناطق جديدة',
            type: 'field_marketing',
            defaultTasks: [
              WizardTask(
                id: 't_dnc_1',
                title: 'مسح المنطقة المحددة',
                description: 'مسح شامل للمنطقة المستهدفة',
                checkpoints: [
                  {'title': 'إنجاز المهمة', 'isChecked': false},
                ],
              ),
              WizardTask(
                id: 't_dnc_2',
                title: 'تسجيل بيانات العملاء الجدد',
                description: 'جمع بيانات التواصل والموقع',
                checkpoints: [
                  {'title': 'إنجاز المهمة', 'isChecked': false},
                ],
              ),
              WizardTask(
                id: 't_dnc_3',
                title: 'تصوير واجهات المحلات',
                description: 'توثيق واجهات المحلات المستهدفة',
                checkpoints: [
                  {'title': 'إنجاز المهمة', 'isChecked': false},
                ],
              ),
            ],
          ),
          WizardObjective(
            id: 'visit_current_clients',
            title: 'زيارة عملاء حاليين',
            description: 'متابعة دورية للعملاء',
            type: 'field_marketing',
            defaultTasks: [
              WizardTask(
                id: 't_vcc_1',
                title: 'زيارة العملاء في القائمة',
                description: 'زيارة العملاء المحددين في الخطة',
                checkpoints: [
                  {'title': 'إنجاز المهمة', 'isChecked': false},
                ],
              ),
              WizardTask(
                id: 't_vcc_2',
                title: 'عرض المنتجات الجديدة',
                description: 'تقديم شرح عن المنتجات الجديدة',
                checkpoints: [
                  {'title': 'إنجاز المهمة', 'isChecked': false},
                ],
              ),
              WizardTask(
                id: 't_vcc_3',
                title: 'تحصيل الديون',
                description: 'متابعة وتحصيل الديون المستحقة',
                checkpoints: [
                  {'title': 'إنجاز المهمة', 'isChecked': false},
                ],
              ),
            ],
          ),
          WizardObjective(
            id: 'distribute_flyers',
            title: 'توزيع دعايات',
            description: 'نشر مواد إعلانية في المنطقة',
            type: 'field_marketing',
            defaultTasks: [
              WizardTask(
                id: 't_df_1',
                title: 'توزيع 500 بروشور',
                description: 'توزيع الكمية المحددة في المنطقة',
                checkpoints: [
                  {'title': 'إنجاز المهمة', 'isChecked': false},
                ],
              ),
              WizardTask(
                id: 't_df_2',
                title: 'توزيع في الشوارع الرئيسية',
                description: 'التركيز على الشوارع ذات الكثافة العالية',
                checkpoints: [
                  {'title': 'إنجاز المهمة', 'isChecked': false},
                ],
              ),
              WizardTask(
                id: 't_df_3',
                title: 'توثيق التوزيع',
                description: 'تصوير عملية التوزيع',
                checkpoints: [
                  {'title': 'إنجاز المهمة', 'isChecked': false},
                ],
              ),
            ],
          ),
          WizardObjective(
            id: 'measure_signage',
            title: 'أخذ قياسات لوحات',
            description: 'رفع مقاسات لتركيب لوحات',
            type: 'field_marketing',
            defaultTasks: [
              WizardTask(
                id: 't_ms_1',
                title: 'أخذ مقاسات اللوحة',
                description: 'قياس الطول والعرض بدقة',
                checkpoints: [
                  {'title': 'إنجاز المهمة', 'isChecked': false},
                ],
              ),
              WizardTask(
                id: 't_ms_2',
                title: 'تصوير الموقع',
                description: 'تصوير مكان التركيب المقترح',
                checkpoints: [
                  {'title': 'إنجاز المهمة', 'isChecked': false},
                ],
              ),
              WizardTask(
                id: 't_ms_3',
                title: 'تعبئة استمارة الطلب',
                description: 'تعبئة بيانات العميل واللوحة',
                checkpoints: [
                  {'title': 'إنجاز المهمة', 'isChecked': false},
                ],
              ),
            ],
          ),
        ];
        break;
      case CampaignType.telemarketing:
        objectives = [
          WizardObjective(
            id: 'contact_by_location',
            title: 'تواصل حسب الموقع',
            description: 'الاتصال بعملاء في منطقة محددة',
            type: 'telemarketing',
            defaultTasks: [
              WizardTask(
                id: 't_cbl_1',
                title: 'تأكيد العنوان',
                description: 'التحقق من العنوان الحالي للعميل',
                checkpoints: [
                  {'title': 'إنجاز المهمة', 'isChecked': false},
                ],
              ),
              WizardTask(
                id: 't_cbl_2',
                title: 'عرض العروض الجديدة',
                description: 'شرح العروض المتاحة في المنطقة',
                checkpoints: [
                  {'title': 'إنجاز المهمة', 'isChecked': false},
                ],
              ),
            ],
          ),
          WizardObjective(
            id: 'contact_inactive',
            title: 'تنشيط عملاء خاملين',
            description: 'الاتصال بمن لم يطلب منذ فترة',
            type: 'telemarketing',
            defaultTasks: [
              WizardTask(
                id: 't_ci_1',
                title: 'معرفة سبب التوقف',
                description: 'سؤال العميل عن سبب انقطاع الطلبات',
                checkpoints: [
                  {'title': 'إنجاز المهمة', 'isChecked': false},
                ],
              ),
              WizardTask(
                id: 't_ci_2',
                title: 'تقديم عرض خاص',
                description: 'تقديم عرض لاستعادة العميل',
                checkpoints: [
                  {'title': 'إنجاز المهمة', 'isChecked': false},
                ],
              ),
            ],
          ),
          WizardObjective(
            id: 'product_launch_call',
            title: 'تسويق منتج جديد',
            description: 'تعريف العملاء بمنتجات جديدة',
            type: 'telemarketing',
            defaultTasks: [
              WizardTask(
                id: 't_plc_1',
                title: 'شرح مميزات المنتج',
                description: 'توضيح الفوائد والمميزات للعميل',
                checkpoints: [
                  {'title': 'إنجاز المهمة', 'isChecked': false},
                ],
              ),
              WizardTask(
                id: 't_plc_2',
                title: 'إرسال الكتالوج واتساب',
                description: 'إرسال صور وتفاصيل المنتج',
                checkpoints: [
                  {'title': 'إنجاز المهمة', 'isChecked': false},
                ],
              ),
            ],
          ),
        ];
        break;
      case CampaignType.digital_marketing:
        objectives = [
          WizardObjective(
            id: 'mass_messaging',
            title: 'رسائل جماعية',
            description: 'SMS / WhatsApp لقائمة عملاء',
            type: 'digital_marketing',
            defaultTasks: [
              WizardTask(
                id: 't_mm_1',
                title: 'تجهيز نص الرسالة',
                description: 'كتابة ومراجعة نص الرسالة',
                checkpoints: [
                  {'title': 'إنجاز المهمة', 'isChecked': false},
                ],
              ),
              WizardTask(
                id: 't_mm_2',
                title: 'تصفية قائمة الأرقام',
                description: 'تحديد الفئة المستهدفة من العملاء',
                checkpoints: [
                  {'title': 'إنجاز المهمة', 'isChecked': false},
                ],
              ),
              WizardTask(
                id: 't_mm_3',
                title: 'بدء الإرسال',
                description: 'تنفيذ عملية الإرسال الجماعي',
                checkpoints: [
                  {'title': 'إنجاز المهمة', 'isChecked': false},
                ],
              ),
            ],
          ),
          WizardObjective(
            id: 'whatsapp_bot',
            title: 'بوت واتساب',
            description: 'تفعيل الرد الآلي للحملة',
            type: 'digital_marketing',
            defaultTasks: [
              WizardTask(
                id: 't_wb_1',
                title: 'إعداد الردود الآلية',
                description: 'تهيئة الردود للأسئلة الشائعة',
                checkpoints: [
                  {'title': 'إنجاز المهمة', 'isChecked': false},
                ],
              ),
              WizardTask(
                id: 't_wb_2',
                title: 'ربط البوت بالنظام',
                description: 'التأكد من تكامل البوت مع النظام',
                checkpoints: [
                  {'title': 'إنجاز المهمة', 'isChecked': false},
                ],
              ),
            ],
          ),
          WizardObjective(
            id: 'paid_ads',
            title: 'إعلانات ممولة',
            description: 'إدارة حملات فيسبوك/انستجرام',
            type: 'digital_marketing',
            defaultTasks: [
              WizardTask(
                id: 't_pa_1',
                title: 'تصميم الإعلان',
                description: 'تجهيز التصاميم والنصوص الإعلانية',
                checkpoints: [
                  {'title': 'إنجاز المهمة', 'isChecked': false},
                ],
              ),
              WizardTask(
                id: 't_pa_2',
                title: 'تحديد الجمهور',
                description: 'اختيار الفئة المستهدفة للإعلان',
                checkpoints: [
                  {'title': 'إنجاز المهمة', 'isChecked': false},
                ],
              ),
              WizardTask(
                id: 't_pa_3',
                title: 'تحديد الميزانية',
                description: 'ضبط الميزانية اليومية والكلية',
                checkpoints: [
                  {'title': 'إنجاز المهمة', 'isChecked': false},
                ],
              ),
            ],
          ),
        ];
        break;
      case CampaignType.sales:
        objectives = [
          WizardObjective(
            id: 'data_entry',
            title: 'تحديث بيانات',
            description: 'تحديث بيانات العملاء والموقع',
            type: 'sales',
            defaultTasks: [
              WizardTask(
                id: 't_de_1',
                title: 'التحقق من الموقع',
                description: 'التأكد من صحة إحداثيات الموقع',
                checkpoints: [
                  {'title': 'إنجاز المهمة', 'isChecked': false},
                ],
              ),
              WizardTask(
                id: 't_de_2',
                title: 'تحديث رقم الهاتف',
                description: 'تحديث أرقام التواصل في النظام',
                checkpoints: [
                  {'title': 'إنجاز المهمة', 'isChecked': false},
                ],
              ),
            ],
          ),
          WizardObjective(
            id: 'client_feedback',
            title: 'جمع توصيات',
            description: 'استبيان رضا العملاء',
            type: 'sales',
            defaultTasks: [
              WizardTask(
                id: 't_cf_1',
                title: 'إجراء الاستبيان',
                description: 'طرح أسئلة الاستبيان على العميل',
                checkpoints: [
                  {'title': 'إنجاز المهمة', 'isChecked': false},
                ],
              ),
              WizardTask(
                id: 't_cf_2',
                title: 'تسجيل الملاحظات',
                description: 'تدوين ملاحظات ومقترحات العميل',
                checkpoints: [
                  {'title': 'إنجاز المهمة', 'isChecked': false},
                ],
              ),
            ],
          ),
        ];
        break;
      case CampaignType.advertising:
        objectives = [
          WizardObjective(
            id: 'install_signage',
            title: 'تركيب لوحات',
            description: 'تركيب لوحات إعلانية للعملاء',
            type: 'advertising',
            defaultTasks: [
              WizardTask(
                id: 't_is_1',
                title: 'تجهيز اللوحة',
                description: 'طباعة وتجهيز اللوحة للتركيب',
                checkpoints: [
                  {'title': 'إنجاز المهمة', 'isChecked': false},
                ],
              ),
              WizardTask(
                id: 't_is_2',
                title: 'التركيب',
                description: 'تركيب اللوحة في الموقع المحدد',
                checkpoints: [
                  {'title': 'إنجاز المهمة', 'isChecked': false},
                ],
              ),
              WizardTask(
                id: 't_is_3',
                title: 'تصوير بعد التركيب',
                description: 'توثيق العمل بصورة نهائية',
                checkpoints: [
                  {'title': 'إنجاز المهمة', 'isChecked': false},
                ],
              ),
            ],
          ),
          WizardObjective(
            id: 'maintenance',
            title: 'صيانة',
            description: 'صيانة اللوحات الموجودة',
            type: 'advertising',
            defaultTasks: [
              WizardTask(
                id: 't_m_1',
                title: 'فحص اللوحة',
                description: 'التأكد من سلامة اللوحة وتثبيتها',
                checkpoints: [
                  {'title': 'إنجاز المهمة', 'isChecked': false},
                ],
              ),
              WizardTask(
                id: 't_m_2',
                title: 'إجراء الصيانة',
                description: 'تنفيذ أعمال الصيانة اللازمة',
                checkpoints: [
                  {'title': 'إنجاز المهمة', 'isChecked': false},
                ],
              ),
            ],
          ),
        ];
        break;
    }
    return objectives;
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
