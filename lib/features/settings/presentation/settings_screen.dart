import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/providers/database_provider.dart';
import '../../../../core/utils/dummy_data_seeder.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _darkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الإعدادات')),
      body: ListView(
        children: [
          _buildSectionHeader('عام'),
          SwitchListTile(
            title: const Text('الإشعارات'),
            subtitle: const Text('تلقي إشعارات بالمهام والرسائل الجديدة'),
            value: _notificationsEnabled,
            onChanged: (val) => setState(() => _notificationsEnabled = val),
            activeTrackColor: AppColors.primary,
          ),
          SwitchListTile(
            title: const Text('الوضع الليلي'),
            subtitle: const Text('تغيير مظهر التطبيق إلى الداكن'),
            value: _darkMode,
            onChanged: (val) => setState(() => _darkMode = val),
            activeTrackColor: AppColors.primary,
          ),
          const ListTile(
            title: Text('اللغة'),
            subtitle: Text('العربية'),
            trailing: Icon(Icons.arrow_forward_ios, size: 16),
          ),
          _buildSectionHeader('الحساب'),
          ListTile(
            title: const Text('تغيير كلمة المرور'),
            leading: const Icon(Icons.lock_outline),
            onTap: () {},
          ),
          ListTile(
            title: const Text('تحديث البيانات'),
            leading: const Icon(Icons.person_outline),
            onTap: () {},
          ),
          _buildSectionHeader('حول'),
          const ListTile(
            title: Text('نسخة التطبيق'),
            subtitle: Text('1.0.0'),
          ),
          ListTile(
            title: const Text('سياسة الخصوصية'),
            onTap: () {},
          ),
          _buildSectionHeader('المطورين'),
          ListTile(
            title: const Text('توليد بيانات تجريبية'),
            subtitle: const Text('إضافة حملات ومهام وعملاء للاختبار'),
            leading: const Icon(Icons.dataset, color: AppColors.jabaliGold),
            onTap: () async {
              final db = ref.read(appDatabaseProvider);
              final seeder = DummyDataSeeder(db);
              await seeder.seed();
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('تم توليد البيانات التجريبية بنجاح')),
                );
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Text(
        title,
        style: const TextStyle(
          color: AppColors.primary,
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
      ),
    );
  }
}
