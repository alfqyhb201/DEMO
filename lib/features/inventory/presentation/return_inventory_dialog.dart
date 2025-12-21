import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' as drift;
import '../../../core/database/app_database.dart';
import '../../../core/providers/database_provider.dart';
import '../../../core/services/auth_service.dart';
import '../../../core/services/sync_service.dart';

class ReturnInventoryDialog extends ConsumerStatefulWidget {
  final InventoryAssignment assignment;
  final String itemName;

  const ReturnInventoryDialog({
    super.key,
    required this.assignment,
    required this.itemName,
  });

  @override
  ConsumerState<ReturnInventoryDialog> createState() =>
      _ReturnInventoryDialogState();
}

class _ReturnInventoryDialogState extends ConsumerState<ReturnInventoryDialog> {
  final _formKey = GlobalKey<FormState>();
  final _quantityController = TextEditingController();
  final _notesController = TextEditingController();
  bool _isSubmitting = false;

  @override
  void dispose() {
    _quantityController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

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

      // 1. Decrement Local Inventory
      final newQuantity = widget.assignment.quantity - quantity;
      await (db.update(
        db.inventoryAssignments,
      )..where((t) => t.id.equals(widget.assignment.id))).write(
        InventoryAssignmentsCompanion(quantity: drift.Value(newQuantity)),
      );

      // 2. Queue for Sync
      await syncService.queueOperation('inventory/return', 'insert', {
        'assignment_id': widget.assignment.remoteId,
        'quantity': quantity,
        'notes': _notesController.text,
      });

      if (mounted) {
        Navigator.of(context).pop(true);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('تم إرجاع العهدة بنجاح')));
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
      title: Text('إرجاع عهدة: ${widget.itemName}'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('الكمية المتوفرة: ${widget.assignment.quantity}'),
            const SizedBox(height: 16),
            TextFormField(
              controller: _quantityController,
              decoration: const InputDecoration(
                labelText: 'الكمية المراد إرجاعها',
              ),
              keyboardType: TextInputType.number,
              validator: (value) {
                if (value == null || value.isEmpty) return 'يرجى إدخال الكمية';
                final qty = int.tryParse(value);
                if (qty == null || qty <= 0) return 'كمية غير صحيحة';
                if (qty > widget.assignment.quantity) {
                  return 'الكمية أكبر من المتوفر';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _notesController,
              decoration: const InputDecoration(labelText: 'ملاحظات (اختياري)'),
              maxLines: 2,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('إلغاء'),
        ),
        ElevatedButton(
          onPressed: _isSubmitting ? null : _submit,
          child: _isSubmitting
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text('إرجاع'),
        ),
      ],
    );
  }
}
