import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../database/app_database.dart';


// Database provider
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase();
  ref.onDispose(() => database.close());
  return database;
});

// Watch all clients
final watchClientsProvider = StreamProvider<List<Client>>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return db.watchAllClients();
});

// Search clients
final searchClientsProvider = FutureProvider.family<List<Client>, String>((ref, query) {
  final db = ref.watch(appDatabaseProvider);
  return db.searchClients(query);
});
