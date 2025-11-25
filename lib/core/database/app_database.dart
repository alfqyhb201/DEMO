import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [
  Classifications,
  Cities,
  Clients,
  Agents,
  ClientEmployees,
  Branches,
  Campaigns,
  Tasks,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  // Classifications operations
  Future<List<Classification>> getAllClassifications() => select(classifications).get();
  
  Future<int> insertClassification(ClassificationsCompanion classification) =>
      into(classifications).insert(classification);

  // Cities operations
  Future<List<City>> getAllCities() => select(cities).get();
  
  Future<int> insertCity(CitiesCompanion city) => into(cities).insert(city);

  // Clients operations
  Future<List<Client>> getAllClients() => select(clients).get();
  
  Future<List<Client>> getDraftClients() =>
      (select(clients)..where((c) => c.isDraft.equals(true))).get();
  
  Future<List<Client>> getActiveClients() =>
      (select(clients)..where((c) => c.isDraft.equals(false))).get();
  
  Future<Client> getClient(int id) =>
      (select(clients)..where((c) => c.id.equals(id))).getSingle();
  
  Future<int> insertClient(ClientsCompanion client) => into(clients).insert(client);
  
  Future<bool> updateClient(Client client) => update(clients).replace(client);
  
  Future<int> deleteClient(int id) =>
      (delete(clients)..where((c) => c.id.equals(id))).go();
  
  Stream<List<Client>> watchAllClients() => select(clients).watch();
  
  Stream<List<Client>> watchActiveClients() =>
      (select(clients)..where((c) => c.isDraft.equals(false))).watch();
  
  Future<List<Client>> searchClients(String query) {
    return (select(clients)
          ..where((c) =>
              c.name.contains(query) | c.address.contains(query)))
        .get();
  }

  Future<List<String>> getAllClientNames() async {
    final clients = await getAllClients();
    return clients.map((c) => c.name).toList();
  }

  // Agents operations
  Future<List<Agent>> getAllAgents() => select(agents).get();
  
  Future<int> insertAgent(AgentsCompanion agent) => into(agents).insert(agent);
  
  Future<bool> updateAgent(Agent agent) => update(agents).replace(agent);
  
  Stream<List<Agent>> watchAllAgents() => select(agents).watch();

  // Client Employees operations
  Future<List<ClientEmployee>> getEmployeesByClient(int clientId) =>
      (select(clientEmployees)..where((e) => e.clientId.equals(clientId))).get();
  
  Future<int> insertEmployee(ClientEmployeesCompanion employee) =>
      into(clientEmployees).insert(employee);
  
  Future<bool> updateEmployee(ClientEmployee employee) =>
      update(clientEmployees).replace(employee);
  
  Stream<List<ClientEmployee>> watchEmployeesByClient(int clientId) =>
      (select(clientEmployees)..where((e) => e.clientId.equals(clientId))).watch();

  // Branches operations
  Future<List<Branch>> getBranchesByClient(int clientId) =>
      (select(branches)..where((b) => b.clientId.equals(clientId))).get();
  
  Future<int> insertBranch(BranchesCompanion branch) =>
      into(branches).insert(branch);
  
  Future<bool> updateBranch(Branch branch) => update(branches).replace(branch);
  
  Stream<List<Branch>> watchBranchesByClient(int clientId) =>
      (select(branches)..where((b) => b.clientId.equals(clientId))).watch();

  // Campaigns operations
  Future<List<Campaign>> getAllCampaigns() => select(campaigns).get();
  
  Future<int> insertCampaign(CampaignsCompanion campaign) =>
      into(campaigns).insert(campaign);
  
  Future<bool> updateCampaign(Campaign campaign) =>
      update(campaigns).replace(campaign);
  
  Future<int> deleteCampaign(int id) =>
      (delete(campaigns)..where((c) => c.id.equals(id))).go();
  
  Stream<List<Campaign>> watchAllCampaigns() => select(campaigns).watch();

  // Tasks operations
  Future<List<Task>> getAllTasks() => select(tasks).get();
  
  Future<List<Task>> getTasksByCampaign(int campaignId) =>
      (select(tasks)..where((t) => t.campaignId.equals(campaignId))).get();
  
  Future<List<Task>> getTasksByClient(int clientId) =>
      (select(tasks)..where((t) => t.clientId.equals(clientId))).get();
  
  Future<int> insertTask(TasksCompanion task) => into(tasks).insert(task);
  
  Future<bool> updateTask(Task task) => update(tasks).replace(task);
  
  Future<int> deleteTask(int id) =>
      (delete(tasks)..where((t) => t.id.equals(id))).go();
  
  Stream<List<Task>> watchAllTasks() => select(tasks).watch();
  
  Stream<List<Task>> watchTasksByCampaign(int campaignId) =>
      (select(tasks)..where((t) => t.campaignId.equals(campaignId))).watch();
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'aljabali_clients_db.sqlite'));
    return NativeDatabase(file);
  });
}
