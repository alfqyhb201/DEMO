import 'package:drift/drift.dart';

// جدول تصنيفات العملاء
class Classifications extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()(); // 'تاجر جملة', 'ورشة', etc.
}

// جدول المدن
class Cities extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get arName => text()();
  TextColumn get enName => text()();
}

// جدول العملاء (Clients)
class Clients extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  IntColumn get classificationId => integer().nullable()();
  IntColumn get cityId => integer().nullable()();
  TextColumn get address => text()();
  TextColumn get gpsLocation => text().nullable()();
  TextColumn get shopPhoneNumbers => text().map(const JsonConverter())(); // JSON array
  TextColumn get ownerName => text().nullable()();
  TextColumn get ownerPhoneNumbers => text().map(const JsonConverter())(); // JSON array
  TextColumn get profileImage => text().nullable()(); // Profile image path
  TextColumn get images => text().map(const JsonConverter())(); // JSON array
  IntColumn get createdByUser => integer()();
  BoolColumn get isDraft => boolean().withDefault(const Constant(false))();
  TextColumn get importance => text().nullable()(); // 'A', 'B', 'C'
  BoolColumn get isAgent => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

// جدول الوكلاء (Agents)
class Agents extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  IntColumn get classificationId => integer().nullable()();
  IntColumn get cityId => integer().nullable()();
  TextColumn get address => text()();
  TextColumn get gpsLocation => text().nullable()();
  TextColumn get shopPhoneNumbers => text().map(const JsonConverter())();
  TextColumn get ownerName => text().nullable()();
  TextColumn get ownerPhoneNumbers => text().map(const JsonConverter())();
  TextColumn get images => text().map(const JsonConverter())();
  IntColumn get createdByUser => integer()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

// جدول موظفي العملاء
class ClientEmployees extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get empRole => text()(); // 'مهندس', 'مدير علاقات', etc.
  IntColumn get clientId => integer()();
  IntColumn get perviousClientId => integer().nullable()();
  IntColumn get importantLevel => integer().withDefault(const Constant(1))(); // 1-5
  TextColumn get phoneNumbers => text().map(const JsonConverter())();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

// جدول الحملات (Campaigns)
class Campaigns extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get description => text()();
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get endDate => dateTime()();
  TextColumn get status => text().withDefault(const Constant('active'))(); // 'active', 'inactive', 'completed'
  IntColumn get target => integer().withDefault(const Constant(0))(); // Target number (e.g., visits)
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

// جدول المهام (Tasks)
class Tasks extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get description => text().nullable()();
  IntColumn get campaignId => integer().nullable()();
  IntColumn get clientId => integer().nullable()();
  DateTimeColumn get dueDate => dateTime()();
  TextColumn get status => text().withDefault(const Constant('pending'))(); // 'pending', 'in_progress', 'completed', 'overdue'
  TextColumn get priority => text().withDefault(const Constant('medium'))(); // 'low', 'medium', 'high'
  RealColumn get progress => real().withDefault(const Constant(0.0))(); // 0.0 to 1.0
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

// جدول الفروع
@DataClassName('Branch')
class Branches extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  IntColumn get clientId => integer()();
  IntColumn get agentId => integer().nullable()();
  TextColumn get address => text()();
  TextColumn get gpsLocation => text().nullable()();
  IntColumn get cityId => integer().nullable()();
  TextColumn get branchPhoneNumbers => text().map(const JsonConverter())();
  TextColumn get mangerName => text().nullable()();
  TextColumn get mangerPhoneNumbers => text().map(const JsonConverter())();
  TextColumn get images => text().map(const JsonConverter())();
  IntColumn get createdByUser => integer()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

// JSON Converter for lists
class JsonConverter extends TypeConverter<List<String>, String> {
  const JsonConverter();

  @override
  List<String> fromSql(String fromDb) {
    if (fromDb.isEmpty) return [];
    return (fromDb.split(','));
  }

  @override
  String toSql(List<String> value) {
    return value.join(',');
  }
}
