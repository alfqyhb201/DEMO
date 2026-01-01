import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart';
import '../database/app_database.dart';
import '../services/sync_service.dart';
import 'database_provider.dart';

// Provider to watch all clients
final clientsProvider = StreamProvider<List<Client>>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return db.select(db.clients).watch();
});

// Provider to watch a single client
final clientProvider = StreamProvider.family<Client, int>((ref, id) {
  final db = ref.watch(appDatabaseProvider);
  return db
      .select(db.clients)
      .watch()
      .map((clients) => clients.firstWhere((c) => c.id == id));
});

// Provider to filter clients
final filteredClientsProvider =
    Provider.family<AsyncValue<List<Client>>, ClientFilter>((ref, filter) {
      final clientsAsync = ref.watch(clientsProvider);

      return clientsAsync.whenData((clients) {
        var filtered = clients;

        // Filter by query
        if (filter.query.isNotEmpty) {
          filtered = filtered
              .where(
                (c) =>
                    c.name.toLowerCase().contains(filter.query.toLowerCase()) ||
                    (c.address?.toLowerCase().contains(
                          filter.query.toLowerCase(),
                        ) ??
                        false),
              )
              .toList();
        }

        // Filter by category (formerly classification)
        if (filter.category != 'الكل') {
          filtered = filtered
              .where((c) => c.category == filter.category)
              .toList();
        }

        return filtered;
      });
    });

class ClientFilter {
  final String query;
  final String category;

  ClientFilter({this.query = '', this.category = 'الكل'});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ClientFilter &&
          runtimeType == other.runtimeType &&
          query == other.query &&
          category == other.category;

  @override
  int get hashCode => query.hashCode ^ category.hashCode;
}

// Controller for client operations
class ClientController extends Notifier<AsyncValue<void>> {
  late final AppDatabase _db;
  late final SyncService _syncService;

  @override
  AsyncValue<void> build() {
    _db = ref.watch(appDatabaseProvider);
    _syncService = ref.watch(syncServiceProvider);
    return const AsyncValue.data(null);
  }

  Future<void> addClient(
    ClientsCompanion client, {
    String? taskId,
    String? campaignId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      // 1. Insert into local DB
      final id = await _db.insertClient(client);

      // 2. Queue for sync
      // We need to convert Companion to JSON-able map.
      // This is a bit manual with Drift Companions.
      final data = {
        'id': id, // Local ID
        'task_id': taskId,
        'campaign_id': campaignId,
        'name': client.name.value,
        'phone': client.phone.value, // Will be List<String>
        'email': client.email.value,
        'category': client.category.value,
        'province': client.province.value,
        'district': client.district.value,
        'address': client.address.value,
        'gps_location': client.gpsLocation.value,
        'importance': client.importance.value,
        'is_agent': client.isAgent.value,
        'loyalty_level': client.loyaltyLevel.value,
        'notes': client.notes.value,
        'images': client.images.value,
        'images_inside': client.imagesInside.value,
        'images_outside': client.imagesOutside.value,
        'profile_image': client.profileImage.value,
        'last_visit': client.lastVisit.value?.toIso8601String(),
        // New Comprehensive Fields
        'shop_name': client.shopName.value,
        'shop_phones': client.shopPhones.value,
        'owner_name': client.ownerName.value,
        'owner_phones': client.ownerPhones.value,
        'shop_size': client.shopSize.value,
        'technician_count': client.technicianCount.value,
        'cooperation_level': client.cooperationLevel.value,
        'has_bias': client.hasBias.value,
        'bias_company_name': client.biasCompanyName.value,
        'main_supplier_name': client.mainSupplierName.value,
        'supplier_satisfaction_rating': client.supplierSatisfactionRating.value,
        'competitor_goods_availability':
            client.competitorGoodsAvailability.value,
        'aljabali_goods_availability': client.aljabaliGoodsAvailability.value,
        'best_selling_item_aljabali': client.bestSellingItemAljabali.value,
        'best_selling_item_competitors':
            client.bestSellingItemCompetitors.value,
        'quantity_sold': client.quantitySold.value,
        'positive_feedback': client.positiveFeedback.value,
        'negative_feedback': client.negativeFeedback.value,
        'consumer_complaints': client.consumerComplaints.value,
        'suggestions_new_parts': client.suggestionsNewParts.value,
        'suggestions_meters': client.suggestionsMeters.value,
        'suggestions_unavailable': client.suggestionsUnavailable.value,
        'suggestions_improvement': client.suggestionsImprovement.value,
        'workshop_type': client.workshopType.value,
        'installed_spare_parts_types': client.installedSparePartsTypes.value,
        'most_requested_parts': client.mostRequestedParts.value,
        'technical_notes': client.technicalNotes.value,
        'has_flange_oils': client.hasFlangeOils.value,
        'most_used_oil_type': client.mostUsedOilType.value,
        'oil_usage_reason': client.oilUsageReason.value,
        'oil_sales_increase_requirements':
            client.oilSalesIncreaseRequirements.value,
        'opinion_aljabali_oils': client.opinionAljabaliOils.value,
        'opinion_competitor_oils': client.opinionCompetitorOils.value,
      };

      await _syncService.queueOperation('clients', 'insert', data);

      // 3. Update Local Task if taskId is present
      if (taskId != null) {
        final taskExists = await (_db.select(
          _db.tasks,
        )..where((t) => t.id.equals(taskId))).getSingleOrNull();

        if (taskExists != null) {
          // Only update if not already done (Primary Completion)
          if (taskExists.status != 'done') {
            await (_db.update(
              _db.tasks,
            )..where((t) => t.id.equals(taskId))).write(
              const TasksCompanion(
                status: Value('done'),
                progressPercentage: Value(100),
                syncStatus: Value('pending'),
              ),
            );
          }
          // If already done, it's a Bonus Achievement.
          // We don't need to change task status locally,
          // but we still want to update campaign progress if needed (e.g. if we track bonus count later).
          // For now, we proceed to update campaign progress logic which recalculates based on 'done' tasks.

          // 4. Update Local Campaign Progress if campaignId is present
          if (campaignId != null) {
            final cId = int.tryParse(campaignId) ?? 0;
            if (cId > 0) {
              // Get all tasks for this campaign
              final campaignTasks = await (_db.select(
                _db.tasks,
              )..where((t) => t.campaignId.equals(cId))).get();

              if (campaignTasks.isNotEmpty) {
                final totalTasks = campaignTasks.length;
                final completedTasks = campaignTasks
                    .where((t) => t.status == 'done')
                    .length;

                // Calculate new progress
                final progress = (completedTasks / totalTasks * 100).round();

                // Update Campaign
                await (_db.update(_db.campaigns)
                      ..where((c) => c.id.equals(cId)))
                    .write(CampaignsCompanion(progress: Value(progress)));
              }
            }
          }
        }
      }
    });
  }

  Future<void> updateClient(ClientsCompanion client) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      // 1. Update local DB
      await _db.updateClient(client);

      // 2. Queue for sync
      // Convert Companion to JSON
      final data = {
        'id': client.id.value,
        'name': client.name.value,
        'phone': client.phone.value,
        'email': client.email.value,
        'category': client.category.value,
        'province': client.province.value,
        'district': client.district.value,
        'address': client.address.value,
        'gps_location': client.gpsLocation.value,
        'importance': client.importance.value,
        'is_agent': client.isAgent.value,
        'loyalty_level': client.loyaltyLevel.value,
        'notes': client.notes.value,
        'images': client.images.value,
        'images_inside': client.imagesInside.value,
        'images_outside': client.imagesOutside.value,
        'profile_image': client.profileImage.value,
        'last_visit': client.lastVisit.value?.toIso8601String(),
        // New Comprehensive Fields
        'shop_name': client.shopName.value,
        'shop_phones': client.shopPhones.value,
        'owner_name': client.ownerName.value,
        'owner_phones': client.ownerPhones.value,
        'shop_size': client.shopSize.value,
        'technician_count': client.technicianCount.value,
        'cooperation_level': client.cooperationLevel.value,
        'has_bias': client.hasBias.value,
        'bias_company_name': client.biasCompanyName.value,
        'main_supplier_name': client.mainSupplierName.value,
        'supplier_satisfaction_rating': client.supplierSatisfactionRating.value,
        'competitor_goods_availability':
            client.competitorGoodsAvailability.value,
        'aljabali_goods_availability': client.aljabaliGoodsAvailability.value,
        'best_selling_item_aljabali': client.bestSellingItemAljabali.value,
        'best_selling_item_competitors':
            client.bestSellingItemCompetitors.value,
        'quantity_sold': client.quantitySold.value,
        'positive_feedback': client.positiveFeedback.value,
        'negative_feedback': client.negativeFeedback.value,
        'consumer_complaints': client.consumerComplaints.value,
        'suggestions_new_parts': client.suggestionsNewParts.value,
        'suggestions_meters': client.suggestionsMeters.value,
        'suggestions_unavailable': client.suggestionsUnavailable.value,
        'suggestions_improvement': client.suggestionsImprovement.value,
        'workshop_type': client.workshopType.value,
        'installed_spare_parts_types': client.installedSparePartsTypes.value,
        'most_requested_parts': client.mostRequestedParts.value,
        'technical_notes': client.technicalNotes.value,
        'has_flange_oils': client.hasFlangeOils.value,
        'most_used_oil_type': client.mostUsedOilType.value,
        'oil_usage_reason': client.oilUsageReason.value,
        'oil_sales_increase_requirements':
            client.oilSalesIncreaseRequirements.value,
        'opinion_aljabali_oils': client.opinionAljabaliOils.value,
        'opinion_competitor_oils': client.opinionCompetitorOils.value,
      };

      await _syncService.queueOperation('clients', 'update', data);
    });
  }

  Future<void> deleteClient(int id) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await _db.deleteClient(id);

      await _syncService.queueOperation('clients', 'delete', {'id': id});
    });
  }
}

final clientControllerProvider =
    NotifierProvider<ClientController, AsyncValue<void>>(ClientController.new);

// --- Client Employees Providers ---

final clientEmployeesProvider =
    StreamProvider.family<List<ClientEmployee>, int>((ref, clientId) {
      final db = ref.watch(appDatabaseProvider);
      return (db.select(
        db.clientEmployees,
      )..where((e) => e.clientId.equals(clientId))).watch();
    });

class EmployeeWithClient {
  final ClientEmployee employee;
  final Client? client;
  final Client? previousClient;

  EmployeeWithClient({
    required this.employee,
    this.client,
    this.previousClient,
  });
}

final allEmployeesProvider = StreamProvider<List<EmployeeWithClient>>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return db.select(db.clientEmployees).watch().asyncMap((employees) async {
    final clients = await db.select(db.clients).get();
    return employees.map((employee) {
      final client = clients.cast<Client?>().firstWhere(
        (c) => c?.id == employee.clientId,
        orElse: () => null,
      );
      final previousClient = clients.cast<Client?>().firstWhere(
        (c) => c?.id == employee.previousClientId,
        orElse: () => null,
      );
      return EmployeeWithClient(
        employee: employee,
        client: client,
        previousClient: previousClient,
      );
    }).toList();
  });
});

class ClientEmployeesController extends Notifier<AsyncValue<void>> {
  late final AppDatabase _db;
  late final SyncService _syncService;

  @override
  AsyncValue<void> build() {
    _db = ref.watch(appDatabaseProvider);
    _syncService = ref.watch(syncServiceProvider);
    return const AsyncValue.data(null);
  }

  Future<void> addEmployee(ClientEmployeesCompanion employee) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final id = await _db.insertClientEmployee(employee);

      // Queue for sync
      final data = {
        'id': id,
        'client_id': employee.clientId.value,
        'name': employee.name.value,
        'phone': employee.phone.value,
        'role': employee.role.value,
        'is_decision_maker': employee.isDecisionMaker.value,
        'notes': employee.notes.value,
      };

      await _syncService.queueOperation('client_employees', 'insert', data);
    });
  }

  Future<void> updateEmployee(ClientEmployeesCompanion employee) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      // Fetch existing to check for client change
      final existing = await (_db.select(
        _db.clientEmployees,
      )..where((e) => e.id.equals(employee.id.value))).getSingle();

      var finalEmployee = employee;

      if (employee.clientId.present &&
          employee.clientId.value != existing.clientId) {
        // Client changed, update previousClientId
        finalEmployee = employee.copyWith(
          previousClientId: Value(existing.clientId),
        );
      }

      await (_db.update(
        _db.clientEmployees,
      )..where((e) => e.id.equals(employee.id.value))).write(finalEmployee);

      // Queue for sync
      final data = {
        'id': employee.id.value,
        'client_id': employee.clientId.value,
        'name': employee.name.value,
        'phone': employee.phone.value,
        'role': employee.role.value,
        'is_decision_maker': employee.isDecisionMaker.value,
        'notes': employee.notes.value,
      };

      await _syncService.queueOperation('client_employees', 'update', data);
    });
  }

  Future<void> deleteEmployee(int id) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      // Get remote ID before deleting
      final employee = await (_db.select(
        _db.clientEmployees,
      )..where((e) => e.id.equals(id))).getSingleOrNull();
      final remoteId = employee?.remoteId;

      await (_db.delete(
        _db.clientEmployees,
      )..where((e) => e.id.equals(id))).go();

      await _syncService.queueOperation('client_employees', 'delete', {
        'id': id,
        'remote_id': remoteId,
      });
    });
  }
}

final clientEmployeesControllerProvider =
    NotifierProvider<ClientEmployeesController, AsyncValue<void>>(
      ClientEmployeesController.new,
    );
