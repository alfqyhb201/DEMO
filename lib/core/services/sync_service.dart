import 'dart:async';
import 'dart:convert';
import 'package:drift/drift.dart' as drift;
import 'package:drift/drift.dart'; // For OrderingTerm
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import '../database/app_database.dart';
import '../providers/database_provider.dart';
import 'auth_service.dart';

final syncServiceProvider = Provider<SyncService>((ref) {
  return SyncService(
    ref.watch(appDatabaseProvider),
    ref.watch(authServiceProvider),
  );
});

class SyncService {
  final AppDatabase _db;
  final AuthService _authService;
  // Use 10.0.2.2 for Android emulator to access localhost
  static const String _baseUrl = 'http://10.0.2.2:8000/api';

  Timer? _timer;
  bool _isSyncing = false;
  bool _autoSyncEnabled = true;

  SyncService(this._db, this._authService) {
    _startSyncTimer();
  }

  void _startSyncTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(minutes: 1), (timer) {
      if (_autoSyncEnabled) {
        syncPendingItems();
      }
    });
  }

  void enableAutoSync() {
    _autoSyncEnabled = true;
  }

  void disableAutoSync() {
    _autoSyncEnabled = false;
  }

  bool get isAutoSyncEnabled => _autoSyncEnabled;

  Future<void> syncPendingItems() async {
    if (_isSyncing) return;
    _isSyncing = true;

    try {
      // Get pending items from SyncQueue
      final pendingItems =
          await (_db.select(_db.syncQueue)
                ..where((tbl) => tbl.status.equals('pending'))
                ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
              .get();

      for (final item in pendingItems) {
        bool success = false;
        try {
          success = await _processSyncItem(item);
        } catch (e) {
          print('Error processing sync item ${item.id}: $e');
        }

        if (success) {
          // Mark as completed or delete
          await (_db.delete(
            _db.syncQueue,
          )..where((t) => t.id.equals(item.id))).go();
        } else {
          // Increment retry count or mark as failed
          await (_db.update(
            _db.syncQueue,
          )..where((t) => t.id.equals(item.id))).write(
            SyncQueueCompanion(
              retryCount: drift.Value(item.retryCount + 1),
              // status: drift.Value('failed'), // Optionally mark as failed after N retries
            ),
          );
        }
      }
    } finally {
      _isSyncing = false;
    }
  }

  Future<bool> _processSyncItem(SyncQueueData item) async {
    final token = await _authService.getToken();
    if (token == null) {
      print('Sync skipped: No auth token');
      return false;
    }

    final url = Uri.parse('$_baseUrl/${item.entity}');
    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
    };

    http.Response response;

    switch (item.operation) {
      case 'insert':
        // Handle file uploads before sending payload
        var payloadMap = jsonDecode(item.payload ?? '{}');
        payloadMap = await _handleFileUploads(payloadMap);
        final processedPayload = jsonEncode(payloadMap);

        response = await http.post(
          url,
          headers: headers,
          body: processedPayload,
        );
        if (response.statusCode >= 200 && response.statusCode < 300) {
          // Success! Parse ID and update local record
          try {
            final responseData = jsonDecode(response.body);
            final remoteId =
                responseData['data']['id']; // Adjusted for standard API response
            final payloadMap = jsonDecode(item.payload ?? '{}');
            final localId = payloadMap['id'];

            if (remoteId != null && localId != null) {
              await _updateLocalRemoteId(item.entity, localId, remoteId);
            }
          } catch (e) {
            print('Error updating remote ID: $e');
          }
        }
        break;
      case 'update':
        final payloadMap = jsonDecode(item.payload ?? '{}');
        final localId = payloadMap['id'];

        // We need the remote ID for the URL
        int? remoteId = await _getRemoteId(item.entity, localId);

        if (remoteId == null) {
          print(
            'Sync Error: No remote ID found for update (Local ID: $localId, Entity: ${item.entity})',
          );
          return false;
        }

        final updateUrl = Uri.parse('$_baseUrl/${item.entity}/$remoteId');
        response = await http.put(
          updateUrl,
          headers: headers,
          body: item.payload,
        );
        break;
      case 'delete':
        final payloadMap = jsonDecode(item.payload ?? '{}');
        final localId = payloadMap['id'];

        int? remoteId = await _getRemoteId(item.entity, localId);

        if (remoteId == null) {
          print(
            'Sync Error: No remote ID found for delete (Local ID: $localId)',
          );
          return true;
        }

        final deleteUrl = Uri.parse('$_baseUrl/${item.entity}/$remoteId');
        response = await http.delete(deleteUrl, headers: headers);
        break;
      default:
        print('Sync Error: Unknown operation ${item.operation}');
        return false;
    }

    print(
      'Sync Response (${item.operation} ${item.entity}): ${response.statusCode}',
    );
    if (response.statusCode >= 300) {
      print('Sync Error Body: ${response.body}');
      throw Exception('Sync failed: ${response.statusCode} - ${response.body}');
    }

    return response.statusCode >= 200 && response.statusCode < 300;
  }

  Future<void> _updateLocalRemoteId(
    String entity,
    int localId,
    int remoteId,
  ) async {
    switch (entity) {
      case 'clients':
        await (_db.update(_db.clients)..where((t) => t.id.equals(localId)))
            .write(ClientsCompanion(remoteId: drift.Value(remoteId)));
        break;
      case 'client_employees':
        await (_db.update(_db.clientEmployees)
              ..where((t) => t.id.equals(localId)))
            .write(ClientEmployeesCompanion(remoteId: drift.Value(remoteId)));
        break;
      case 'branches':
        await (_db.update(_db.branches)..where((t) => t.id.equals(localId)))
            .write(BranchesCompanion(remoteId: drift.Value(remoteId)));
        break;
    }
  }

  Future<int?> _getRemoteId(String entity, int localId) async {
    switch (entity) {
      case 'clients':
        final item = await (_db.select(
          _db.clients,
        )..where((t) => t.id.equals(localId))).getSingleOrNull();
        return item?.remoteId;
      case 'client_employees':
        final item = await (_db.select(
          _db.clientEmployees,
        )..where((t) => t.id.equals(localId))).getSingleOrNull();
        return item?.remoteId;
      case 'branches':
        final item = await (_db.select(
          _db.branches,
        )..where((t) => t.id.equals(localId))).getSingleOrNull();
        return item?.remoteId;
    }
    return null;
  }

  // Helper to queue an item
  Future<void> queueOperation(
    String entity,
    String operation,
    Map<String, dynamic> data,
  ) async {
    await _db
        .into(_db.syncQueue)
        .insert(
          SyncQueueCompanion.insert(
            id: DateTime.now().millisecondsSinceEpoch
                .toString(), // Simple ID generation
            entity: entity,
            operation: operation,
            payload: drift.Value(jsonEncode(data)),
            status: drift.Value('pending'),
          ),
        );

    // Trigger sync immediately if auto-sync is on
    if (_autoSyncEnabled) {
      syncPendingItems();
    }
  }

  Future<void> syncAll() async {
    await pullClients();
    await pullBranches();
    await pullCities();
    await pullClassifications();
    await pullClientEmployees();
    await syncPendingItems();
  }

  // Pull clients from server
  Future<void> pullClients() async {
    await _pullEntity('clients', (item) async {
      final remoteId = item['id'];
      if (remoteId == null) return;

      final existing = await (_db.select(
        _db.clients,
      )..where((t) => t.remoteId.equals(remoteId))).getSingleOrNull();

      final companion = ClientsCompanion(
        remoteId: drift.Value(remoteId),
        name: drift.Value(item['name'] ?? ''),
        phone: drift.Value(
          item['phone'] is List
              ? item['phone']
              : (item['phone'] != null ? [item['phone']] : null),
        ),
        email: drift.Value(item['email']),
        category: drift.Value(item['category']),
        province: drift.Value(item['province']),
        district: drift.Value(item['district']),
        address: drift.Value(item['address']),
        gpsLocation: drift.Value(item['gps_location']),
        importance: drift.Value(item['importance']),
        isAgent: drift.Value(item['is_agent'] == 1 || item['is_agent'] == true),
        loyaltyLevel: drift.Value(item['loyalty_level']),
        notes: drift.Value(item['notes']),
      );

      if (existing != null) {
        await (_db.update(
          _db.clients,
        )..where((t) => t.remoteId.equals(remoteId))).write(companion);
      } else {
        await _db.into(_db.clients).insert(companion);
      }
    });
  }

  Future<void> pullBranches() async {
    await _pullEntity('branches', (item) async {
      final remoteId = item['id'];
      if (remoteId == null) return;

      final existing = await (_db.select(
        _db.branches,
      )..where((t) => t.remoteId.equals(remoteId))).getSingleOrNull();

      final companion = BranchesCompanion(
        remoteId: drift.Value(remoteId),
        name: drift.Value(item['name'] ?? ''),
        address: drift.Value(item['address']),
        phone: drift.Value(item['phone']),
        managerName: drift.Value(item['manager_name']),
      );

      if (existing != null) {
        await (_db.update(
          _db.branches,
        )..where((t) => t.remoteId.equals(remoteId))).write(companion);
      } else {
        await _db.into(_db.branches).insert(companion);
      }
    });
  }

  Future<void> pullCities() async {
    await _pullEntity('cities', (item) async {
      final remoteId = item['id'];
      if (remoteId == null) return;

      final existing = await (_db.select(
        _db.cities,
      )..where((t) => t.remoteId.equals(remoteId))).getSingleOrNull();

      final companion = CitiesCompanion(
        remoteId: drift.Value(remoteId),
        name: drift.Value(item['name'] ?? ''),
        governorate: drift.Value(item['governorate']),
      );

      if (existing != null) {
        await (_db.update(
          _db.cities,
        )..where((t) => t.remoteId.equals(remoteId))).write(companion);
      } else {
        await _db.into(_db.cities).insert(companion);
      }
    });
  }

  Future<void> pullClassifications() async {
    await _pullEntity('classifications', (item) async {
      final remoteId = item['id'];
      if (remoteId == null) return;

      final existing = await (_db.select(
        _db.classifications,
      )..where((t) => t.remoteId.equals(remoteId))).getSingleOrNull();

      final companion = ClassificationsCompanion(
        remoteId: drift.Value(remoteId),
        name: drift.Value(item['name'] ?? ''),
        type: drift.Value(item['type']),
      );

      if (existing != null) {
        await (_db.update(
          _db.classifications,
        )..where((t) => t.remoteId.equals(remoteId))).write(companion);
      } else {
        await _db.into(_db.classifications).insert(companion);
      }
    });
  }

  Future<void> pullClientEmployees() async {
    await _pullEntity('client_employees', (item) async {
      final remoteId = item['id'];
      if (remoteId == null) return;

      final existing = await (_db.select(
        _db.clientEmployees,
      )..where((t) => t.remoteId.equals(remoteId))).getSingleOrNull();

      final companion = ClientEmployeesCompanion(
        remoteId: drift.Value(remoteId),
        clientId: drift.Value(
          item['client_id'] ?? 0,
        ), // Ensure client_id is handled
        name: drift.Value(item['name'] ?? ''),
        phone: drift.Value(item['phone']),
        role: drift.Value(item['role']),
        isDecisionMaker: drift.Value(
          item['is_decision_maker'] == 1 || item['is_decision_maker'] == true,
        ),
        notes: drift.Value(item['notes']),
      );

      if (existing != null) {
        await (_db.update(
          _db.clientEmployees,
        )..where((t) => t.remoteId.equals(remoteId))).write(companion);
      } else {
        await _db.into(_db.clientEmployees).insert(companion);
      }
    });
  }

  Future<void> _pullEntity(
    String entity,
    Future<void> Function(Map<String, dynamic>) upsert,
  ) async {
    try {
      final token = await _authService.getToken();
      if (token == null) {
        print('Pull $entity skipped: No auth token');
        return;
      }

      final url = Uri.parse(
        '$_baseUrl/sync/pull',
      ); // Use the generic pull endpoint
      final response = await http.get(
        url.replace(
          queryParameters: {'entities[]': entity},
        ), // Pass entity as array
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        final List<dynamic> data = responseData['data'][entity] ?? [];

        for (final item in data) {
          await upsert(item);
        }
        print('Pull $entity successful: ${data.length} items synced.');
      } else {
        print('Pull $entity failed: ${response.statusCode}');
      }
    } catch (e) {
      print('Pull $entity error: $e');
    }
  }

  Future<Map<String, dynamic>> _handleFileUploads(
    Map<String, dynamic> payload,
  ) async {
    final newPayload = Map<String, dynamic>.from(payload);

    // Check profile_image
    if (newPayload.containsKey('profile_image') &&
        newPayload['profile_image'] != null) {
      final path = newPayload['profile_image'] as String;
      if (path.isNotEmpty && !path.startsWith('http')) {
        final serverPath = await _uploadFile(path);
        if (serverPath != null) {
          newPayload['profile_image'] = serverPath;
        }
      }
    }

    // Check images list
    if (newPayload.containsKey('images') && newPayload['images'] != null) {
      final images = newPayload['images'];
      if (images is List) {
        final newImages = <String>[];
        for (final img in images) {
          final path = img as String;
          if (path.isNotEmpty && !path.startsWith('http')) {
            final serverPath = await _uploadFile(path);
            if (serverPath != null) {
              newImages.add(serverPath);
            } else {
              newImages.add(path); // Keep original if upload fails?
            }
          } else {
            newImages.add(path);
          }
        }
        newPayload['images'] = newImages;
      }
    }

    return newPayload;
  }

  Future<String?> _uploadFile(String localPath) async {
    try {
      final token = await _authService.getToken();
      if (token == null) return null;

      final uri = Uri.parse('$_baseUrl/upload');
      final request = http.MultipartRequest('POST', uri);
      request.headers['Authorization'] = 'Bearer $token';
      request.headers['Accept'] = 'application/json';

      request.files.add(await http.MultipartFile.fromPath('file', localPath));

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['path']; // Server returns relative path
      } else {
        print('Upload failed: ${response.statusCode} - ${response.body}');
        return null;
      }
    } catch (e) {
      print('Upload error: $e');
      return null;
    }
  }
}
