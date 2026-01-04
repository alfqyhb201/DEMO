import '../../campaigns/domain/campaign_model.dart';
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
  final List<int>? targetClientIds;
  final String? assignedTo;
  final List<TaskCheckpoint> checkpoints;
  final String? type;
  final DateTime? startDate;
  final DateTime? completedAt;
  final int? createdById;
  final Map<String, dynamic>? actionConfig;
  final Campaign? campaign;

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
    this.targetClientIds,
    this.type,
    this.startDate,
    this.completedAt,
    this.createdById,
    this.actionConfig,
    this.campaign,
  });

  String? get actionType {
    if (actionConfig != null) {
      return actionConfig!['type'];
    }
    return null;
  }

  bool get isMultiClient =>
      targetClientIds != null && targetClientIds!.isNotEmpty;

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
      targetClientIds: json['targets'] != null
          ? (json['targets'] as List).map((e) => e['client_id'] as int).toList()
          : [],
      type: json['type'],
      startDate: json['start_date'] != null
          ? DateTime.parse(json['start_date'])
          : null,
      completedAt: json['completed_at'] != null
          ? DateTime.parse(json['completed_at'])
          : null,
      createdById: json['created_by_id'] != null
          ? (json['created_by_id'] is int
                ? json['created_by_id']
                : int.tryParse(json['created_by_id'].toString()))
          : null,
      actionConfig: json['action_config'] is Map<String, dynamic>
          ? json['action_config']
          : null,
      campaign: json['campaign'] is Map<String, dynamic>
          ? Campaign.fromJson(json['campaign'])
          : null,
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
      'type': type,
      'start_date': startDate?.toIso8601String(),
      'completed_at': completedAt?.toIso8601String(),
      'created_by_id': createdById,
      'action_config': actionConfig,
      'campaign': campaign?.toJson(),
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
    List<int>? targetClientIds,
    String? type,
    DateTime? startDate,
    DateTime? completedAt,
    int? createdById,
    Map<String, dynamic>? actionConfig,
    Campaign? campaign,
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
      targetClientIds: targetClientIds ?? this.targetClientIds,
      type: type ?? this.type,
      startDate: startDate ?? this.startDate,
      completedAt: completedAt ?? this.completedAt,
      createdById: createdById ?? this.createdById,
      actionConfig: actionConfig ?? this.actionConfig,
      campaign: campaign ?? this.campaign,
    );
  }
}
