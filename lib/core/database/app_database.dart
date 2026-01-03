import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    Clients,
    Campaigns,
    Tasks,
    FieldReports,
    AdAssets,
    SyncQueue,
    ClientEmployees,
    Branches,
    Cities,
    Classifications,
    SubTasks,
    Categories,
    Items,
    InventoryAssignments,
    InventoryDistributions,
    Users,
    ActivityLogs,
    CampaignTargets,
    CampaignParticipants,
    TaskTargets,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 11; // Incremented version

  // --- Clients Operations ---
  Future<List<Client>> getAllClients() => select(clients).get();

  Future<List<Client>> getAgents() =>
      (select(clients)..where((c) => c.category.equals('وكيل'))).get();

  Future<Client> getClient(int id) =>
      (select(clients)..where((c) => c.id.equals(id))).getSingle();

  Future<int> insertClient(ClientsCompanion client) =>
      into(clients).insert(client);

  Future<int> updateClient(ClientsCompanion client) => (update(
    clients,
  )..where((c) => c.id.equals(client.id.value))).write(client);

  Future<int> deleteClient(int id) =>
      (delete(clients)..where((c) => c.id.equals(id))).go();

  // --- Client Employees Operations ---
  Future<List<ClientEmployee>> getClientEmployees(int clientId) => (select(
    clientEmployees,
  )..where((e) => e.clientId.equals(clientId))).get();

  Future<int> insertClientEmployee(ClientEmployeesCompanion employee) =>
      into(clientEmployees).insert(employee);

  // --- Branches Operations ---
  Future<List<Branch>> getAllBranches() => select(branches).get();

  Future<int> insertBranch(BranchesCompanion branch) =>
      into(branches).insert(branch);

  // --- Cities Operations ---
  Future<List<City>> getAllCities() => select(cities).get();

  Future<int> insertCity(CitiesCompanion city) => into(cities).insert(city);

  // --- Classifications Operations ---
  Future<List<Classification>> getAllClassifications() =>
      select(classifications).get();

  Future<int> insertClassification(ClassificationsCompanion classification) =>
      into(classifications).insert(classification);

  // --- Tasks Operations ---
  Future<List<Task>> getAllTasks() => select(tasks).get();
  Stream<List<Task>> watchAllTasks() => select(tasks).watch();

  Future<Task> getTask(String id) =>
      (select(tasks)..where((t) => t.id.equals(id))).getSingle();

  Future<int> insertTask(TasksCompanion task) => into(tasks).insert(task);

  Future<bool> updateTask(Task task) => update(tasks).replace(task);

  Future<int> deleteTask(String id) =>
      (delete(tasks)..where((t) => t.id.equals(id))).go();

  // --- SubTasks Operations ---
  Future<List<SubTask>> getSubTasks(String taskId) =>
      (select(subTasks)..where((s) => s.taskId.equals(taskId))).get();

  Future<int> insertSubTask(SubTasksCompanion subTask) =>
      into(subTasks).insert(subTask);

  Future<bool> updateSubTask(SubTask subTask) =>
      update(subTasks).replace(subTask);

  Future<int> deleteSubTask(int id) =>
      (delete(subTasks)..where((s) => s.id.equals(id))).go();

  // --- Campaigns Operations ---
  Future<List<Campaign>> getAllCampaigns() => select(campaigns).get();
  Stream<List<Campaign>> watchAllCampaigns() => select(campaigns).watch();

  Future<int> insertCampaign(CampaignsCompanion campaign) =>
      into(campaigns).insert(campaign);

  Future<bool> updateCampaign(Campaign campaign) =>
      update(campaigns).replace(campaign);

  Future<int> deleteCampaign(int id) =>
      (delete(campaigns)..where((c) => c.id.equals(id))).go();

  // --- Inventory Operations ---
  Future<List<Category>> getAllCategories() => select(categories).get();
  Future<int> insertCategory(CategoriesCompanion category) =>
      into(categories).insert(category);

  Future<List<Item>> getAllItems() => select(items).get();
  Future<int> insertItem(ItemsCompanion item) => into(items).insert(item);

  Future<List<InventoryAssignment>> getMyAssignments(int marketerId) => (select(
    inventoryAssignments,
  )..where((a) => a.marketerId.equals(marketerId))).get();

  Future<int> insertAssignment(InventoryAssignmentsCompanion assignment) =>
      into(inventoryAssignments).insert(assignment);

  Future<int> insertDistribution(InventoryDistributionsCompanion dist) =>
      into(inventoryDistributions).insert(dist);

  // --- Sync Queue Operations ---
  Future<List<SyncQueueData>> getPendingSyncItems() =>
      (select(syncQueue)..where((s) => s.status.equals('pending'))).get();

  Future<int> addToSyncQueue(SyncQueueCompanion item) =>
      into(syncQueue).insert(item);

  Future<int> updateSyncStatus(String id, String status) =>
      (update(syncQueue)..where((s) => s.id.equals(id))).write(
        SyncQueueCompanion(status: Value(status)),
      );

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
      },
      onUpgrade: (Migrator m, int from, int to) async {
        if (from < 5) {
          try {
            await m.addColumn(clients, clients.profileImage);
          } catch (e) {
            print(
              'Migration warning: profileImage column might already exist: $e',
            );
          }

          try {
            await m.addColumn(clients, clients.images);
          } catch (e) {
            print('Migration warning: images column might already exist: $e');
          }
        }

        if (from < 6) {
          try {
            await m.addColumn(clients, clients.imagesInside);
            await m.addColumn(clients, clients.imagesOutside);
          } catch (e) {
            print(
              'Migration warning: new image columns might already exist: $e',
            );
          }
        }

        if (from < 8) {
          await m.createTable(categories);
          await m.createTable(items);
          await m.createTable(inventoryAssignments);
          await m.createTable(inventoryDistributions);
        }

        if (from < 9) {
          await m.createTable(users);
        }

        if (from < 10) {
          try {
            await m.addColumn(campaigns, campaigns.location);
          } catch (e) {
            print('Migration warning: location column might already exist: $e');
          }
        }

        if (from < 11) {
          // Create new tables
          await m.createTable(activityLogs);
          await m.createTable(campaignTargets);
          await m.createTable(campaignParticipants);
          await m.createTable(taskTargets);

          // Add columns to Campaigns
          try {
            await m.addColumn(campaigns, campaigns.creatorId);
            await m.addColumn(campaigns, campaigns.updatedBy);
            await m.addColumn(campaigns, campaigns.deviceInfo);
            await m.addColumn(campaigns, campaigns.ipAddress);
            await m.addColumn(campaigns, campaigns.source);
            await m.addColumn(campaigns, campaigns.metadata);
            await m.addColumn(campaigns, campaigns.objectives);
          } catch (e) {
            print('Migration warning: campaigns columns: $e');
          }

          // Add columns to Tasks
          try {
            await m.addColumn(tasks, tasks.creatorId);
            await m.addColumn(tasks, tasks.updatedBy);
            await m.addColumn(tasks, tasks.source);
            await m.addColumn(tasks, tasks.isBonus);
            await m.addColumn(tasks, tasks.bonusPoints);
            await m.addColumn(tasks, tasks.targetType);
            await m.addColumn(tasks, tasks.metadata);
          } catch (e) {
            print('Migration warning: tasks columns: $e');
          }

          // Add columns to Clients
          try {
            await m.addColumn(clients, clients.metadata);
          } catch (e) {
            print('Migration warning: clients columns: $e');
          }
        }
      },
    );
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'aljabali_erp_v2.sqlite'));
    return NativeDatabase(file);
  });
}
