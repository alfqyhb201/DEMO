import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('التقارير والإحصائيات')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildPerformanceSummary(),
            const SizedBox(height: 24),
            const Text(
              'الأداء الأسبوعي',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildWeeklyChart(),
            const SizedBox(height: 24),
            const Text(
              'إحصائيات العملاء',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildCustomerStats(),
          ],
        ),
      ),
    );
  }

  Widget _buildPerformanceSummary() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'ملخص الأداء الشهري',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: _buildStatItem('الزيارات', '45', Icons.location_on, AppColors.jabaliBlue),
                ),
                Expanded(
                  child: _buildStatItem('العملاء الجدد', '12', Icons.person_add, AppColors.success),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildStatItem('التقارير', '38', Icons.description, AppColors.warning),
                ),
                Expanded(
                  child: _buildStatItem('نسبة الإنجاز', '84%', Icons.trending_up, AppColors.jabaliRed),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 32),
        const SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ],
    );
  }

  Widget _buildWeeklyChart() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _buildBar('السبت', 8, 10),
                _buildBar('الأحد', 6, 10),
                _buildBar('الإثنين', 9, 10),
                _buildBar('الثلاثاء', 7, 10),
                _buildBar('الأربعاء', 10, 10),
                _buildBar('الخميس', 5, 10),
                _buildBar('الجمعة', 0, 10),
              ],
            ),
            const SizedBox(height: 16),
            const Text(
              'عدد الزيارات اليومية',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBar(String day, int value, int max) {
    final height = (value / max) * 100.0;
    return Column(
      children: [
        Container(
          width: 30,
          height: 100,
          alignment: Alignment.bottomCenter,
          child: Container(
            width: 30,
            height: height,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [AppColors.jabaliBlue.withValues(alpha: 0.7), AppColors.jabaliBlue],
              ),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          day,
          style: const TextStyle(fontSize: 10),
        ),
      ],
    );
  }

  Widget _buildCustomerStats() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildCustomerStatRow('سوبر ماركت', 15, AppColors.jabaliBlue),
            const SizedBox(height: 12),
            _buildCustomerStatRow('صيدلية', 8, AppColors.success),
            const SizedBox(height: 12),
            _buildCustomerStatRow('مطعم', 12, AppColors.warning),
            const SizedBox(height: 12),
            _buildCustomerStatRow('بقالة', 20, AppColors.jabaliRed),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomerStatRow(String type, int count, Color color) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: Text(type, style: const TextStyle(fontWeight: FontWeight.w500)),
        ),
        Expanded(
          flex: 5,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: count / 25,
              backgroundColor: Colors.grey.shade200,
              valueColor: AlwaysStoppedAnimation<Color>(color),
              minHeight: 8,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Text(
          count.toString(),
          style: TextStyle(fontWeight: FontWeight.bold, color: color),
        ),
      ],
    );
  }
}
