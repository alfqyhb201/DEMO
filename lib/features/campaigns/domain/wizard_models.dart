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

  factory WizardTask.fromJson(Map<String, dynamic> json) {
    return WizardTask(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      checkpoints:
          (json['checkpoints'] as List?)
              ?.map((c) => Map<String, dynamic>.from(c))
              .toList() ??
          [],
    );
  }
}

class WizardObjective {
  final String id;
  final String title;
  final String description;
  final String type;
  final List<WizardTask> defaultTasks;

  WizardObjective({
    required this.id,
    required this.title,
    this.description = '',
    required this.type,
    required this.defaultTasks,
  });

  factory WizardObjective.fromJson(Map<String, dynamic> json) {
    var tasks = <WizardTask>[];
    if (json['properties'] != null &&
        json['properties']['tasks_config'] != null) {
      var tasksJson = json['properties']['tasks_config'] as List;
      tasks = tasksJson.map((t) => WizardTask.fromJson(t)).toList();
    }
    return WizardObjective(
      id: json['id'].toString(),
      title: json['title'],
      description: json['description'] ?? '',
      type: json['type'] ?? 'custom',
      defaultTasks: tasks,
    );
  }
}

class CampaignTemplate {
  final String id;
  final String name;
  final String description;
  final String icon;
  final CampaignType type;
  final List<WizardObjective> objectives; // Changed from List<String>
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
    this.objectives = const [],
    this.defaultStartDate,
    this.defaultEndDate,
    this.defaultEmployees = const [],
    this.defaultTasks = const [],
  });

  factory CampaignTemplate.fromJson(Map<String, dynamic> json) {
    return CampaignTemplate(
      id: json['id'].toString(),
      name: json['name'],
      description: json['description'] ?? '',
      icon: json['icon'] ?? '📋',
      type: _parseType(json['type']),
      objectives:
          (json['objectives'] as List?)
              ?.map((o) => WizardObjective.fromJson(o))
              .toList() ??
          [],
    );
  }

  static CampaignType _parseType(String? type) {
    switch (type) {
      case 'sales':
        return CampaignType.sales;
      case 'marketing':
      case 'awareness':
        return CampaignType.field_marketing;
      default:
        return CampaignType.field_marketing;
    }
  }

  // Helper to get objective IDs for compatibility
  List<String> get defaultObjectives => objectives.map((o) => o.id).toList();
}
