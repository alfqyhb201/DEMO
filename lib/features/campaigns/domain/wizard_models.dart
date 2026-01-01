enum CampaignType {
  field_marketing,
  telemarketing,
  digital_marketing,
  sales,
  advertising,
}

class SmartSuggestion {
  final String id;
  final String message;
  final String field;
  final dynamic originalValue;
  final dynamic suggestedValue;

  SmartSuggestion({
    required this.id,
    required this.message,
    required this.field,
    required this.originalValue,
    required this.suggestedValue,
  });
}

class WizardTask {
  final String id;
  final String title;
  final String description;
  final List<Map<String, dynamic>> checkpoints;

  WizardTask({
    required this.id,
    required this.title,
    required this.description,
    required this.checkpoints,
  });

  WizardTask copyWith({
    String? title,
    String? description,
    List<Map<String, dynamic>>? checkpoints,
  }) {
    return WizardTask(
      id: this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      checkpoints: checkpoints ?? this.checkpoints,
    );
  }
}

class CampaignTemplate {
  final String id;
  final String name;
  final String description;
  final String icon;
  final CampaignType type;
  final List<String> defaultObjectives;
  final DateTime? defaultStartDate;
  final DateTime? defaultEndDate;
  final List<String> defaultEmployees;
  final List<WizardTask> defaultTasks;

  CampaignTemplate({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    this.type = CampaignType.field_marketing,
    this.defaultObjectives = const [],
    this.defaultStartDate,
    this.defaultEndDate,
    this.defaultEmployees = const [],
    this.defaultTasks = const [],
  });
}
