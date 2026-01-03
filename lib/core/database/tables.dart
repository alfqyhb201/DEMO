import 'package:drift/drift.dart';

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

// --- Core Tables ---

// Clients Table (Matches MySQL 'clients')
class Clients extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get remoteId => integer().nullable()(); // ID from MySQL
  TextColumn get name => text()();
  TextColumn get phone => text().map(const JsonConverter()).nullable()();
  TextColumn get email => text().nullable()();
  TextColumn get category => text().nullable()();
  IntColumn get agentId => integer().nullable()();
  IntColumn get branchId => integer().nullable()();

  // Extra fields for UI/App logic
  TextColumn get address => text().nullable()();
  TextColumn get gpsLocation => text().nullable()();
  TextColumn get images => text().map(const JsonConverter()).nullable()();
  TextColumn get imagesInside => text().map(const JsonConverter()).nullable()();
  TextColumn get imagesOutside =>
      text().map(const JsonConverter()).nullable()();
  TextColumn get profileImage => text().nullable()();
  TextColumn get importance => text().nullable()(); // A, B, C classification

  // New fields for Customer Form alignment
  TextColumn get province => text().nullable()();
  TextColumn get district => text().nullable()();
  TextColumn get notes => text().nullable()();
  BoolColumn get isAgent => boolean().withDefault(const Constant(false))();
  DateTimeColumn get lastVisit => dateTime().nullable()();
  TextColumn get loyaltyLevel => text().nullable()();

  // New Comprehensive Fields
  TextColumn get shopName => text().nullable()();
  TextColumn get shopPhones => text().map(const JsonConverter()).nullable()();
  TextColumn get ownerName => text().nullable()();
  TextColumn get ownerPhones => text().map(const JsonConverter()).nullable()();
  TextColumn get shopSize => text().nullable()();
  IntColumn get technicianCount => integer().nullable()();

  TextColumn get cooperationLevel => text().nullable()();
  BoolColumn get hasBias => boolean().withDefault(const Constant(false))();
  TextColumn get biasCompanyName => text().nullable()();

  TextColumn get mainSupplierName => text().nullable()();
  IntColumn get supplierSatisfactionRating => integer().nullable()();
  TextColumn get competitorGoodsAvailability => text().nullable()();
  TextColumn get aljabaliGoodsAvailability => text().nullable()();

  TextColumn get bestSellingItemAljabali => text().nullable()();
  TextColumn get bestSellingItemCompetitors => text().nullable()();
  IntColumn get quantitySold => integer().nullable()();

  TextColumn get positiveFeedback => text().nullable()();
  TextColumn get negativeFeedback => text().nullable()();
  TextColumn get consumerComplaints => text().nullable()();

  TextColumn get suggestionsNewParts => text().nullable()();
  TextColumn get suggestionsMeters => text().nullable()();
  TextColumn get suggestionsUnavailable => text().nullable()();
  TextColumn get suggestionsImprovement => text().nullable()();

  TextColumn get workshopType => text().nullable()();
  TextColumn get installedSparePartsTypes =>
      text().map(const JsonConverter()).nullable()();
  TextColumn get mostRequestedParts => text().nullable()();
  TextColumn get technicalNotes => text().nullable()();

  BoolColumn get hasFlangeOils =>
      boolean().withDefault(const Constant(false))();
  TextColumn get mostUsedOilType => text().nullable()();
  TextColumn get oilUsageReason => text().nullable()();
  TextColumn get oilSalesIncreaseRequirements => text().nullable()();
  TextColumn get opinionAljabaliOils => text().nullable()();
  TextColumn get opinionCompetitorOils => text().nullable()();

  // Metadata for future proofing
  TextColumn get metadata => text().nullable()();

  BoolColumn get isDraft => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

// Campaigns Table (Matches MySQL 'campaigns')
class Campaigns extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get description => text().nullable()();
  TextColumn get campaignType => text()(); // email, sms, etc.
  TextColumn get status => text().withDefault(const Constant('draft'))();
  DateTimeColumn get startDate => dateTime().nullable()();
  DateTimeColumn get endDate => dateTime().nullable()();
  TextColumn get objective => text().nullable()();
  RealColumn get budget => real().withDefault(const Constant(0.0))();
  IntColumn get progress => integer().withDefault(const Constant(0))();
  TextColumn get location => text().nullable()();

  // Audit Fields
  IntColumn get creatorId => integer().nullable()();
  IntColumn get updatedBy => integer().nullable()();
  TextColumn get deviceInfo => text().nullable()();
  TextColumn get ipAddress => text().nullable()();
  TextColumn get source => text().nullable()(); // 'admin_panel', 'app'

  // Metadata & Objectives
  TextColumn get metadata => text().nullable()(); // JSON
  TextColumn get objectives => text().nullable()(); // JSON list of objectives

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

// Campaign Targets (Clients assigned to a campaign)
class CampaignTargets extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get campaignId => integer().references(Campaigns, #id)();
  IntColumn get clientId => integer().references(Clients, #id)();
  TextColumn get status => text().withDefault(
    const Constant('pending'),
  )(); // pending, targeted, completed
  TextColumn get notes => text().nullable()();

  @override
  List<String> get customConstraints => ['UNIQUE(campaign_id, client_id)'];
}

// Campaign Participants (Users/Agents assigned to a campaign)
class CampaignParticipants extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get campaignId => integer().references(Campaigns, #id)();
  IntColumn get userId => integer()(); // References Users table
  TextColumn get role =>
      text().withDefault(const Constant('agent'))(); // manager, agent, viewer
  DateTimeColumn get joinedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  List<String> get customConstraints => ['UNIQUE(campaign_id, user_id)'];
}

// Tasks Table (Matches MySQL 'tasks')
class Tasks extends Table {
  TextColumn get id => text()(); // UUID
  TextColumn get title => text()();
  TextColumn get description => text().nullable()();
  TextColumn get status => text().withDefault(const Constant('todo'))();
  TextColumn get priority => text().withDefault(const Constant('medium'))();
  DateTimeColumn get startAt => dateTime().nullable()();
  DateTimeColumn get dueAt => dateTime().nullable()();
  TextColumn get location => text().nullable()();
  TextColumn get syncStatus => text().withDefault(
    const Constant('synced'),
  )(); // pending, synced, conflict
  IntColumn get progressPercentage =>
      integer().withDefault(const Constant(0))();

  // Relationships
  IntColumn get campaignId => integer().nullable()();
  IntColumn get clientId => integer().nullable()();
  IntColumn get assigneeId => integer().nullable()();

  // Audit Fields
  IntColumn get creatorId => integer().nullable()();
  IntColumn get updatedBy => integer().nullable()();
  TextColumn get source => text().nullable()();

  // Bonus Logic
  BoolColumn get isBonus => boolean().withDefault(const Constant(false))();
  IntColumn get bonusPoints => integer().nullable()();

  // Target Logic
  TextColumn get targetType => text().withDefault(
    const Constant('single_client'),
  )(); // single_client, bulk_clients, general
  TextColumn get metadata => text().nullable()();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

// Task Targets (For tasks targeting multiple clients)
class TaskTargets extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get taskId => text().references(Tasks, #id)();
  IntColumn get clientId => integer().references(Clients, #id)();
  TextColumn get status => text().withDefault(const Constant('pending'))();
  DateTimeColumn get completionDate => dateTime().nullable()();
  TextColumn get notes => text().nullable()();

  @override
  List<String> get customConstraints => ['UNIQUE(task_id, client_id)'];
}

// Activity Logs Table
class ActivityLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get userId => integer().nullable()();
  TextColumn get entityType => text()(); // campaign, task, client
  TextColumn get entityId => text()();
  TextColumn get action => text()(); // create, update, delete
  TextColumn get details => text().nullable()(); // JSON
  TextColumn get ipAddress => text().nullable()();
  TextColumn get deviceInfo => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

// Field Reports Table (Matches MySQL 'field_reports')
class FieldReports extends Table {
  TextColumn get id => text()(); // UUID
  TextColumn get notes => text().nullable()();
  TextColumn get photos => text().map(const JsonConverter()).nullable()();
  TextColumn get location => text().nullable()();
  TextColumn get syncStatus => text().withDefault(const Constant('pending'))();
  TextColumn get taskId => text().nullable()();
  IntColumn get reporterId => integer().nullable()();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

// SubTasks Table (Checklist items)
class SubTasks extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get taskId => text().references(Tasks, #id)();
  TextColumn get title => text()();
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

// --- Inventory Tables ---

// Ad Assets Table (Matches MySQL 'ad_assets')
class AdAssets extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get assetCode => text().nullable()();
  TextColumn get name => text()();
  TextColumn get type => text().nullable()();
  TextColumn get status => text().withDefault(const Constant('available'))();
  IntColumn get quantity => integer().withDefault(const Constant(0))();
  IntColumn get usedQuantity => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

// --- Sync Tables ---

// Sync Queue Table (Matches MySQL 'sync_queue' logic)
class SyncQueue extends Table {
  TextColumn get id => text()(); // UUID
  TextColumn get entity => text()(); // 'clients', 'tasks', etc.
  TextColumn get operation => text()(); // 'insert', 'update', 'delete'
  TextColumn get payload => text().nullable()(); // JSON payload
  TextColumn get status => text().withDefault(const Constant('pending'))();
  IntColumn get retryCount => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

// --- New Tables for Full Sync ---

// Client Employees Table
@DataClassName('ClientEmployee')
class ClientEmployees extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get remoteId => integer().nullable()();
  IntColumn get clientId => integer()(); // Foreign key to Clients
  IntColumn get previousClientId => integer().nullable()(); // History
  TextColumn get name => text()();
  TextColumn get phone => text().nullable()();
  TextColumn get role => text().nullable()(); // Manager, Accountant, etc.
  BoolColumn get isDecisionMaker =>
      boolean().withDefault(const Constant(false))();
  TextColumn get notes => text().nullable()();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

// Branches Table
@DataClassName('Branch')
class Branches extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get remoteId => integer().nullable()();
  TextColumn get name => text()();
  TextColumn get address => text().nullable()();
  TextColumn get phone => text().nullable()();
  TextColumn get managerName => text().nullable()();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

// Cities/Locations Table (for dynamic dropdowns)
@DataClassName('City')
class Cities extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get remoteId => integer().nullable()();
  TextColumn get name => text()();
  TextColumn get governorate => text().nullable()(); // Parent region

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

// Classifications Table (for dynamic dropdowns)
@DataClassName('Classification')
class Classifications extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get remoteId => integer().nullable()();
  TextColumn get name => text()();
  TextColumn get type => text().nullable()(); // Client, Task, etc.

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

// --- Inventory System Tables ---

@DataClassName('Category')
class Categories extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get remoteId => integer().nullable()();
  TextColumn get name => text()();
  TextColumn get code => text()();
  TextColumn get description => text().nullable()();
  IntColumn get parentId => integer().nullable()();
  IntColumn get level => integer().withDefault(const Constant(1))();
  TextColumn get status => text().withDefault(const Constant('active'))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

@DataClassName('Item')
class Items extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get remoteId => integer().nullable()();
  TextColumn get name => text()();
  TextColumn get code => text().nullable()();
  TextColumn get description => text().nullable()();
  IntColumn get categoryId => integer().nullable()();
  TextColumn get itemType => text().withDefault(const Constant('gift'))();
  TextColumn get unit => text().nullable()();
  IntColumn get totalStock => integer().withDefault(const Constant(0))();
  TextColumn get status => text().withDefault(const Constant('active'))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

@DataClassName('InventoryAssignment')
class InventoryAssignments extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get remoteId => integer().nullable()();
  IntColumn get marketerId => integer()();
  IntColumn get itemId => integer()();
  IntColumn get quantity => integer().withDefault(const Constant(0))();
  TextColumn get status => text().withDefault(const Constant('active'))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

@DataClassName('InventoryDistribution')
class InventoryDistributions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get remoteId => integer().nullable()();
  IntColumn get marketerId => integer()();
  IntColumn get clientId => integer()();
  IntColumn get itemId => integer()();
  IntColumn get quantity => integer()();
  DateTimeColumn get distributedAt => dateTime()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

@DataClassName('User')
class Users extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get remoteId => integer().nullable()();
  TextColumn get name => text()();
  TextColumn get email => text().nullable()();
  TextColumn get role => text().nullable()(); // admin, marketer, etc.
  TextColumn get location => text().nullable()();
  TextColumn get address => text().nullable()();
  TextColumn get profileImage => text().nullable()();
  TextColumn get bio => text().nullable()();
  TextColumn get skills => text().nullable()(); // JSON string
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}
