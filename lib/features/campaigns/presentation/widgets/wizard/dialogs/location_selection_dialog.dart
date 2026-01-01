import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../../core/constants/app_colors.dart';
import '../../../../../../core/services/location_service.dart';
import '../components/premium_components.dart';

class LocationSelectionDialog extends ConsumerStatefulWidget {
  final Function(String) onSelect;

  const LocationSelectionDialog({super.key, required this.onSelect});

  @override
  ConsumerState<LocationSelectionDialog> createState() =>
      _LocationSelectionDialogState();
}

class _LocationSelectionDialogState
    extends ConsumerState<LocationSelectionDialog> {
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final governoratesAsync = ref.watch(governoratesProvider);

    return PremiumDialog(
      title: 'اختر الموقع',
      content: SizedBox(
        width: double.maxFinite,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            PremiumTextField(
              label: 'بحث عن محافظة...',
              icon: Icons.search,
              onChanged: (val) => setState(() => _searchQuery = val),
            ),
            const SizedBox(height: 24),
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 400),
              child: governoratesAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (err, stack) => Center(child: Text('خطأ: $err')),
                data: (governorates) {
                  final filteredLocations = governorates.where((gov) {
                    return gov.nameAr.contains(_searchQuery) ||
                        gov.nameEn.toLowerCase().contains(
                          _searchQuery.toLowerCase(),
                        );
                  }).toList();

                  if (filteredLocations.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.location_off,
                            size: 48,
                            color: Colors.grey.shade300,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'لا توجد نتائج',
                            style: TextStyle(color: Colors.grey.shade500),
                          ),
                        ],
                      ),
                    );
                  }

                  return ListView.separated(
                    shrinkWrap: true,
                    itemCount: filteredLocations.length,
                    separatorBuilder: (context, index) =>
                        Divider(color: Colors.grey.shade100, height: 1),
                    itemBuilder: (context, index) {
                      final gov = filteredLocations[index];
                      return ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        title: Text(
                          gov.nameAr,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        subtitle: Text(
                          gov.nameEn,
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 12,
                          ),
                        ),
                        leading: Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: AppColors.jabaliBlue.withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.location_on,
                            size: 24,
                            color: AppColors.jabaliBlue,
                          ),
                        ),
                        onTap: () {
                          widget.onSelect(gov.nameAr);
                          Navigator.pop(context);
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      actions: [
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
        ),
      ],
    );
  }
}
