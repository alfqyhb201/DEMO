import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/database/app_database.dart';
import '../../../core/providers/database_provider.dart';
import '../../../core/services/auth_service.dart';
import 'return_inventory_dialog.dart';

class MarketerInventoryScreen extends ConsumerStatefulWidget {
  const MarketerInventoryScreen({super.key});

  @override
  ConsumerState<MarketerInventoryScreen> createState() =>
      _MarketerInventoryScreenState();
}

class _MarketerInventoryScreenState
    extends ConsumerState<MarketerInventoryScreen> {
  List<InventoryAssignment> _assignments = [];
  Map<int, Item> _items = {};
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadInventory();
  }

  Future<void> _loadInventory() async {
    final db = ref.read(appDatabaseProvider);
    final userData = ref.read(currentUserProvider);
    final user = userData?['user'];

    if (user != null) {
      // Get assignments
      final assignments = await db.getMyAssignments(user['id']);

      // Get items for these assignments
      final itemIds = assignments.map((a) => a.itemId).toSet();
      final allItems = await db.getAllItems();
      final itemsMap = {
        for (var item in allItems)
          if (itemIds.contains(item.id)) item.id: item,
      };

      if (mounted) {
        setState(() {
          _assignments = assignments;
          _items = itemsMap;
          _isLoading = false;
        });
      }
    } else {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('المخزون الشخصي (العهد)')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _assignments.isEmpty
          ? const Center(child: Text('لا توجد عهد مسندة إليك'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _assignments.length,
              itemBuilder: (context, index) {
                final assignment = _assignments[index];
                final item = _items[assignment.itemId];

                if (item == null) return const SizedBox.shrink();

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.blue.shade100,
                      child: Icon(
                        Icons.card_giftcard,
                        color: Colors.blue.shade800,
                      ),
                    ),
                    title: Text(
                      item.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text('الرمز: ${item.code ?? "-"}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.green.shade100,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '${assignment.quantity}',
                            style: TextStyle(
                              color: Colors.green.shade800,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                          icon: const Icon(
                            Icons.keyboard_return,
                            color: Colors.orange,
                          ),
                          tooltip: 'إرجاع للمخزن',
                          onPressed: () async {
                            final result = await showDialog<bool>(
                              context: context,
                              builder: (context) => ReturnInventoryDialog(
                                assignment: assignment,
                                itemName: item.name,
                              ),
                            );

                            if (result == true) {
                              _loadInventory(); // Refresh list
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
