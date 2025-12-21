import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' as drift;
import '../../../core/database/app_database.dart';
import '../../../core/providers/database_provider.dart';
import '../../../core/services/auth_service.dart';
import '../../../core/services/sync_service.dart';

class ClientDistributionDialog extends ConsumerStatefulWidget {
  final int clientId;
  final String clientName;

  const ClientDistributionDialog({
    super.key,
    required this.clientId,
    required this.clientName,
  });

  @override
  ConsumerState<ClientDistributionDialog> createState() =>
      _ClientDistributionDialogState();
}

class _ClientDistributionDialogState
    extends ConsumerState<ClientDistributionDialog> {
  final _formKey = GlobalKey<FormState>();
  InventoryAssignment? _selectedAssignment;
  // InventoryAssignment? _selectedAssignment;
  final _quantityController = TextEditingController();
  final _notesController = TextEditingController();

  List<InventoryAssignment> _assignments = [];
  Map<int, Item> _items = {};
  bool _isLoading = true;
  bool _isSubmitting = false;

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
      final assignments = await db.getMyAssignments(user['id']);
      // Filter out assignments with 0 quantity
      final availableAssignments = assignments
          .where((a) => a.quantity > 0)
          .toList();

      final itemIds = availableAssignments.map((a) => a.itemId).toSet();
      final allItems = await db.getAllItems();
      final itemsMap = {
        for (var item in allItems)
          if (itemIds.contains(item.id)) item.id: item,
      };

      if (mounted) {
        setState(() {
          _assignments = availableAssignments;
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

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedAssignment == null) return;

    setState(() {
      _isSubmitting = true;
    });

    try {
      final db = ref.read(appDatabaseProvider);
      final syncService = ref.read(syncServiceProvider);
      final userData = ref.read(currentUserProvider);
      final user = userData?['user'];

      if (user == null) throw Exception('User not logged in');

      final quantity = int.parse(_quantityController.text);

      // 1. Insert Distribution Record
      final distCompanion = InventoryDistributionsCompanion(
        marketerId: drift.Value(user['id']),
        clientId: drift.Value(widget.clientId),
        itemId: drift.Value(_selectedAssignment!.itemId),
        quantity: drift.Value(quantity),
        distributedAt: drift.Value(DateTime.now()),
        notes: drift.Value(_notesController.text),
      );

      await db.insertDistribution(distCompanion);

      // 2. Decrement Local Inventory
      final newQuantity = _selectedAssignment!.quantity - quantity;
      await (db.update(
        db.inventoryAssignments,
      )..where((t) => t.id.equals(_selectedAssignment!.id))).write(
        InventoryAssignmentsCompanion(quantity: drift.Value(newQuantity)),
      );

      // 3. Queue for Sync
      await syncService.queueOperation('inventory_distributions', 'insert', {
        'marketer_id': user['id'],
        'client_id': widget.clientId,
        'item_id': _selectedAssignment!.itemId,
        'quantity': quantity,
        'distributed_at': DateTime.now().toIso8601String(),
        'notes': _notesController.text,
      });

      if (mounted) {
        Navigator.of(context).pop(true); // Return true on success
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('تم صرف الهدية بنجاح')));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('حدث خطأ: $e')));
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('صرف هدية لـ ${widget.clientName}'),
      content: _isLoading
          ? const SizedBox(
              height: 100,
              child: Center(child: CircularProgressIndicator()),
            )
          : _assignments.isEmpty
          ? const Text('لا توجد هدايا متوفرة في عهدتك')
          : Form(
              key: _formKey,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    DropdownButtonFormField<InventoryAssignment>(
                      decoration: const InputDecoration(
                        labelText: 'اختر الهدية',
                      ),
                      value: _selectedAssignment,
                      items: _assignments.map((assignment) {
                        final item = _items[assignment.itemId];
                        return DropdownMenuItem(
                          value: assignment,
                          child: Text(
                            '${item?.name ?? "Unknown"} (متوفر: ${assignment.quantity})',
                          ),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedAssignment = value;
                        });
                      },
                      validator: (value) =>
                          value == null ? 'يرجى اختيار الهدية' : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _quantityController,
                      decoration: const InputDecoration(labelText: 'الكمية'),
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty)
                          return 'يرجى إدخال الكمية';
                        final qty = int.tryParse(value);
                        if (qty == null || qty <= 0) return 'كمية غير صحيحة';
                        if (_selectedAssignment != null &&
                            qty > _selectedAssignment!.quantity) {
                          return 'الكمية أكبر من المتوفر';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _notesController,
                      decoration: const InputDecoration(
                        labelText: 'ملاحظات (اختياري)',
                      ),
                      maxLines: 2,
                    ),
                  ],
                ),
              ),
            ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('إلغاء'),
        ),
        if (_assignments.isNotEmpty)
          ElevatedButton(
            onPressed: _isSubmitting ? null : _submit,
            child: _isSubmitting
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('صرف'),
          ),
      ],
    );
  }
}
