import 'package:flutter/material.dart';
import '../../../../../../core/constants/app_colors.dart';
import '../../../../domain/wizard_models.dart';
import '../../../notifiers/campaign_wizard_notifier.dart';
import '../components/premium_components.dart';

class TemplateSelectionDialog extends StatefulWidget {
  final List<CampaignTemplate> templates;
  final CampaignWizardNotifier notifier;

  const TemplateSelectionDialog({
    super.key,
    required this.templates,
    required this.notifier,
  });

  @override
  State<TemplateSelectionDialog> createState() =>
      _TemplateSelectionDialogState();
}

class _TemplateSelectionDialogState extends State<TemplateSelectionDialog> {
  String _searchQuery = '';
  CampaignType? _selectedType;

  @override
  Widget build(BuildContext context) {
    final filteredTemplates = widget.templates.where((t) {
      final matchesSearch =
          t.name.contains(_searchQuery) || t.description.contains(_searchQuery);
      final matchesType = _selectedType == null || t.type == _selectedType;
      return matchesSearch && matchesType;
    }).toList();

    return PremiumDialog(
      title: 'اختر قالبًا ذكيًا',
      content: SizedBox(
        width: double.maxFinite,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Search
            PremiumTextField(
              label: 'بحث عن قالب...',
              icon: Icons.search,
              onChanged: (val) => setState(() => _searchQuery = val),
            ),
            const SizedBox(height: 16),

            // Filters
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  PremiumFilterChip(
                    label: 'الكل',
                    isSelected: _selectedType == null,
                    onSelected: (_) => setState(() => _selectedType = null),
                  ),
                  const SizedBox(width: 8),
                  ...CampaignType.values.map((type) {
                    return Padding(
                      padding: const EdgeInsets.only(left: 8),
                      child: PremiumFilterChip(
                        label: _getTypeLabel(type),
                        isSelected: _selectedType == type,
                        onSelected: (selected) {
                          setState(
                            () => _selectedType = selected ? type : null,
                          );
                        },
                      ),
                    );
                  }),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // List
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 400),
              child: filteredTemplates.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.search_off,
                            size: 48,
                            color: Colors.grey.shade300,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'لا توجد قوالب مطابقة',
                            style: TextStyle(color: Colors.grey.shade500),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      shrinkWrap: true,
                      itemCount: filteredTemplates.length,
                      itemBuilder: (context, index) {
                        final template = filteredTemplates[index];
                        return _buildTemplateCard(template);
                      },
                    ),
            ),
            const SizedBox(height: 16),
            const Divider(),
            TextButton.icon(
              onPressed: () {
                // TODO: Implement Create Template Dialog
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('سيتم إضافة هذه الميزة قريباً')),
                );
              },
              icon: const Icon(Icons.add_circle_outline),
              label: const Text('إنشاء قالب جديد'),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.jabaliBlue,
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('إلغاء'),
        ),
      ],
    );
  }

  Widget _buildTemplateCard(CampaignTemplate template) {
    final isCustom = template.id.startsWith('custom_');

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            widget.notifier.loadTemplate(template);
            Navigator.pop(context);
          },
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: AppColors.jabaliBlue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      template.icon,
                      style: const TextStyle(fontSize: 24),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        template.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        template.description,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                if (isCustom)
                  IconButton(
                    icon: const Icon(
                      Icons.delete_outline,
                      color: Colors.red,
                      size: 20,
                    ),
                    onPressed: () {
                      // Confirm deletion
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text('حذف القالب'),
                          content: const Text(
                            'هل أنت متأكد من رغبتك في حذف هذا القالب؟',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text('إلغاء'),
                            ),
                            TextButton(
                              onPressed: () {
                                widget.notifier.deleteTemplate(template.id);
                                Navigator.pop(context);
                                setState(() {}); // Refresh list
                              },
                              child: const Text(
                                'حذف',
                                style: TextStyle(color: Colors.red),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  )
                else
                  const Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: Colors.grey,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _getTypeLabel(CampaignType type) {
    switch (type) {
      case CampaignType.field_marketing:
        return 'تسويق ميداني';
      case CampaignType.telemarketing:
        return 'تسويق هاتفي';
      case CampaignType.digital_marketing:
        return 'تسويق إلكتروني';
      case CampaignType.sales:
        return 'مبيعات';
      case CampaignType.advertising:
        return 'دعاية وإعلان';
    }
  }
}
