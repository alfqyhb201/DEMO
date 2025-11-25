import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart';
import '../database/app_database.dart';
import 'database_provider.dart';

// Provider to watch all clients
final clientsProvider = StreamProvider<List<Client>>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return db.watchAllClients();
});

// Provider to watch a single client
final clientProvider = StreamProvider.family<Client, int>((ref, id) {
  final db = ref.watch(appDatabaseProvider);
  return db.watchAllClients().map((clients) => clients.firstWhere((c) => c.id == id));
});

// Provider to watch all classifications
final classificationsProvider = FutureProvider<List<Classification>>((ref) async {
  final db = ref.watch(appDatabaseProvider);
  return db.getAllClassifications();
});

// Provider to get classification map (ID -> Name)
final classificationMapProvider = FutureProvider<Map<int, String>>((ref) async {
  final classifications = await ref.watch(classificationsProvider.future);
  return {for (var c in classifications) c.id: c.name};
});

// Provider to filter clients
final filteredClientsProvider = Provider.family<AsyncValue<List<Client>>, ClientFilter>((ref, filter) {
  final clientsAsync = ref.watch(clientsProvider);
  final classificationMapAsync = ref.watch(classificationMapProvider);
  
  return clientsAsync.whenData((clients) {
    var filtered = clients;
    
    // Filter by query
    if (filter.query.isNotEmpty) {
      filtered = filtered.where((c) => 
        c.name.toLowerCase().contains(filter.query.toLowerCase()) || 
        c.address.toLowerCase().contains(filter.query.toLowerCase())
      ).toList();
    }
    
    // Filter by type
    if (filter.type != 'الكل') {
      if (classificationMapAsync.hasValue) {
         final map = classificationMapAsync.value!;
         final typeId = map.entries
             .firstWhere((e) => e.value == filter.type, orElse: () => const MapEntry(-1, ''))
             .key;
             
         if (typeId != -1) {
           filtered = filtered.where((c) => c.classificationId == typeId).toList();
         }
      }
    }
    
    return filtered;
  });
});

class ClientFilter {
  final String query;
  final String type;
  
  ClientFilter({this.query = '', this.type = 'الكل'});
  
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ClientFilter &&
          runtimeType == other.runtimeType &&
          query == other.query &&
          type == other.type;

  @override
  int get hashCode => query.hashCode ^ type.hashCode;
}

// Controller for client operations
class ClientController extends Notifier<AsyncValue<void>> {
  late final AppDatabase _db;

  @override
  AsyncValue<void> build() {
    _db = ref.watch(appDatabaseProvider);
    return const AsyncValue.data(null);
  }

  Future<void> addClient(ClientsCompanion client) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await _db.insertClient(client);
    });
  }

  Future<void> updateClient(Client client) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await _db.updateClient(client);
    });
  }

  Future<void> deleteClient(int id) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await _db.deleteClient(id);
    });
  }
  
  // Helper to get or create classification ID
  Future<int> getOrCreateClassificationId(String name) async {
    final classifications = await _db.getAllClassifications();
    final existing = classifications.where((c) => c.name == name).firstOrNull;
    if (existing != null) {
      return existing.id;
    } else {
      return await _db.insertClassification(ClassificationsCompanion(name: Value(name)));
    }
  }
}

final clientControllerProvider = NotifierProvider<ClientController, AsyncValue<void>>(ClientController.new);

// --- Employee Providers ---

// Provider to watch all employees for a specific client (optional) or all employees
// Since we want to list ALL employees in the main screen, we need a way to get all employees.
// But ClientEmployees table doesn't have a 'watchAllEmployees' method exposed in AppDatabase yet?
// Let's check AppDatabase. It has 'watchEmployeesByClient'.
// We might need to add 'watchAllEmployees' to AppDatabase or just fetch all for now.
// Wait, AppDatabase definition in previous turn didn't show 'watchAllEmployees'.
// It showed 'getEmployeesByClient' and 'watchEmployeesByClient'.
// I should probably add 'watchAllEmployees' to AppDatabase first if I want to list all employees.
// Or I can just use 'select(clientEmployees).watch()' if I had access to the table directly, but I'm using the DAO methods.
// Let's assume for now I'll add a provider that uses a custom query or I'll update AppDatabase.
// Actually, let's update AppDatabase to include watchAllEmployees. It's cleaner.
// But I can't modify AppDatabase easily without re-running build_runner which might be slow/error-prone.
// Let's see if I can access the table directly from the provider if I import tables.dart?
// The AppDatabase class has 'clientEmployees' getter for the table.
// So I can do `db.select(db.clientEmployees).watch()`.

final allEmployeesProvider = StreamProvider<List<ClientEmployee>>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return db.select(db.clientEmployees).watch();
});

final filteredEmployeesProvider = Provider.family<AsyncValue<List<ClientEmployee>>, String>((ref, query) {
  final employeesAsync = ref.watch(allEmployeesProvider);
  
  return employeesAsync.whenData((employees) {
    if (query.isEmpty) return employees;
    return employees.where((e) => 
      e.name.toLowerCase().contains(query.toLowerCase()) ||
      e.empRole.toLowerCase().contains(query.toLowerCase())
    ).toList();
  });
});

class EmployeeController extends Notifier<AsyncValue<void>> {
  late final AppDatabase _db;

  @override
  AsyncValue<void> build() {
    _db = ref.watch(appDatabaseProvider);
    return const AsyncValue.data(null);
  }

  Future<void> addEmployee(ClientEmployeesCompanion employee) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await _db.insertEmployee(employee);
    });
  }

  Future<void> updateEmployee(ClientEmployee employee) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await _db.updateEmployee(employee);
    });
  }
  
  Future<void> deleteEmployee(int id) async {
     // AppDatabase doesn't have deleteEmployee yet?
     // I need to check AppDatabase again.
     // It has insert and update. No delete.
     // I can use db.delete(db.clientEmployees).delete(employee)
     state = const AsyncValue.loading();
     state = await AsyncValue.guard(() async {
       await (_db.delete(_db.clientEmployees)..where((t) => t.id.equals(id))).go();
     });
  }
}

final employeeControllerProvider = NotifierProvider<EmployeeController, AsyncValue<void>>(EmployeeController.new);
