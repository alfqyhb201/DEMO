import 'package:drift/drift.dart';
import '../database/app_database.dart';

class DummyDataSeeder {
  final AppDatabase db;

  DummyDataSeeder(this.db);

  Future<void> seed() async {
    // 1. Create Campaigns
    final campaign1Id = await db.insertCampaign(CampaignsCompanion(
      title: const Value('حملة الصيف 2024'),
      description: const Value('زيارة جميع ورش الصيانة في منطقة الرياض لترويج الزيوت الجديدة.'),
      startDate: Value(DateTime.now().subtract(const Duration(days: 5))),
      endDate: Value(DateTime.now().add(const Duration(days: 25))),
      status: const Value('active'),
      target: const Value(50),
    ));

    final campaign2Id = await db.insertCampaign(CampaignsCompanion(
      title: const Value('توزيع بروشورات الإطارات'),
      description: const Value('توزيع المواد التسويقية على وكلاء الإطارات في جدة.'),
      startDate: Value(DateTime.now().add(const Duration(days: 2))),
      endDate: Value(DateTime.now().add(const Duration(days: 15))),
      status: const Value('active'),
      target: const Value(30),
    ));

    // 2. Create Clients (if needed, but assuming some exist or we create generic ones)
    // Let's create a few dummy clients to link tasks to if the DB is empty
    final clients = await db.getAllClients();
    int? client1Id;
    int? client2Id;

    if (clients.isEmpty) {
      client1Id = await db.insertClient(ClientsCompanion(
        name: const Value('ورشة الأمل'),
        address: const Value('الرياض - الصناعية القديمة'),
        createdByUser: const Value(1),
        shopPhoneNumbers: const Value(['0500000001']),
        ownerPhoneNumbers: const Value([]),
        images: const Value([]),
      ));
      client2Id = await db.insertClient(ClientsCompanion(
        name: const Value('مركز الإطارات السريع'),
        address: const Value('جدة - شارع حراء'),
        createdByUser: const Value(1),
        shopPhoneNumbers: const Value(['0500000002']),
        ownerPhoneNumbers: const Value([]),
        images: const Value([]),
      ));
    } else {
      client1Id = clients.first.id;
      client2Id = clients.length > 1 ? clients[1].id : clients.first.id;
    }

    // 3. Create Tasks linked to Campaigns
    // Tasks for Campaign 1
    await db.insertTask(TasksCompanion(
      title: const Value('زيارة ورشة الأمل'),
      description: const Value('عرض منتجات الزيوت الجديدة وأخذ طلبية مبدئية.'),
      campaignId: Value(campaign1Id),
      clientId: Value(client1Id),
      dueDate: Value(DateTime.now().add(const Duration(hours: 2))),
      priority: const Value('high'),
      status: const Value('pending'),
      progress: const Value(0.0),
    ));

    await db.insertTask(TasksCompanion(
      title: const Value('زيارة مركز الصيانة المعتمد'),
      description: const Value('التأكد من وجود ستاند العرض في مكان بارز.'),
      campaignId: Value(campaign1Id),
      dueDate: Value(DateTime.now().add(const Duration(days: 1))),
      priority: const Value('medium'),
      status: const Value('pending'),
      progress: const Value(0.0),
    ));
    
    await db.insertTask(TasksCompanion(
      title: const Value('تسليم هدايا الحملة'),
      description: const Value('توزيع القبعات والتيشيرتات على العمال.'),
      campaignId: Value(campaign1Id),
      dueDate: Value(DateTime.now().subtract(const Duration(hours: 4))),
      priority: const Value('low'),
      status: const Value('completed'),
      progress: const Value(1.0),
    ));

    // Tasks for Campaign 2
    await db.insertTask(TasksCompanion(
      title: const Value('توزيع بروشورات مركز الإطارات'),
      description: const Value('تسليم 50 بروشور لمركز الإطارات السريع.'),
      campaignId: Value(campaign2Id),
      clientId: Value(client2Id),
      dueDate: Value(DateTime.now().add(const Duration(days: 3))),
      priority: const Value('medium'),
      status: const Value('pending'),
      progress: const Value(0.0),
    ));

    // Standalone Tasks
    await db.insertTask(TasksCompanion(
      title: const Value('تحديث بيانات العملاء'),
      description: const Value('مراجعة بيانات الاتصال لأهم 10 عملاء.'),
      dueDate: Value(DateTime.now().add(const Duration(days: 7))),
      priority: const Value('low'),
      status: const Value('in_progress'),
      progress: const Value(0.3),
    ));
  }
}
