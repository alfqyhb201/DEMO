import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/providers/database_provider.dart';
import '../../../core/database/app_database.dart';
import '../../../core/services/auth_service.dart';

class MarketerHistoryScreen extends ConsumerStatefulWidget {
  const MarketerHistoryScreen({super.key});

  @override
  ConsumerState<MarketerHistoryScreen> createState() =>
      _MarketerHistoryScreenState();
}

class _MarketerHistoryScreenState extends ConsumerState<MarketerHistoryScreen> {
  List<Map<String, dynamic>> _history = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    final db = ref.read(appDatabaseProvider);
    final userData = ref.read(currentUserProvider);
    final user = userData?['user'];

    if (user != null) {
      final userId = user['id'];

      // 1. Get Assignments (Received from Admin)
      final assignments = await db.getMyAssignments(userId);
      // We need to know WHEN they were assigned.
      // The `InventoryAssignment` table has `created_at`?
      // Drift definition: DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
      // Yes.

      // 2. Get Distributions (Given to Clients)
      final distributions = await (db.select(
        db.inventoryDistributions,
      )..where((t) => t.marketerId.equals(userId))).get();

      // 3. Get Items to map names
      final items = await db.getAllItems();
      final itemMap = {for (var i in items) i.id: i};

      // 4. Get Clients to map names (for distributions)
      final clients = await db.getAllClients();
      final clientMap = {for (var c in clients) c.id: c};

      final List<Map<String, dynamic>> combined = [];

      for (var a in assignments) {
        combined.add({
          'type': 'in', // Received
          'date': a.createdAt ?? DateTime.now(), // Fallback
          'item': itemMap[a.itemId]?.name ?? 'Unknown',
          'quantity': a.quantity, // This is CURRENT quantity, not initial.
          // Ideally we track the "Movement" but locally we only have current state
          // unless we sync stock_movements.
          // For now, let's show "Current Stock" or just "Assignment" record.
          // Actually, `InventoryAssignment` is a state, not a history log.
          // BUT, `InventoryDistribution` IS a log.
          // So for "IN", we might not have the history of "When I received 50".
          // We only know "I have 50 now".
          // This is a limitation of not syncing `stock_movements`.
          // Let's show Distributions primarily, and maybe "Current Stock" in a header.
          // Wait, the user wants "What I distributed".
          // So Distributions are the most important.
        });
      }

      for (var d in distributions) {
        combined.add({
          'type': 'out', // Distributed
          'date': d.distributedAt,
          'item': itemMap[d.itemId]?.name ?? 'Unknown',
          'quantity': d.quantity,
          'client': clientMap[d.clientId]?.name ?? 'Client #${d.clientId}',
        });
      }

      // Sort by date desc
      combined.sort(
        (a, b) => (b['date'] as DateTime).compareTo(a['date'] as DateTime),
      );

      if (mounted) {
        setState(() {
          _history = combined;
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('سجل توزيعاتي'),
        backgroundColor: AppColors.jabaliBlue,
        foregroundColor: Colors.white,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _history.isEmpty
          ? const Center(child: Text('لا توجد سجلات'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _history.length,
              itemBuilder: (context, index) {
                final record = _history[index];
                final isOut = record['type'] == 'out';

                // Filter out "IN" if it's just state, or display differently
                if (!isOut)
                  return const SizedBox.shrink(); // Hide assignments for now as they are state

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.red.withValues(alpha: 0.1),
                      child: const Icon(Icons.arrow_upward, color: Colors.red),
                    ),
                    title: Text(
                      record['item'],
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      'إلى: ${record['client']}\n${DateFormat('yyyy-MM-dd HH:mm').format(record['date'])}',
                    ),
                    trailing: Text(
                      '-${record['quantity']}',
                      style: const TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
