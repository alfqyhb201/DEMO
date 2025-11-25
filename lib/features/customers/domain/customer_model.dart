class Customer {
  final String id;
  final String name;
  final String type; // 'supermarket', 'pharmacy', 'restaurant', etc.
  final String phone;
  final String province;
  final String district;
  final String address;
  final DateTime lastVisit;
  final String loyaltyLevel; // 'high', 'medium', 'low'
  final String importance; // 'A', 'B', 'C'

  const Customer({
    required this.id,
    required this.name,
    required this.type,
    required this.phone,
    required this.province,
    required this.district,
    required this.address,
    required this.lastVisit,
    required this.loyaltyLevel,
    required this.importance,
  });
}

final List<Customer> dummyCustomers = [
  Customer(
    id: '1',
    name: 'سوبر ماركت الخير',
    type: 'سوبر ماركت',
    phone: '777123456',
    province: 'صنعاء',
    district: 'حدة',
    address: 'شارع الستين، بجوار البريد',
    lastVisit: DateTime.now().subtract(const Duration(days: 2)),
    loyaltyLevel: 'high',
    importance: 'A',
  ),
  Customer(
    id: '2',
    name: 'صيدلية النور',
    type: 'صيدلية',
    phone: '777234567',
    province: 'صنعاء',
    district: 'الحصبة',
    address: 'شارع الزبيري، مقابل المستشفى',
    lastVisit: DateTime.now().subtract(const Duration(days: 5)),
    loyaltyLevel: 'medium',
    importance: 'B',
  ),
  Customer(
    id: '3',
    name: 'مطعم الوليمة',
    type: 'مطعم',
    phone: '777345678',
    province: 'صنعاء',
    district: 'شميلة',
    address: 'شارع تعز، بجوار الجامعة',
    lastVisit: DateTime.now().subtract(const Duration(days: 10)),
    loyaltyLevel: 'high',
    importance: 'A',
  ),
  Customer(
    id: '4',
    name: 'بقالة الأمين',
    type: 'بقالة',
    phone: '777456789',
    province: 'صنعاء',
    district: 'حدة',
    address: 'حي السبعين، شارع الجزائر',
    lastVisit: DateTime.now().subtract(const Duration(days: 1)),
    loyaltyLevel: 'medium',
    importance: 'B',
  ),
  Customer(
    id: '5',
    name: 'مخبز السعادة',
    type: 'مخبز',
    phone: '777567890',
    province: 'صنعاء',
    district: 'الثورة',
    address: 'شارع الثورة، بجوار المسجد',
    lastVisit: DateTime.now().subtract(const Duration(days: 7)),
    loyaltyLevel: 'low',
    importance: 'C',
  ),
];
