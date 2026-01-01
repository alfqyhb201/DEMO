import 'task_checkpoint_model.dart';

class Task {
  final int id;
  final String title;
  final String? description;
  final String status;
  final String priority;
  final DateTime? dueDate;
  final int progress;
  final int? campaignId;
  final int? clientId;
  final String? createdByType;
  final List<dynamic>? requiredActions;
  final String? assignedTo;
  final List<TaskCheckpoint> checkpoints;

  Task({
    required this.id,
    required this.title,
    this.description,
    required this.status,
    required this.priority,
    this.dueDate,
    this.progress = 0,
    this.campaignId,
    this.clientId,
    this.assignedTo,
    this.checkpoints = const [],
    this.createdByType,
    this.requiredActions,
  });

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'] is int ? json['id'] : int.parse(json['id'].toString()),
      title: json['title'] ?? '',
      description: json['description'],
      status: json['status'] ?? 'todo',
      priority: json['priority'] ?? 'medium',
      dueDate: json['due_date'] != null
          ? DateTime.parse(json['due_date'])
          : null,
      progress: json['progress'] is int
          ? json['progress']
          : int.tryParse(json['progress'].toString()) ?? 0,
      campaignId: json['campaign_id'] != null
          ? (json['campaign_id'] is int
                ? json['campaign_id']
                : int.tryParse(json['campaign_id'].toString()))
          : null,
      clientId: json['client_id'] != null
          ? (json['client_id'] is int
                ? json['client_id']
                : int.tryParse(json['client_id'].toString()))
          : null,
      assignedTo: json['assigned_to']?.toString(),
      checkpoints: json['checkpoints'] != null
          ? (json['checkpoints'] as List)
                .map((e) => TaskCheckpoint.fromJson(e))
                .toList()
          : [],
      createdByType: json['created_by_type'],
      requiredActions: json['required_actions'] is List
          ? json['required_actions']
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'status': status,
      'priority': priority,
      'due_date': dueDate?.toIso8601String(),
      'progress': progress,
      'campaign_id': campaignId,
      'client_id': clientId,
      'assigned_to': assignedTo,
      'checkpoints': checkpoints.map((e) => e.toJson()).toList(),
      'created_by_type': createdByType,
      'required_actions': requiredActions,
    };
  }

  Task copyWith({
    int? id,
    String? title,
    String? description,
    String? status,
    String? priority,
    DateTime? dueDate,
    int? progress,
    int? campaignId,
    int? clientId,
    String? assignedTo,
    List<TaskCheckpoint>? checkpoints,
    String? createdByType,
    List<dynamic>? requiredActions,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      status: status ?? this.status,
      priority: priority ?? this.priority,
      dueDate: dueDate ?? this.dueDate,
      progress: progress ?? this.progress,
      campaignId: campaignId ?? this.campaignId,
      clientId: clientId ?? this.clientId,
      assignedTo: assignedTo ?? this.assignedTo,
      checkpoints: checkpoints ?? this.checkpoints,
      createdByType: createdByType ?? this.createdByType,
      requiredActions: requiredActions ?? this.requiredActions,
    );
  }
}
