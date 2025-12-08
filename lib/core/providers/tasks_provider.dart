import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../database/app_database.dart';
import 'package:drift/drift.dart';
import 'database_provider.dart';

// Tasks Providers
final allTasksProvider = StreamProvider<List<Task>>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return db.select(db.tasks).watch();
});

final taskByIdProvider = StreamProvider.family<Task, String>((ref, id) {
  final db = ref.watch(appDatabaseProvider);
  return db
      .select(db.tasks)
      .watch()
      .map((tasks) => tasks.firstWhere((t) => t.id == id));
});

final tasksByCampaignProvider = StreamProvider.family<List<Task>, int>((
  ref,
  campaignId,
) {
  final db = ref.watch(appDatabaseProvider);
  return (db.select(
    db.tasks,
  )..where((t) => t.campaignId.equals(campaignId))).watch();
});

// Campaigns Providers
final allCampaignsProvider = StreamProvider<List<Campaign>>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return db.select(db.campaigns).watch();
});

final campaignByIdProvider = StreamProvider.family<Campaign, int>((ref, id) {
  final db = ref.watch(appDatabaseProvider);
  return db
      .select(db.campaigns)
      .watch()
      .map((c) => c.firstWhere((cmp) => cmp.id == id));
});

// Controllers
final tasksControllerProvider = Provider(
  (ref) => TasksController(ref.watch(appDatabaseProvider)),
);

class TasksController {
  final AppDatabase _db;

  TasksController(this._db);

  Future<void> addTask(TasksCompanion task) => _db.insertTask(task);

  Future<void> updateTask(Task task) => _db.updateTask(task);

  Future<void> deleteTask(String id) => _db.deleteTask(id);

  Future<void> updateTaskStatus(Task task, String status) {
    return _db.updateTask(task.copyWith(status: status));
  }

  Future<void> updateTaskProgress(Task task, int progress) {
    return _db.updateTask(task.copyWith(progressPercentage: progress));
  }
}

final campaignsControllerProvider = Provider(
  (ref) => CampaignsController(ref.watch(appDatabaseProvider)),
);

class CampaignsController {
  final AppDatabase _db;

  CampaignsController(this._db);

  Future<void> addCampaign(CampaignsCompanion campaign) =>
      _db.insertCampaign(campaign);

  // Future<void> updateCampaign(Campaign campaign) =>
  //     _db.updateCampaign(campaign); // Not implemented in AppDatabase yet

  // Future<void> deleteCampaign(int id) => _db.deleteCampaign(id); // Not implemented in AppDatabase yet
}
