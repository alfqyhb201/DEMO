import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../../../core/constants/app_colors.dart';
import '../../../domain/wizard_models.dart';
import '../../notifiers/campaign_wizard_notifier.dart';
import 'components/premium_components.dart';
import 'dialogs/location_selection_dialog.dart';
import 'dialogs/template_selection_dialog.dart';

class WizardStepBasicInfo extends StatefulWidget {
  final CampaignWizardNotifier notifier;
  final CampaignWizardState state;

  const WizardStepBasicInfo({
    super.key,
    required this.notifier,
    required this.state,
  });

  @override
  State<WizardStepBasicInfo> createState() => _WizardStepBasicInfoState();
}

class _WizardStepBasicInfoState extends State<WizardStepBasicInfo> {
  late TextEditingController _nameController;
  late TextEditingController _descController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.state.name);
    _descController = TextEditingController(text: widget.state.description);

    _nameController.addListener(
      () => widget.notifier.updateBasicInfo(name: _nameController.text),
    );
    _descController.addListener(
      () => widget.notifier.updateBasicInfo(description: _descController.text),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'المعلومات الأساسية',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'أدخل تفاصيل الحملة للبدء',
            style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
          ),
          const SizedBox(height: 32),

          PremiumTextField(
            controller: _nameController,
            label: 'اسم الحملة',
            icon: Icons.campaign_outlined,
          ),
          const SizedBox(height: 24),

          // Template Loading
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.jabaliBlue, Color(0xFF1E88E5)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: AppColors.jabaliBlue.withOpacity(0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.auto_awesome,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'استخدام قالب ذكي',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        '''تحميل بيانات من حملة سابقة   أو قالب جاهز''',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.white70,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: () {
                    _showTemplateSelectionDialog(context);
                  },
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppColors.jabaliBlue,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'اختيار قالب',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // Campaign Types
          const Text(
            'نوع الحملة',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 120,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
              children: [
                _buildTypeCard(
                  CampaignType.field_marketing,
                  'تسويق ميداني',
                  '🏃',
                ),
                _buildTypeCard(CampaignType.telemarketing, 'تسويق هاتفي', '📞'),
                _buildTypeCard(
                  CampaignType.digital_marketing,
                  'تسويق إلكتروني',
                  '💻',
                ),
                _buildTypeCard(CampaignType.sales, 'مبيعات', '💰'),
                _buildTypeCard(CampaignType.advertising, 'دعاية وإعلان', '📢'),
              ],
            ),
          ),
          const SizedBox(height: 24),

          Row(
            children: [
              Expanded(child: _buildDatePicker(context, true)),
              const SizedBox(width: 16),
              Expanded(child: _buildDatePicker(context, false)),
            ],
          ),
          const SizedBox(height: 24),

          PremiumTextField(
            controller: _descController,
            label: 'وصف مختصر (اختياري)',
            icon: Icons.description_outlined,
            maxLines: 3,
          ),
          const SizedBox(height: 24),

          // Location Selection (Searchable)
          InkWell(
            onTap: () => _showLocationDialog(context),
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.location_on_outlined,
                    color: AppColors.jabaliBlue,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      widget.state.location ?? 'موقع الحملة (المحافظة)',
                      style: TextStyle(
                        color: widget.state.location == null
                            ? Colors.grey.shade500
                            : Colors.black87,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTypeCard(CampaignType value, String label, String icon) {
    final isSelected = widget.state.type == value;
    return GestureDetector(
      onTap: () => widget.notifier.updateBasicInfo(type: value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 110,
        margin: const EdgeInsets.only(left: 12),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.jabaliBlue : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppColors.jabaliBlue : Colors.grey.shade200,
            width: isSelected ? 0 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppColors.jabaliBlue.withOpacity(0.4),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(icon, style: const TextStyle(fontSize: 32)),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: isSelected ? Colors.white : AppColors.textPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDatePicker(BuildContext context, bool isStart) {
    final date = isStart ? widget.state.startDate : widget.state.endDate;
    return GestureDetector(
      onTap: () async {
        final picked = await showDatePicker(
          context: context,
          initialDate: DateTime.now(),
          firstDate: DateTime.now(),
          lastDate: DateTime(2030),
        );
        if (picked != null) {
          if (isStart)
            widget.notifier.updateBasicInfo(startDate: picked);
          else
            widget.notifier.updateBasicInfo(endDate: picked);
        }
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey.shade50,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.calendar_today,
              size: 18,
              color: AppColors.jabaliBlue,
            ),
            const SizedBox(width: 8),
            Text(
              date != null
                  ? DateFormat('yyyy-MM-dd').format(date)
                  : (isStart ? 'البداية' : 'النهاية'),
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: date != null ? AppColors.textPrimary : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showLocationDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => LocationSelectionDialog(
        onSelect: (loc) {
          widget.notifier.updateBasicInfo(location: loc);
        },
      ),
    );
  }

  void _showTemplateSelectionDialog(BuildContext context) {
    // Mock Templates
    final templates = [
      CampaignTemplate(
        id: 'tpl_1',
        name: 'توزيع في صنعاء',
        description: 'خطة توزيع شاملة لمنطقة صنعاء والمناطق المجاورة',
        icon: '🚛',
        type: CampaignType.field_marketing,
        defaultObjectives: ['distribute_flyers', 'visit_current_clients'],
        defaultStartDate: DateTime.now(),
        defaultEndDate: DateTime.now().add(const Duration(days: 7)),
        defaultEmployees: [],
        defaultTasks: [
          WizardTask(
            id: 't1',
            title: 'توزيع في شارع حدة',
            description: 'توزيع بروشورات في المحلات التجارية',
            checkpoints: [
              {'title': 'توزيع 500 نسخة', 'isChecked': false},
            ],
          ),
        ],
      ),
      CampaignTemplate(
        id: 'tpl_2',
        name: 'إطلاق منتج في تعز',
        description: 'حملة ترويجية لإطلاق المنتج الجديد في محافظة تعز',
        icon: '🚀',
        type: CampaignType.field_marketing,
        defaultObjectives: ['discover_new_clients', 'measure_signage'],
        defaultStartDate: DateTime.now().add(const Duration(days: 2)),
        defaultEndDate: DateTime.now().add(const Duration(days: 10)),
        defaultEmployees: [],
        defaultTasks: [
          WizardTask(
            id: 't2',
            title: 'زيارة كبار العملاء',
            description: 'عرض المنتج الجديد على الموزعين الرئيسيين',
            checkpoints: [
              {'title': 'زيارة 10 عملاء', 'isChecked': false},
            ],
          ),
        ],
      ),
      CampaignTemplate(
        id: 'tpl_3',
        name: 'حملة رمضان - الحديدة',
        description: 'تنشيط المبيعات الموسمية في الحديدة',
        icon: '🌙',
        type: CampaignType.sales,
        defaultObjectives: ['contact_inactive', 'mass_messaging'],
        defaultStartDate: DateTime.now(),
        defaultEndDate: DateTime.now().add(const Duration(days: 30)),
        defaultEmployees: [],
        defaultTasks: [
          WizardTask(
            id: 't3',
            title: 'رسائل واتساب جماعية',
            description: 'إرسال عروض رمضان للعملاء',
            checkpoints: [
              {'title': 'إرسال 1000 رسالة', 'isChecked': false},
            ],
          ),
        ],
      ),
    ];

    showDialog(
      context: context,
      builder: (context) => TemplateSelectionDialog(
        templates: templates,
        notifier: widget.notifier,
      ),
    );
  }
}
