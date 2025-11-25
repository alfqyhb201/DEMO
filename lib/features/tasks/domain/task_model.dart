class Task {
  final String id;
  final String title;
  final String campaignName;
  final String customerName;
  final String location;
  final DateTime dueDate;
  final String status; // 'pending', 'in_progress', 'completed', 'overdue'
  final String priority; // 'high', 'medium', 'low'
  final double progress;

  const Task({
    required this.id,
    required this.title,
    required this.campaignName,
    required this.customerName,
    required this.location,
    required this.dueDate,
    required this.status,
    required this.priority,
    required this.progress,
  });
}

final List<Task> dummyTasks = [
  Task(
    id: '1',
    title: 'زيارة ميدانية - سوبر ماركت الخير',
    campaignName: 'حملة الترويج الصيفية',
    customerName: 'سوبر ماركت الخير',
    location: 'شارع الستين، صنعاء',
    dueDate: DateTime.now().add(const Duration(hours: 2)),
    status: 'pending',
    priority: 'high',
    progress: 0.0,
  ),
  Task(
    id: '2',
    title: 'تحديث بيانات - صيدلية النور',
    campaignName: 'تحديث بيانات كبار العملاء',
    customerName: 'صيدلية النور',
    location: 'شارع الزبيري، صنعاء',
    dueDate: DateTime.now().add(const Duration(days: 1)),
    status: 'in_progress',
    priority: 'medium',
    progress: 0.5,
  ),
  Task(
    id: '3',
    title: 'متابعة الديون - مطعم الوليمة',
    campaignName: 'تحصيل الديون المتأخرة',
    customerName: 'مطعم الوليمة',
    location: 'شارع تعز، صنعاء',
    dueDate: DateTime.now().add(const Duration(days: 3)),
    status: 'pending',
    priority: 'high',
    progress: 0.0,
  ),
  Task(
    id: '4',
    title: 'زيارة روتينية - بقالة الأمين',
    campaignName: 'حملة الترويج الصيفية',
    customerName: 'بقالة الأمين',
    location: 'حي السبعين، صنعاء',
    dueDate: DateTime.now().subtract(const Duration(days: 1)),
    status: 'overdue',
    priority: 'high',
    progress: 0.0,
  ),
  Task(
    id: '5',
    title: 'تقييم الخدمة - مخبز السعادة',
    campaignName: 'تحديث بيانات كبار العملاء',
    customerName: 'مخبز السعادة',
    location: 'شارع الثورة، صنعاء',
    dueDate: DateTime.now().add(const Duration(days: 2)),
    status: 'completed',
    priority: 'low',
    progress: 1.0,
  ),
];
