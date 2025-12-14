import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/app_card.dart';
import '../providers/reports_provider.dart';
import '../../../core/layout/custom_drawer.dart';

class ReportsScreen extends ConsumerStatefulWidget {
  const ReportsScreen({super.key});

  @override
  ConsumerState<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends ConsumerState<ReportsScreen> {
  String _selectedFilter = 'all'; // all, clients, agents
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final reportsAsync = ref.watch(reportsProvider);

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      drawer: const CustomDrawer(),
      body: Stack(
        children: [
          // Dark Header Background
          Container(
            height: 180,
            decoration: const BoxDecoration(
              color: AppColors.jabaliBlue,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
          ),

          Column(
            children: [
              // Custom AppBar
              SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: IconButton(
                          icon: const Icon(
                            Icons.menu_rounded,
                            color: Colors.white,
                          ),
                          onPressed: () {
                            _scaffoldKey.currentState?.openDrawer();
                          },
                        ),
                      ),
                      const Expanded(
                        child: Text(
                          'التقارير والإحصائيات',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 48), // Balance for menu icon
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Content
              Expanded(
                child: reportsAsync.when(
                  data: (data) => SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildPerformanceSummary(context, data),
                        const SizedBox(height: 24),

                        // Infographic Map Section
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'خارطة التواجد (إنفوجرافيك)',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            Icon(
                              Icons.touch_app,
                              size: 20,
                              color: Colors.grey[400],
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'اضغط على الخريطة للتكبير',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        const SizedBox(height: 16),
                        _buildInfographicMap(context, data),

                        const SizedBox(height: 24),
                        Text(
                          'الأداء الأسبوعي',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 16),
                        _buildWeeklyChart(context, data.weeklyVisits),
                        const SizedBox(height: 24),
                        Text(
                          'إحصائيات العملاء',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 16),
                        _buildCustomerStats(context, data.clientsByCategory),
                      ],
                    ),
                  ),
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (err, stack) => Center(child: Text('حدث خطأ: $err')),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPerformanceSummary(BuildContext context, ReportsData data) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'ملخص الأداء العام',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _buildStatItem(
                  context,
                  'العملاء',
                  data.totalClients.toString(),
                  Icons.people,
                  AppColors.jabaliBlue,
                ),
              ),
              Expanded(
                child: _buildStatItem(
                  context,
                  'الوكلاء',
                  data.totalAgents.toString(),
                  Icons.store,
                  Colors.purple,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildStatItem(
                  context,
                  'العملاء الجدد',
                  data.newClients.toString(),
                  Icons.person_add,
                  AppColors.success,
                ),
              ),
              Expanded(
                child: _buildStatItem(
                  context,
                  'التقارير',
                  data.totalReports.toString(),
                  Icons.description,
                  AppColors.warning,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(
    BuildContext context,
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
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
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }

  Widget _buildInfographicMap(BuildContext context, ReportsData data) {
    // Relative positions for major governorates (approximate on a map)
    final Map<String, Offset> governoratePositions = {
      'صنعاء': const Offset(0.32, 0.45),
      'عدن': const Offset(0.42, 0.82),
      'تعز': const Offset(0.28, 0.72),
      'الحديدة': const Offset(0.18, 0.50),
      'حضرموت': const Offset(0.65, 0.45),
      'مأرب': const Offset(0.42, 0.42),
      'إب': const Offset(0.32, 0.62),
      'ذمار': const Offset(0.32, 0.52),
      'عمران': const Offset(0.30, 0.38),
      'صعدة': const Offset(0.28, 0.25),
      'المهرة': const Offset(0.85, 0.40),
      'شبوة': const Offset(0.52, 0.60),
      'البيضاء': const Offset(0.40, 0.60),
      'لحج': const Offset(0.35, 0.78),
      'أبين': const Offset(0.48, 0.75),
      'حجة': const Offset(0.22, 0.35),
      'المحويت': const Offset(0.26, 0.42),
      'ريمة': const Offset(0.24, 0.52),
      'الضالع': const Offset(0.35, 0.68),
      'الجوف': const Offset(0.42, 0.28),
      'سقطرى': const Offset(0.85, 0.85),
    };

    return Column(
      children: [
        // Filters
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _buildFilterChip('الكل', 'all'),
              const SizedBox(width: 8),
              _buildFilterChip('العملاء', 'clients'),
              const SizedBox(width: 8),
              _buildFilterChip('الوكلاء', 'agents'),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Map Container
        GestureDetector(
          onTap: () => _showFullScreenMap(context, data, governoratePositions),
          child: Hero(
            tag: 'map_hero',
            child: Container(
              height: 350,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Stack(
                  children: [
                    // Background Silhouette
                    Positioned.fill(
                      child: CustomPaint(painter: YemenMapPainter()),
                    ),

                    // Render Bubbles
                    ...governoratePositions.entries.map((entry) {
                      final province = entry.key;
                      final position = entry.value;

                      int count = 0;
                      if (_selectedFilter == 'all') {
                        count =
                            (data.clientsByProvince[province] ?? 0) +
                            (data.agentsByProvince[province] ?? 0);
                      } else if (_selectedFilter == 'clients') {
                        count = data.clientsByProvince[province] ?? 0;
                      } else {
                        count = data.agentsByProvince[province] ?? 0;
                      }

                      if (count == 0) return const SizedBox.shrink();

                      return Positioned(
                        left:
                            position.dx *
                            320, // Scale to container width (approx)
                        top: position.dy * 320, // Scale to container height
                        child: _buildMapBubble(context, province, count),
                      );
                    }),

                    // Expand Icon
                    Positioned(
                      top: 16,
                      left: 16,
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.9),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.1),
                              blurRadius: 4,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.fullscreen,
                          color: AppColors.jabaliBlue,
                        ),
                      ),
                    ),

                    // Legend
                    Positioned(
                      bottom: 16,
                      right: 16,
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.9),
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.05),
                              blurRadius: 5,
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 4,
                                  backgroundColor: AppColors.jabaliBlue
                                      .withValues(alpha: 0.2),
                                ),
                                const SizedBox(width: 4),
                                const Text(
                                  'تغطية منخفضة',
                                  style: TextStyle(fontSize: 10),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const CircleAvatar(
                                  radius: 4,
                                  backgroundColor: AppColors.jabaliBlue,
                                ),
                                const SizedBox(width: 4),
                                const Text(
                                  'تغطية عالية',
                                  style: TextStyle(fontSize: 10),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _showFullScreenMap(
    BuildContext context,
    ReportsData data,
    Map<String, Offset> positions,
  ) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            iconTheme: const IconThemeData(color: Colors.black),
            title: const Text(
              'خارطة التواجد',
              style: TextStyle(color: Colors.black),
            ),
          ),
          body: Hero(
            tag: 'map_hero',
            child: Center(
              child: AspectRatio(
                aspectRatio: 1,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final width = constraints.maxWidth;
                    final height = constraints.maxHeight;

                    return Stack(
                      children: [
                        Positioned.fill(
                          child: CustomPaint(painter: YemenMapPainter()),
                        ),
                        ...positions.entries.map((entry) {
                          final province = entry.key;
                          final position = entry.value;

                          int count = 0;
                          if (_selectedFilter == 'all') {
                            count =
                                (data.clientsByProvince[province] ?? 0) +
                                (data.agentsByProvince[province] ?? 0);
                          } else if (_selectedFilter == 'clients') {
                            count = data.clientsByProvince[province] ?? 0;
                          } else {
                            count = data.agentsByProvince[province] ?? 0;
                          }

                          if (count == 0) return const SizedBox.shrink();

                          return Positioned(
                            left: position.dx * width,
                            top: position.dy * height,
                            child: _buildMapBubble(
                              context,
                              province,
                              count,
                              scale: 1.5,
                            ),
                          );
                        }),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMapBubble(
    BuildContext context,
    String label,
    int count, {
    double scale = 1.0,
  }) {
    // Dynamic size based on count (clamped)
    final double size = ((30.0 + (count * 2)).clamp(30.0, 70.0)) * scale;
    final bool isHighDensity = count > 10;

    return Tooltip(
      message: '$label: $count',
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              isHighDensity
                  ? AppColors.jabaliBlue
                  : AppColors.jabaliBlue.withValues(alpha: 0.4),
              isHighDensity
                  ? AppColors.jabaliBlue.withValues(alpha: 0.8)
                  : AppColors.jabaliBlue.withValues(alpha: 0.2),
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.jabaliBlue.withValues(alpha: 0.2),
              blurRadius: 8 * scale,
              spreadRadius: 2 * scale,
            ),
          ],
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.5),
            width: 1.5 * scale,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                count.toString(),
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: size * 0.35,
                ),
              ),
              if (size > 40 * scale)
                Text(
                  label,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.9),
                    fontSize: 8 * scale,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label, String value) {
    final isSelected = _selectedFilter == value;
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (bool selected) {
        setState(() {
          _selectedFilter = value;
        });
      },
      backgroundColor: Colors.white,
      selectedColor: AppColors.jabaliBlue.withValues(alpha: 0.2),
      labelStyle: TextStyle(
        color: isSelected ? AppColors.jabaliBlue : Colors.black87,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: isSelected
              ? AppColors.jabaliBlue
              : Colors.grey.withValues(alpha: 0.3),
        ),
      ),
    );
  }

  Widget _buildWeeklyChart(BuildContext context, List<int> visits) {
    // Map visits (last 7 days) to days of week.
    final now = DateTime.now();
    final days = List.generate(7, (index) {
      final date = now.subtract(Duration(days: 6 - index));
      const dayNames = [
        'الإثنين',
        'الثلاثاء',
        'الأربعاء',
        'الخميس',
        'الجمعة',
        'السبت',
        'الأحد',
      ];
      return dayNames[date.weekday - 1];
    });

    final maxVisits = visits.reduce((curr, next) => curr > next ? curr : next);
    final maxY = maxVisits > 0 ? maxVisits : 10;

    return AppCard(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(7, (index) {
              return _buildBar(context, days[index], visits[index], maxY);
            }),
          ),
          const SizedBox(height: 16),
          Text(
            'عدد الزيارات اليومية (آخر 7 أيام)',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }

  Widget _buildBar(BuildContext context, String day, int value, int max) {
    final height = max > 0 ? (value / max) * 100.0 : 0.0;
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
                colors: [
                  AppColors.jabaliBlue.withValues(alpha: 0.7),
                  AppColors.jabaliBlue,
                ],
              ),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(4),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          day,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 10),
        ),
      ],
    );
  }

  Widget _buildCustomerStats(BuildContext context, Map<String, int> stats) {
    if (stats.isEmpty) {
      return const Center(child: Text('لا توجد بيانات'));
    }

    final total = stats.values.fold(0, (sum, count) => sum + count);
    final colors = [
      AppColors.jabaliBlue,
      AppColors.success,
      AppColors.warning,
      AppColors.jabaliRed,
      Colors.purple,
      Colors.orange,
    ];

    int colorIndex = 0;
    return AppCard(
      child: Column(
        children: stats.entries.map((entry) {
          final color = colors[colorIndex % colors.length];
          colorIndex++;
          return Column(
            children: [
              _buildCustomerStatRow(
                context,
                entry.key,
                entry.value,
                total,
                color,
              ),
              const SizedBox(height: 12),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildCustomerStatRow(
    BuildContext context,
    String type,
    int count,
    int total,
    Color color,
  ) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: Text(
            type,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
          ),
        ),
        Expanded(
          flex: 5,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: total > 0 ? count / total : 0,
              backgroundColor: Theme.of(
                context,
              ).dividerColor.withValues(alpha: 0.2),
              valueColor: AlwaysStoppedAnimation<Color>(color),
              minHeight: 8,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Text(
          count.toString(),
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}

class YemenMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Use a darker color for better visibility
    final paint = Paint()
      ..color =
          const Color(0xFFE0E0E0) // Darker grey for visibility
      ..style = PaintingStyle.fill;

    final path = Path();
    // Approximate Yemen shape (normalized 0..1)
    // Start top-left (Sa'dah approx)
    path.moveTo(size.width * 0.25, size.height * 0.20);
    // Eastward along Saudi border
    path.lineTo(size.width * 0.50, size.height * 0.22);
    path.lineTo(size.width * 0.85, size.height * 0.30);
    // Southward along Oman border
    path.lineTo(size.width * 0.90, size.height * 0.55);
    // Westward along Arabian Sea
    path.lineTo(size.width * 0.60, size.height * 0.75); // Mukalla
    path.lineTo(size.width * 0.40, size.height * 0.85); // Aden
    path.lineTo(size.width * 0.25, size.height * 0.80); // Bab al-Mandab
    // Northward along Red Sea
    path.lineTo(size.width * 0.20, size.height * 0.50); // Hodeidah
    path.close();

    // Draw shadow
    canvas.drawShadow(path, Colors.black.withValues(alpha: 0.15), 4.0, true);

    // Draw shape
    canvas.drawPath(path, paint);

    // Draw border
    final borderPaint = Paint()
      ..color = Colors.grey.withValues(alpha: 0.5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    canvas.drawPath(path, borderPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
