import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/providers/database_provider.dart';

class ReportsData {
  final int totalClients;
  final int newClients;
  final int totalReports;
  final int totalAgents;
  final double completionRate; // 0.0 to 1.0
  final List<int> weeklyVisits; // Last 7 days
  final Map<String, int> clientsByCategory;
  final Map<String, int> clientsByProvince; // New
  final Map<String, int> agentsByProvince; // New
  final Map<String, List<Client>> clientsByProvinceList; // New for analysis

  ReportsData({
    required this.totalClients,
    required this.newClients,
    required this.totalReports,
    required this.totalAgents,
    required this.completionRate,
    required this.weeklyVisits,
    required this.clientsByCategory,
    required this.clientsByProvince,
    required this.agentsByProvince,
    required this.clientsByProvinceList,
  });
}

class ReportsFilterNotifier extends Notifier<String> {
  @override
  String build() => 'all';

  void setFilter(String filter) {
    state = filter;
  }
}

final reportsFilterProvider = NotifierProvider<ReportsFilterNotifier, String>(
  ReportsFilterNotifier.new,
);

final reportsProvider = FutureProvider<ReportsData>((ref) async {
  final db = ref.watch(appDatabaseProvider);
  final filter = ref.watch(reportsFilterProvider);

  DateTime? startDate;
  final now = DateTime.now();

  if (filter == 'month') {
    startDate = DateTime(now.year, now.month, 1);
  } else if (filter == 'week') {
    // Start of the week (Saturday as start of week in Yemen/Middle East usually, or Monday?)
    // Let's assume last 7 days for simplicity or standard week.
    // User asked for "This Week", let's use last 7 days for rolling window or start of week.
    // Let's use start of week (Saturday).
    // Formula: (weekday + 1) % 7.
    // Sat(6) -> 7 % 7 = 0.
    // Sun(7) -> 8 % 7 = 1.
    // Mon(1) -> 2 % 7 = 2.
    // Correct.
    final int daysToSubtract = (now.weekday + 1) % 7;
    startDate = now.subtract(Duration(days: daysToSubtract));
    startDate = DateTime(
      startDate.year,
      startDate.month,
      startDate.day,
    ); // Reset time
  }

  // Helper to apply date filter
  Expression<bool> applyDateFilter(Expression<DateTime> dateCol) {
    if (startDate == null) return const Constant(true);
    return dateCol.isBiggerOrEqualValue(startDate);
  }

  // 1. Total Clients
  final totalClientsExp = db.clients.id.count();
  final totalClients =
      await (db.selectOnly(db.clients)
            ..addColumns([totalClientsExp])
            ..where(applyDateFilter(db.clients.createdAt)))
          .map((row) => row.read(totalClientsExp) ?? 0)
          .getSingle();

  // 2. New Clients (This Month)
  // final now = DateTime.now(); // Removed duplicate
  final startOfMonth = DateTime(now.year, now.month, 1);
  final newClientsExp = db.clients.id.count();
  final newClients =
      await (db.selectOnly(db.clients)
            ..addColumns([newClientsExp])
            ..where(db.clients.createdAt.isBiggerOrEqualValue(startOfMonth)))
          .map((row) => row.read(newClientsExp) ?? 0)
          .getSingle();

  // 3. Total Reports
  final totalReportsExp = db.fieldReports.id.count();
  final totalReports =
      await (db.selectOnly(db.fieldReports)
            ..addColumns([totalReportsExp])
            ..where(applyDateFilter(db.fieldReports.createdAt)))
          .map((row) => row.read(totalReportsExp) ?? 0)
          .getSingle();

  // 4. Completion Rate (Tasks)
  final totalTasksExp = db.tasks.id.count();
  final completedTasksExp = db.tasks.id.count();

  final totalTasks =
      await (db.selectOnly(db.tasks)
            ..addColumns([totalTasksExp])
            ..where(applyDateFilter(db.tasks.createdAt)))
          .map((row) => row.read(totalTasksExp) ?? 0)
          .getSingle();

  double completionRate = 0.0;
  if (totalTasks > 0) {
    final completedTasks =
        await (db.selectOnly(db.tasks)
              ..addColumns([completedTasksExp])
              ..where(
                db.tasks.status.equals('completed') &
                    applyDateFilter(db.tasks.createdAt),
              ))
            .map((row) => row.read(completedTasksExp) ?? 0)
            .getSingle();
    completionRate = completedTasks / totalTasks;
  }

  // 5. Weekly Visits (Last 7 days based on FieldReports)
  final sevenDaysAgo = now.subtract(const Duration(days: 6));
  final recentReports = await (db.select(
    db.fieldReports,
  )..where((t) => t.createdAt.isBiggerOrEqualValue(sevenDaysAgo))).get();

  List<int> weeklyVisits = List.filled(7, 0);
  for (var report in recentReports) {
    final diff = now.difference(report.createdAt).inDays;
    if (diff >= 0 && diff < 7) {
      weeklyVisits[6 - diff]++;
    }
  }

  // 6. Clients by Category & Province Stats
  final clients = await (db.select(
    db.clients,
  )..where((tbl) => applyDateFilter(tbl.createdAt))).get();
  final Map<String, int> clientsByCategory = {};
  final Map<String, int> clientsByProvince = {};
  final Map<String, int> agentsByProvince = {};
  final Map<String, List<Client>> clientsByProvinceList = {};
  int totalAgents = 0;

  for (var client in clients) {
    final cat = client.category ?? 'Uncategorized';
    clientsByCategory[cat] = (clientsByCategory[cat] ?? 0) + 1;

    final province = client.province ?? 'غير محدد';

    if (cat == 'وكيل') {
      totalAgents++;
      agentsByProvince[province] = (agentsByProvince[province] ?? 0) + 1;
    } else {
      clientsByProvince[province] = (clientsByProvince[province] ?? 0) + 1;
    }

    // Populate list for analysis
    if (!clientsByProvinceList.containsKey(province)) {
      clientsByProvinceList[province] = [];
    }
    clientsByProvinceList[province]!.add(client);
  }

  return ReportsData(
    totalClients: totalClients,
    newClients: newClients,
    totalReports: totalReports,
    totalAgents: totalAgents,
    completionRate: completionRate,
    weeklyVisits: weeklyVisits,
    clientsByCategory: clientsByCategory,
    clientsByProvince: clientsByProvince,
    agentsByProvince: agentsByProvince,
    clientsByProvinceList: clientsByProvinceList,
  );
});
