// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ClassificationsTable extends Classifications
    with TableInfo<$ClassificationsTable, Classification> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClassificationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'classifications';
  @override
  VerificationContext validateIntegrity(
    Insertable<Classification> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Classification map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Classification(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
    );
  }

  @override
  $ClassificationsTable createAlias(String alias) {
    return $ClassificationsTable(attachedDatabase, alias);
  }
}

class Classification extends DataClass implements Insertable<Classification> {
  final int id;
  final String name;
  const Classification({required this.id, required this.name});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    return map;
  }

  ClassificationsCompanion toCompanion(bool nullToAbsent) {
    return ClassificationsCompanion(id: Value(id), name: Value(name));
  }

  factory Classification.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Classification(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
    };
  }

  Classification copyWith({int? id, String? name}) =>
      Classification(id: id ?? this.id, name: name ?? this.name);
  Classification copyWithCompanion(ClassificationsCompanion data) {
    return Classification(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Classification(')
          ..write('id: $id, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Classification &&
          other.id == this.id &&
          other.name == this.name);
}

class ClassificationsCompanion extends UpdateCompanion<Classification> {
  final Value<int> id;
  final Value<String> name;
  const ClassificationsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
  });
  ClassificationsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
  }) : name = Value(name);
  static Insertable<Classification> custom({
    Expression<int>? id,
    Expression<String>? name,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
    });
  }

  ClassificationsCompanion copyWith({Value<int>? id, Value<String>? name}) {
    return ClassificationsCompanion(id: id ?? this.id, name: name ?? this.name);
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClassificationsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }
}

class $CitiesTable extends Cities with TableInfo<$CitiesTable, City> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CitiesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _arNameMeta = const VerificationMeta('arName');
  @override
  late final GeneratedColumn<String> arName = GeneratedColumn<String>(
    'ar_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _enNameMeta = const VerificationMeta('enName');
  @override
  late final GeneratedColumn<String> enName = GeneratedColumn<String>(
    'en_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, arName, enName];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cities';
  @override
  VerificationContext validateIntegrity(
    Insertable<City> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('ar_name')) {
      context.handle(
        _arNameMeta,
        arName.isAcceptableOrUnknown(data['ar_name']!, _arNameMeta),
      );
    } else if (isInserting) {
      context.missing(_arNameMeta);
    }
    if (data.containsKey('en_name')) {
      context.handle(
        _enNameMeta,
        enName.isAcceptableOrUnknown(data['en_name']!, _enNameMeta),
      );
    } else if (isInserting) {
      context.missing(_enNameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  City map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return City(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      arName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ar_name'],
      )!,
      enName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}en_name'],
      )!,
    );
  }

  @override
  $CitiesTable createAlias(String alias) {
    return $CitiesTable(attachedDatabase, alias);
  }
}

class City extends DataClass implements Insertable<City> {
  final int id;
  final String arName;
  final String enName;
  const City({required this.id, required this.arName, required this.enName});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['ar_name'] = Variable<String>(arName);
    map['en_name'] = Variable<String>(enName);
    return map;
  }

  CitiesCompanion toCompanion(bool nullToAbsent) {
    return CitiesCompanion(
      id: Value(id),
      arName: Value(arName),
      enName: Value(enName),
    );
  }

  factory City.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return City(
      id: serializer.fromJson<int>(json['id']),
      arName: serializer.fromJson<String>(json['arName']),
      enName: serializer.fromJson<String>(json['enName']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'arName': serializer.toJson<String>(arName),
      'enName': serializer.toJson<String>(enName),
    };
  }

  City copyWith({int? id, String? arName, String? enName}) => City(
    id: id ?? this.id,
    arName: arName ?? this.arName,
    enName: enName ?? this.enName,
  );
  City copyWithCompanion(CitiesCompanion data) {
    return City(
      id: data.id.present ? data.id.value : this.id,
      arName: data.arName.present ? data.arName.value : this.arName,
      enName: data.enName.present ? data.enName.value : this.enName,
    );
  }

  @override
  String toString() {
    return (StringBuffer('City(')
          ..write('id: $id, ')
          ..write('arName: $arName, ')
          ..write('enName: $enName')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, arName, enName);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is City &&
          other.id == this.id &&
          other.arName == this.arName &&
          other.enName == this.enName);
}

class CitiesCompanion extends UpdateCompanion<City> {
  final Value<int> id;
  final Value<String> arName;
  final Value<String> enName;
  const CitiesCompanion({
    this.id = const Value.absent(),
    this.arName = const Value.absent(),
    this.enName = const Value.absent(),
  });
  CitiesCompanion.insert({
    this.id = const Value.absent(),
    required String arName,
    required String enName,
  }) : arName = Value(arName),
       enName = Value(enName);
  static Insertable<City> custom({
    Expression<int>? id,
    Expression<String>? arName,
    Expression<String>? enName,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (arName != null) 'ar_name': arName,
      if (enName != null) 'en_name': enName,
    });
  }

  CitiesCompanion copyWith({
    Value<int>? id,
    Value<String>? arName,
    Value<String>? enName,
  }) {
    return CitiesCompanion(
      id: id ?? this.id,
      arName: arName ?? this.arName,
      enName: enName ?? this.enName,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (arName.present) {
      map['ar_name'] = Variable<String>(arName.value);
    }
    if (enName.present) {
      map['en_name'] = Variable<String>(enName.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CitiesCompanion(')
          ..write('id: $id, ')
          ..write('arName: $arName, ')
          ..write('enName: $enName')
          ..write(')'))
        .toString();
  }
}

class $ClientsTable extends Clients with TableInfo<$ClientsTable, Client> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClientsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _classificationIdMeta = const VerificationMeta(
    'classificationId',
  );
  @override
  late final GeneratedColumn<int> classificationId = GeneratedColumn<int>(
    'classification_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cityIdMeta = const VerificationMeta('cityId');
  @override
  late final GeneratedColumn<int> cityId = GeneratedColumn<int>(
    'city_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gpsLocationMeta = const VerificationMeta(
    'gpsLocation',
  );
  @override
  late final GeneratedColumn<String> gpsLocation = GeneratedColumn<String>(
    'gps_location',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String>
  shopPhoneNumbers = GeneratedColumn<String>(
    'shop_phone_numbers',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<List<String>>($ClientsTable.$convertershopPhoneNumbers);
  static const VerificationMeta _ownerNameMeta = const VerificationMeta(
    'ownerName',
  );
  @override
  late final GeneratedColumn<String> ownerName = GeneratedColumn<String>(
    'owner_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String>
  ownerPhoneNumbers = GeneratedColumn<String>(
    'owner_phone_numbers',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<List<String>>($ClientsTable.$converterownerPhoneNumbers);
  static const VerificationMeta _profileImageMeta = const VerificationMeta(
    'profileImage',
  );
  @override
  late final GeneratedColumn<String> profileImage = GeneratedColumn<String>(
    'profile_image',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> images =
      GeneratedColumn<String>(
        'images',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<List<String>>($ClientsTable.$converterimages);
  static const VerificationMeta _createdByUserMeta = const VerificationMeta(
    'createdByUser',
  );
  @override
  late final GeneratedColumn<int> createdByUser = GeneratedColumn<int>(
    'created_by_user',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDraftMeta = const VerificationMeta(
    'isDraft',
  );
  @override
  late final GeneratedColumn<bool> isDraft = GeneratedColumn<bool>(
    'is_draft',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_draft" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _importanceMeta = const VerificationMeta(
    'importance',
  );
  @override
  late final GeneratedColumn<String> importance = GeneratedColumn<String>(
    'importance',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isAgentMeta = const VerificationMeta(
    'isAgent',
  );
  @override
  late final GeneratedColumn<bool> isAgent = GeneratedColumn<bool>(
    'is_agent',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_agent" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    classificationId,
    cityId,
    address,
    gpsLocation,
    shopPhoneNumbers,
    ownerName,
    ownerPhoneNumbers,
    profileImage,
    images,
    createdByUser,
    isDraft,
    importance,
    isAgent,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'clients';
  @override
  VerificationContext validateIntegrity(
    Insertable<Client> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('classification_id')) {
      context.handle(
        _classificationIdMeta,
        classificationId.isAcceptableOrUnknown(
          data['classification_id']!,
          _classificationIdMeta,
        ),
      );
    }
    if (data.containsKey('city_id')) {
      context.handle(
        _cityIdMeta,
        cityId.isAcceptableOrUnknown(data['city_id']!, _cityIdMeta),
      );
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    } else if (isInserting) {
      context.missing(_addressMeta);
    }
    if (data.containsKey('gps_location')) {
      context.handle(
        _gpsLocationMeta,
        gpsLocation.isAcceptableOrUnknown(
          data['gps_location']!,
          _gpsLocationMeta,
        ),
      );
    }
    if (data.containsKey('owner_name')) {
      context.handle(
        _ownerNameMeta,
        ownerName.isAcceptableOrUnknown(data['owner_name']!, _ownerNameMeta),
      );
    }
    if (data.containsKey('profile_image')) {
      context.handle(
        _profileImageMeta,
        profileImage.isAcceptableOrUnknown(
          data['profile_image']!,
          _profileImageMeta,
        ),
      );
    }
    if (data.containsKey('created_by_user')) {
      context.handle(
        _createdByUserMeta,
        createdByUser.isAcceptableOrUnknown(
          data['created_by_user']!,
          _createdByUserMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdByUserMeta);
    }
    if (data.containsKey('is_draft')) {
      context.handle(
        _isDraftMeta,
        isDraft.isAcceptableOrUnknown(data['is_draft']!, _isDraftMeta),
      );
    }
    if (data.containsKey('importance')) {
      context.handle(
        _importanceMeta,
        importance.isAcceptableOrUnknown(data['importance']!, _importanceMeta),
      );
    }
    if (data.containsKey('is_agent')) {
      context.handle(
        _isAgentMeta,
        isAgent.isAcceptableOrUnknown(data['is_agent']!, _isAgentMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Client map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Client(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      classificationId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}classification_id'],
      ),
      cityId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}city_id'],
      ),
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      )!,
      gpsLocation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gps_location'],
      ),
      shopPhoneNumbers: $ClientsTable.$convertershopPhoneNumbers.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}shop_phone_numbers'],
        )!,
      ),
      ownerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_name'],
      ),
      ownerPhoneNumbers: $ClientsTable.$converterownerPhoneNumbers.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}owner_phone_numbers'],
        )!,
      ),
      profileImage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_image'],
      ),
      images: $ClientsTable.$converterimages.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}images'],
        )!,
      ),
      createdByUser: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_by_user'],
      )!,
      isDraft: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_draft'],
      )!,
      importance: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}importance'],
      ),
      isAgent: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_agent'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ClientsTable createAlias(String alias) {
    return $ClientsTable(attachedDatabase, alias);
  }

  static TypeConverter<List<String>, String> $convertershopPhoneNumbers =
      const JsonConverter();
  static TypeConverter<List<String>, String> $converterownerPhoneNumbers =
      const JsonConverter();
  static TypeConverter<List<String>, String> $converterimages =
      const JsonConverter();
}

class Client extends DataClass implements Insertable<Client> {
  final int id;
  final String name;
  final int? classificationId;
  final int? cityId;
  final String address;
  final String? gpsLocation;
  final List<String> shopPhoneNumbers;
  final String? ownerName;
  final List<String> ownerPhoneNumbers;
  final String? profileImage;
  final List<String> images;
  final int createdByUser;
  final bool isDraft;
  final String? importance;
  final bool isAgent;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Client({
    required this.id,
    required this.name,
    this.classificationId,
    this.cityId,
    required this.address,
    this.gpsLocation,
    required this.shopPhoneNumbers,
    this.ownerName,
    required this.ownerPhoneNumbers,
    this.profileImage,
    required this.images,
    required this.createdByUser,
    required this.isDraft,
    this.importance,
    required this.isAgent,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || classificationId != null) {
      map['classification_id'] = Variable<int>(classificationId);
    }
    if (!nullToAbsent || cityId != null) {
      map['city_id'] = Variable<int>(cityId);
    }
    map['address'] = Variable<String>(address);
    if (!nullToAbsent || gpsLocation != null) {
      map['gps_location'] = Variable<String>(gpsLocation);
    }
    {
      map['shop_phone_numbers'] = Variable<String>(
        $ClientsTable.$convertershopPhoneNumbers.toSql(shopPhoneNumbers),
      );
    }
    if (!nullToAbsent || ownerName != null) {
      map['owner_name'] = Variable<String>(ownerName);
    }
    {
      map['owner_phone_numbers'] = Variable<String>(
        $ClientsTable.$converterownerPhoneNumbers.toSql(ownerPhoneNumbers),
      );
    }
    if (!nullToAbsent || profileImage != null) {
      map['profile_image'] = Variable<String>(profileImage);
    }
    {
      map['images'] = Variable<String>(
        $ClientsTable.$converterimages.toSql(images),
      );
    }
    map['created_by_user'] = Variable<int>(createdByUser);
    map['is_draft'] = Variable<bool>(isDraft);
    if (!nullToAbsent || importance != null) {
      map['importance'] = Variable<String>(importance);
    }
    map['is_agent'] = Variable<bool>(isAgent);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ClientsCompanion toCompanion(bool nullToAbsent) {
    return ClientsCompanion(
      id: Value(id),
      name: Value(name),
      classificationId: classificationId == null && nullToAbsent
          ? const Value.absent()
          : Value(classificationId),
      cityId: cityId == null && nullToAbsent
          ? const Value.absent()
          : Value(cityId),
      address: Value(address),
      gpsLocation: gpsLocation == null && nullToAbsent
          ? const Value.absent()
          : Value(gpsLocation),
      shopPhoneNumbers: Value(shopPhoneNumbers),
      ownerName: ownerName == null && nullToAbsent
          ? const Value.absent()
          : Value(ownerName),
      ownerPhoneNumbers: Value(ownerPhoneNumbers),
      profileImage: profileImage == null && nullToAbsent
          ? const Value.absent()
          : Value(profileImage),
      images: Value(images),
      createdByUser: Value(createdByUser),
      isDraft: Value(isDraft),
      importance: importance == null && nullToAbsent
          ? const Value.absent()
          : Value(importance),
      isAgent: Value(isAgent),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Client.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Client(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      classificationId: serializer.fromJson<int?>(json['classificationId']),
      cityId: serializer.fromJson<int?>(json['cityId']),
      address: serializer.fromJson<String>(json['address']),
      gpsLocation: serializer.fromJson<String?>(json['gpsLocation']),
      shopPhoneNumbers: serializer.fromJson<List<String>>(
        json['shopPhoneNumbers'],
      ),
      ownerName: serializer.fromJson<String?>(json['ownerName']),
      ownerPhoneNumbers: serializer.fromJson<List<String>>(
        json['ownerPhoneNumbers'],
      ),
      profileImage: serializer.fromJson<String?>(json['profileImage']),
      images: serializer.fromJson<List<String>>(json['images']),
      createdByUser: serializer.fromJson<int>(json['createdByUser']),
      isDraft: serializer.fromJson<bool>(json['isDraft']),
      importance: serializer.fromJson<String?>(json['importance']),
      isAgent: serializer.fromJson<bool>(json['isAgent']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'classificationId': serializer.toJson<int?>(classificationId),
      'cityId': serializer.toJson<int?>(cityId),
      'address': serializer.toJson<String>(address),
      'gpsLocation': serializer.toJson<String?>(gpsLocation),
      'shopPhoneNumbers': serializer.toJson<List<String>>(shopPhoneNumbers),
      'ownerName': serializer.toJson<String?>(ownerName),
      'ownerPhoneNumbers': serializer.toJson<List<String>>(ownerPhoneNumbers),
      'profileImage': serializer.toJson<String?>(profileImage),
      'images': serializer.toJson<List<String>>(images),
      'createdByUser': serializer.toJson<int>(createdByUser),
      'isDraft': serializer.toJson<bool>(isDraft),
      'importance': serializer.toJson<String?>(importance),
      'isAgent': serializer.toJson<bool>(isAgent),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Client copyWith({
    int? id,
    String? name,
    Value<int?> classificationId = const Value.absent(),
    Value<int?> cityId = const Value.absent(),
    String? address,
    Value<String?> gpsLocation = const Value.absent(),
    List<String>? shopPhoneNumbers,
    Value<String?> ownerName = const Value.absent(),
    List<String>? ownerPhoneNumbers,
    Value<String?> profileImage = const Value.absent(),
    List<String>? images,
    int? createdByUser,
    bool? isDraft,
    Value<String?> importance = const Value.absent(),
    bool? isAgent,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Client(
    id: id ?? this.id,
    name: name ?? this.name,
    classificationId: classificationId.present
        ? classificationId.value
        : this.classificationId,
    cityId: cityId.present ? cityId.value : this.cityId,
    address: address ?? this.address,
    gpsLocation: gpsLocation.present ? gpsLocation.value : this.gpsLocation,
    shopPhoneNumbers: shopPhoneNumbers ?? this.shopPhoneNumbers,
    ownerName: ownerName.present ? ownerName.value : this.ownerName,
    ownerPhoneNumbers: ownerPhoneNumbers ?? this.ownerPhoneNumbers,
    profileImage: profileImage.present ? profileImage.value : this.profileImage,
    images: images ?? this.images,
    createdByUser: createdByUser ?? this.createdByUser,
    isDraft: isDraft ?? this.isDraft,
    importance: importance.present ? importance.value : this.importance,
    isAgent: isAgent ?? this.isAgent,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Client copyWithCompanion(ClientsCompanion data) {
    return Client(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      classificationId: data.classificationId.present
          ? data.classificationId.value
          : this.classificationId,
      cityId: data.cityId.present ? data.cityId.value : this.cityId,
      address: data.address.present ? data.address.value : this.address,
      gpsLocation: data.gpsLocation.present
          ? data.gpsLocation.value
          : this.gpsLocation,
      shopPhoneNumbers: data.shopPhoneNumbers.present
          ? data.shopPhoneNumbers.value
          : this.shopPhoneNumbers,
      ownerName: data.ownerName.present ? data.ownerName.value : this.ownerName,
      ownerPhoneNumbers: data.ownerPhoneNumbers.present
          ? data.ownerPhoneNumbers.value
          : this.ownerPhoneNumbers,
      profileImage: data.profileImage.present
          ? data.profileImage.value
          : this.profileImage,
      images: data.images.present ? data.images.value : this.images,
      createdByUser: data.createdByUser.present
          ? data.createdByUser.value
          : this.createdByUser,
      isDraft: data.isDraft.present ? data.isDraft.value : this.isDraft,
      importance: data.importance.present
          ? data.importance.value
          : this.importance,
      isAgent: data.isAgent.present ? data.isAgent.value : this.isAgent,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Client(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('classificationId: $classificationId, ')
          ..write('cityId: $cityId, ')
          ..write('address: $address, ')
          ..write('gpsLocation: $gpsLocation, ')
          ..write('shopPhoneNumbers: $shopPhoneNumbers, ')
          ..write('ownerName: $ownerName, ')
          ..write('ownerPhoneNumbers: $ownerPhoneNumbers, ')
          ..write('profileImage: $profileImage, ')
          ..write('images: $images, ')
          ..write('createdByUser: $createdByUser, ')
          ..write('isDraft: $isDraft, ')
          ..write('importance: $importance, ')
          ..write('isAgent: $isAgent, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    classificationId,
    cityId,
    address,
    gpsLocation,
    shopPhoneNumbers,
    ownerName,
    ownerPhoneNumbers,
    profileImage,
    images,
    createdByUser,
    isDraft,
    importance,
    isAgent,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Client &&
          other.id == this.id &&
          other.name == this.name &&
          other.classificationId == this.classificationId &&
          other.cityId == this.cityId &&
          other.address == this.address &&
          other.gpsLocation == this.gpsLocation &&
          other.shopPhoneNumbers == this.shopPhoneNumbers &&
          other.ownerName == this.ownerName &&
          other.ownerPhoneNumbers == this.ownerPhoneNumbers &&
          other.profileImage == this.profileImage &&
          other.images == this.images &&
          other.createdByUser == this.createdByUser &&
          other.isDraft == this.isDraft &&
          other.importance == this.importance &&
          other.isAgent == this.isAgent &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ClientsCompanion extends UpdateCompanion<Client> {
  final Value<int> id;
  final Value<String> name;
  final Value<int?> classificationId;
  final Value<int?> cityId;
  final Value<String> address;
  final Value<String?> gpsLocation;
  final Value<List<String>> shopPhoneNumbers;
  final Value<String?> ownerName;
  final Value<List<String>> ownerPhoneNumbers;
  final Value<String?> profileImage;
  final Value<List<String>> images;
  final Value<int> createdByUser;
  final Value<bool> isDraft;
  final Value<String?> importance;
  final Value<bool> isAgent;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const ClientsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.classificationId = const Value.absent(),
    this.cityId = const Value.absent(),
    this.address = const Value.absent(),
    this.gpsLocation = const Value.absent(),
    this.shopPhoneNumbers = const Value.absent(),
    this.ownerName = const Value.absent(),
    this.ownerPhoneNumbers = const Value.absent(),
    this.profileImage = const Value.absent(),
    this.images = const Value.absent(),
    this.createdByUser = const Value.absent(),
    this.isDraft = const Value.absent(),
    this.importance = const Value.absent(),
    this.isAgent = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ClientsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.classificationId = const Value.absent(),
    this.cityId = const Value.absent(),
    required String address,
    this.gpsLocation = const Value.absent(),
    required List<String> shopPhoneNumbers,
    this.ownerName = const Value.absent(),
    required List<String> ownerPhoneNumbers,
    this.profileImage = const Value.absent(),
    required List<String> images,
    required int createdByUser,
    this.isDraft = const Value.absent(),
    this.importance = const Value.absent(),
    this.isAgent = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : name = Value(name),
       address = Value(address),
       shopPhoneNumbers = Value(shopPhoneNumbers),
       ownerPhoneNumbers = Value(ownerPhoneNumbers),
       images = Value(images),
       createdByUser = Value(createdByUser);
  static Insertable<Client> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? classificationId,
    Expression<int>? cityId,
    Expression<String>? address,
    Expression<String>? gpsLocation,
    Expression<String>? shopPhoneNumbers,
    Expression<String>? ownerName,
    Expression<String>? ownerPhoneNumbers,
    Expression<String>? profileImage,
    Expression<String>? images,
    Expression<int>? createdByUser,
    Expression<bool>? isDraft,
    Expression<String>? importance,
    Expression<bool>? isAgent,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (classificationId != null) 'classification_id': classificationId,
      if (cityId != null) 'city_id': cityId,
      if (address != null) 'address': address,
      if (gpsLocation != null) 'gps_location': gpsLocation,
      if (shopPhoneNumbers != null) 'shop_phone_numbers': shopPhoneNumbers,
      if (ownerName != null) 'owner_name': ownerName,
      if (ownerPhoneNumbers != null) 'owner_phone_numbers': ownerPhoneNumbers,
      if (profileImage != null) 'profile_image': profileImage,
      if (images != null) 'images': images,
      if (createdByUser != null) 'created_by_user': createdByUser,
      if (isDraft != null) 'is_draft': isDraft,
      if (importance != null) 'importance': importance,
      if (isAgent != null) 'is_agent': isAgent,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ClientsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int?>? classificationId,
    Value<int?>? cityId,
    Value<String>? address,
    Value<String?>? gpsLocation,
    Value<List<String>>? shopPhoneNumbers,
    Value<String?>? ownerName,
    Value<List<String>>? ownerPhoneNumbers,
    Value<String?>? profileImage,
    Value<List<String>>? images,
    Value<int>? createdByUser,
    Value<bool>? isDraft,
    Value<String?>? importance,
    Value<bool>? isAgent,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return ClientsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      classificationId: classificationId ?? this.classificationId,
      cityId: cityId ?? this.cityId,
      address: address ?? this.address,
      gpsLocation: gpsLocation ?? this.gpsLocation,
      shopPhoneNumbers: shopPhoneNumbers ?? this.shopPhoneNumbers,
      ownerName: ownerName ?? this.ownerName,
      ownerPhoneNumbers: ownerPhoneNumbers ?? this.ownerPhoneNumbers,
      profileImage: profileImage ?? this.profileImage,
      images: images ?? this.images,
      createdByUser: createdByUser ?? this.createdByUser,
      isDraft: isDraft ?? this.isDraft,
      importance: importance ?? this.importance,
      isAgent: isAgent ?? this.isAgent,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (classificationId.present) {
      map['classification_id'] = Variable<int>(classificationId.value);
    }
    if (cityId.present) {
      map['city_id'] = Variable<int>(cityId.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (gpsLocation.present) {
      map['gps_location'] = Variable<String>(gpsLocation.value);
    }
    if (shopPhoneNumbers.present) {
      map['shop_phone_numbers'] = Variable<String>(
        $ClientsTable.$convertershopPhoneNumbers.toSql(shopPhoneNumbers.value),
      );
    }
    if (ownerName.present) {
      map['owner_name'] = Variable<String>(ownerName.value);
    }
    if (ownerPhoneNumbers.present) {
      map['owner_phone_numbers'] = Variable<String>(
        $ClientsTable.$converterownerPhoneNumbers.toSql(
          ownerPhoneNumbers.value,
        ),
      );
    }
    if (profileImage.present) {
      map['profile_image'] = Variable<String>(profileImage.value);
    }
    if (images.present) {
      map['images'] = Variable<String>(
        $ClientsTable.$converterimages.toSql(images.value),
      );
    }
    if (createdByUser.present) {
      map['created_by_user'] = Variable<int>(createdByUser.value);
    }
    if (isDraft.present) {
      map['is_draft'] = Variable<bool>(isDraft.value);
    }
    if (importance.present) {
      map['importance'] = Variable<String>(importance.value);
    }
    if (isAgent.present) {
      map['is_agent'] = Variable<bool>(isAgent.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClientsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('classificationId: $classificationId, ')
          ..write('cityId: $cityId, ')
          ..write('address: $address, ')
          ..write('gpsLocation: $gpsLocation, ')
          ..write('shopPhoneNumbers: $shopPhoneNumbers, ')
          ..write('ownerName: $ownerName, ')
          ..write('ownerPhoneNumbers: $ownerPhoneNumbers, ')
          ..write('profileImage: $profileImage, ')
          ..write('images: $images, ')
          ..write('createdByUser: $createdByUser, ')
          ..write('isDraft: $isDraft, ')
          ..write('importance: $importance, ')
          ..write('isAgent: $isAgent, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $AgentsTable extends Agents with TableInfo<$AgentsTable, Agent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AgentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _classificationIdMeta = const VerificationMeta(
    'classificationId',
  );
  @override
  late final GeneratedColumn<int> classificationId = GeneratedColumn<int>(
    'classification_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cityIdMeta = const VerificationMeta('cityId');
  @override
  late final GeneratedColumn<int> cityId = GeneratedColumn<int>(
    'city_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gpsLocationMeta = const VerificationMeta(
    'gpsLocation',
  );
  @override
  late final GeneratedColumn<String> gpsLocation = GeneratedColumn<String>(
    'gps_location',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String>
  shopPhoneNumbers = GeneratedColumn<String>(
    'shop_phone_numbers',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<List<String>>($AgentsTable.$convertershopPhoneNumbers);
  static const VerificationMeta _ownerNameMeta = const VerificationMeta(
    'ownerName',
  );
  @override
  late final GeneratedColumn<String> ownerName = GeneratedColumn<String>(
    'owner_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String>
  ownerPhoneNumbers = GeneratedColumn<String>(
    'owner_phone_numbers',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<List<String>>($AgentsTable.$converterownerPhoneNumbers);
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> images =
      GeneratedColumn<String>(
        'images',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<List<String>>($AgentsTable.$converterimages);
  static const VerificationMeta _createdByUserMeta = const VerificationMeta(
    'createdByUser',
  );
  @override
  late final GeneratedColumn<int> createdByUser = GeneratedColumn<int>(
    'created_by_user',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    classificationId,
    cityId,
    address,
    gpsLocation,
    shopPhoneNumbers,
    ownerName,
    ownerPhoneNumbers,
    images,
    createdByUser,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'agents';
  @override
  VerificationContext validateIntegrity(
    Insertable<Agent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('classification_id')) {
      context.handle(
        _classificationIdMeta,
        classificationId.isAcceptableOrUnknown(
          data['classification_id']!,
          _classificationIdMeta,
        ),
      );
    }
    if (data.containsKey('city_id')) {
      context.handle(
        _cityIdMeta,
        cityId.isAcceptableOrUnknown(data['city_id']!, _cityIdMeta),
      );
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    } else if (isInserting) {
      context.missing(_addressMeta);
    }
    if (data.containsKey('gps_location')) {
      context.handle(
        _gpsLocationMeta,
        gpsLocation.isAcceptableOrUnknown(
          data['gps_location']!,
          _gpsLocationMeta,
        ),
      );
    }
    if (data.containsKey('owner_name')) {
      context.handle(
        _ownerNameMeta,
        ownerName.isAcceptableOrUnknown(data['owner_name']!, _ownerNameMeta),
      );
    }
    if (data.containsKey('created_by_user')) {
      context.handle(
        _createdByUserMeta,
        createdByUser.isAcceptableOrUnknown(
          data['created_by_user']!,
          _createdByUserMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdByUserMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Agent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Agent(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      classificationId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}classification_id'],
      ),
      cityId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}city_id'],
      ),
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      )!,
      gpsLocation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gps_location'],
      ),
      shopPhoneNumbers: $AgentsTable.$convertershopPhoneNumbers.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}shop_phone_numbers'],
        )!,
      ),
      ownerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_name'],
      ),
      ownerPhoneNumbers: $AgentsTable.$converterownerPhoneNumbers.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}owner_phone_numbers'],
        )!,
      ),
      images: $AgentsTable.$converterimages.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}images'],
        )!,
      ),
      createdByUser: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_by_user'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $AgentsTable createAlias(String alias) {
    return $AgentsTable(attachedDatabase, alias);
  }

  static TypeConverter<List<String>, String> $convertershopPhoneNumbers =
      const JsonConverter();
  static TypeConverter<List<String>, String> $converterownerPhoneNumbers =
      const JsonConverter();
  static TypeConverter<List<String>, String> $converterimages =
      const JsonConverter();
}

class Agent extends DataClass implements Insertable<Agent> {
  final int id;
  final String name;
  final int? classificationId;
  final int? cityId;
  final String address;
  final String? gpsLocation;
  final List<String> shopPhoneNumbers;
  final String? ownerName;
  final List<String> ownerPhoneNumbers;
  final List<String> images;
  final int createdByUser;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Agent({
    required this.id,
    required this.name,
    this.classificationId,
    this.cityId,
    required this.address,
    this.gpsLocation,
    required this.shopPhoneNumbers,
    this.ownerName,
    required this.ownerPhoneNumbers,
    required this.images,
    required this.createdByUser,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || classificationId != null) {
      map['classification_id'] = Variable<int>(classificationId);
    }
    if (!nullToAbsent || cityId != null) {
      map['city_id'] = Variable<int>(cityId);
    }
    map['address'] = Variable<String>(address);
    if (!nullToAbsent || gpsLocation != null) {
      map['gps_location'] = Variable<String>(gpsLocation);
    }
    {
      map['shop_phone_numbers'] = Variable<String>(
        $AgentsTable.$convertershopPhoneNumbers.toSql(shopPhoneNumbers),
      );
    }
    if (!nullToAbsent || ownerName != null) {
      map['owner_name'] = Variable<String>(ownerName);
    }
    {
      map['owner_phone_numbers'] = Variable<String>(
        $AgentsTable.$converterownerPhoneNumbers.toSql(ownerPhoneNumbers),
      );
    }
    {
      map['images'] = Variable<String>(
        $AgentsTable.$converterimages.toSql(images),
      );
    }
    map['created_by_user'] = Variable<int>(createdByUser);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  AgentsCompanion toCompanion(bool nullToAbsent) {
    return AgentsCompanion(
      id: Value(id),
      name: Value(name),
      classificationId: classificationId == null && nullToAbsent
          ? const Value.absent()
          : Value(classificationId),
      cityId: cityId == null && nullToAbsent
          ? const Value.absent()
          : Value(cityId),
      address: Value(address),
      gpsLocation: gpsLocation == null && nullToAbsent
          ? const Value.absent()
          : Value(gpsLocation),
      shopPhoneNumbers: Value(shopPhoneNumbers),
      ownerName: ownerName == null && nullToAbsent
          ? const Value.absent()
          : Value(ownerName),
      ownerPhoneNumbers: Value(ownerPhoneNumbers),
      images: Value(images),
      createdByUser: Value(createdByUser),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Agent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Agent(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      classificationId: serializer.fromJson<int?>(json['classificationId']),
      cityId: serializer.fromJson<int?>(json['cityId']),
      address: serializer.fromJson<String>(json['address']),
      gpsLocation: serializer.fromJson<String?>(json['gpsLocation']),
      shopPhoneNumbers: serializer.fromJson<List<String>>(
        json['shopPhoneNumbers'],
      ),
      ownerName: serializer.fromJson<String?>(json['ownerName']),
      ownerPhoneNumbers: serializer.fromJson<List<String>>(
        json['ownerPhoneNumbers'],
      ),
      images: serializer.fromJson<List<String>>(json['images']),
      createdByUser: serializer.fromJson<int>(json['createdByUser']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'classificationId': serializer.toJson<int?>(classificationId),
      'cityId': serializer.toJson<int?>(cityId),
      'address': serializer.toJson<String>(address),
      'gpsLocation': serializer.toJson<String?>(gpsLocation),
      'shopPhoneNumbers': serializer.toJson<List<String>>(shopPhoneNumbers),
      'ownerName': serializer.toJson<String?>(ownerName),
      'ownerPhoneNumbers': serializer.toJson<List<String>>(ownerPhoneNumbers),
      'images': serializer.toJson<List<String>>(images),
      'createdByUser': serializer.toJson<int>(createdByUser),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Agent copyWith({
    int? id,
    String? name,
    Value<int?> classificationId = const Value.absent(),
    Value<int?> cityId = const Value.absent(),
    String? address,
    Value<String?> gpsLocation = const Value.absent(),
    List<String>? shopPhoneNumbers,
    Value<String?> ownerName = const Value.absent(),
    List<String>? ownerPhoneNumbers,
    List<String>? images,
    int? createdByUser,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Agent(
    id: id ?? this.id,
    name: name ?? this.name,
    classificationId: classificationId.present
        ? classificationId.value
        : this.classificationId,
    cityId: cityId.present ? cityId.value : this.cityId,
    address: address ?? this.address,
    gpsLocation: gpsLocation.present ? gpsLocation.value : this.gpsLocation,
    shopPhoneNumbers: shopPhoneNumbers ?? this.shopPhoneNumbers,
    ownerName: ownerName.present ? ownerName.value : this.ownerName,
    ownerPhoneNumbers: ownerPhoneNumbers ?? this.ownerPhoneNumbers,
    images: images ?? this.images,
    createdByUser: createdByUser ?? this.createdByUser,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Agent copyWithCompanion(AgentsCompanion data) {
    return Agent(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      classificationId: data.classificationId.present
          ? data.classificationId.value
          : this.classificationId,
      cityId: data.cityId.present ? data.cityId.value : this.cityId,
      address: data.address.present ? data.address.value : this.address,
      gpsLocation: data.gpsLocation.present
          ? data.gpsLocation.value
          : this.gpsLocation,
      shopPhoneNumbers: data.shopPhoneNumbers.present
          ? data.shopPhoneNumbers.value
          : this.shopPhoneNumbers,
      ownerName: data.ownerName.present ? data.ownerName.value : this.ownerName,
      ownerPhoneNumbers: data.ownerPhoneNumbers.present
          ? data.ownerPhoneNumbers.value
          : this.ownerPhoneNumbers,
      images: data.images.present ? data.images.value : this.images,
      createdByUser: data.createdByUser.present
          ? data.createdByUser.value
          : this.createdByUser,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Agent(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('classificationId: $classificationId, ')
          ..write('cityId: $cityId, ')
          ..write('address: $address, ')
          ..write('gpsLocation: $gpsLocation, ')
          ..write('shopPhoneNumbers: $shopPhoneNumbers, ')
          ..write('ownerName: $ownerName, ')
          ..write('ownerPhoneNumbers: $ownerPhoneNumbers, ')
          ..write('images: $images, ')
          ..write('createdByUser: $createdByUser, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    classificationId,
    cityId,
    address,
    gpsLocation,
    shopPhoneNumbers,
    ownerName,
    ownerPhoneNumbers,
    images,
    createdByUser,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Agent &&
          other.id == this.id &&
          other.name == this.name &&
          other.classificationId == this.classificationId &&
          other.cityId == this.cityId &&
          other.address == this.address &&
          other.gpsLocation == this.gpsLocation &&
          other.shopPhoneNumbers == this.shopPhoneNumbers &&
          other.ownerName == this.ownerName &&
          other.ownerPhoneNumbers == this.ownerPhoneNumbers &&
          other.images == this.images &&
          other.createdByUser == this.createdByUser &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class AgentsCompanion extends UpdateCompanion<Agent> {
  final Value<int> id;
  final Value<String> name;
  final Value<int?> classificationId;
  final Value<int?> cityId;
  final Value<String> address;
  final Value<String?> gpsLocation;
  final Value<List<String>> shopPhoneNumbers;
  final Value<String?> ownerName;
  final Value<List<String>> ownerPhoneNumbers;
  final Value<List<String>> images;
  final Value<int> createdByUser;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const AgentsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.classificationId = const Value.absent(),
    this.cityId = const Value.absent(),
    this.address = const Value.absent(),
    this.gpsLocation = const Value.absent(),
    this.shopPhoneNumbers = const Value.absent(),
    this.ownerName = const Value.absent(),
    this.ownerPhoneNumbers = const Value.absent(),
    this.images = const Value.absent(),
    this.createdByUser = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  AgentsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.classificationId = const Value.absent(),
    this.cityId = const Value.absent(),
    required String address,
    this.gpsLocation = const Value.absent(),
    required List<String> shopPhoneNumbers,
    this.ownerName = const Value.absent(),
    required List<String> ownerPhoneNumbers,
    required List<String> images,
    required int createdByUser,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : name = Value(name),
       address = Value(address),
       shopPhoneNumbers = Value(shopPhoneNumbers),
       ownerPhoneNumbers = Value(ownerPhoneNumbers),
       images = Value(images),
       createdByUser = Value(createdByUser);
  static Insertable<Agent> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? classificationId,
    Expression<int>? cityId,
    Expression<String>? address,
    Expression<String>? gpsLocation,
    Expression<String>? shopPhoneNumbers,
    Expression<String>? ownerName,
    Expression<String>? ownerPhoneNumbers,
    Expression<String>? images,
    Expression<int>? createdByUser,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (classificationId != null) 'classification_id': classificationId,
      if (cityId != null) 'city_id': cityId,
      if (address != null) 'address': address,
      if (gpsLocation != null) 'gps_location': gpsLocation,
      if (shopPhoneNumbers != null) 'shop_phone_numbers': shopPhoneNumbers,
      if (ownerName != null) 'owner_name': ownerName,
      if (ownerPhoneNumbers != null) 'owner_phone_numbers': ownerPhoneNumbers,
      if (images != null) 'images': images,
      if (createdByUser != null) 'created_by_user': createdByUser,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  AgentsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int?>? classificationId,
    Value<int?>? cityId,
    Value<String>? address,
    Value<String?>? gpsLocation,
    Value<List<String>>? shopPhoneNumbers,
    Value<String?>? ownerName,
    Value<List<String>>? ownerPhoneNumbers,
    Value<List<String>>? images,
    Value<int>? createdByUser,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return AgentsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      classificationId: classificationId ?? this.classificationId,
      cityId: cityId ?? this.cityId,
      address: address ?? this.address,
      gpsLocation: gpsLocation ?? this.gpsLocation,
      shopPhoneNumbers: shopPhoneNumbers ?? this.shopPhoneNumbers,
      ownerName: ownerName ?? this.ownerName,
      ownerPhoneNumbers: ownerPhoneNumbers ?? this.ownerPhoneNumbers,
      images: images ?? this.images,
      createdByUser: createdByUser ?? this.createdByUser,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (classificationId.present) {
      map['classification_id'] = Variable<int>(classificationId.value);
    }
    if (cityId.present) {
      map['city_id'] = Variable<int>(cityId.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (gpsLocation.present) {
      map['gps_location'] = Variable<String>(gpsLocation.value);
    }
    if (shopPhoneNumbers.present) {
      map['shop_phone_numbers'] = Variable<String>(
        $AgentsTable.$convertershopPhoneNumbers.toSql(shopPhoneNumbers.value),
      );
    }
    if (ownerName.present) {
      map['owner_name'] = Variable<String>(ownerName.value);
    }
    if (ownerPhoneNumbers.present) {
      map['owner_phone_numbers'] = Variable<String>(
        $AgentsTable.$converterownerPhoneNumbers.toSql(ownerPhoneNumbers.value),
      );
    }
    if (images.present) {
      map['images'] = Variable<String>(
        $AgentsTable.$converterimages.toSql(images.value),
      );
    }
    if (createdByUser.present) {
      map['created_by_user'] = Variable<int>(createdByUser.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AgentsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('classificationId: $classificationId, ')
          ..write('cityId: $cityId, ')
          ..write('address: $address, ')
          ..write('gpsLocation: $gpsLocation, ')
          ..write('shopPhoneNumbers: $shopPhoneNumbers, ')
          ..write('ownerName: $ownerName, ')
          ..write('ownerPhoneNumbers: $ownerPhoneNumbers, ')
          ..write('images: $images, ')
          ..write('createdByUser: $createdByUser, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $ClientEmployeesTable extends ClientEmployees
    with TableInfo<$ClientEmployeesTable, ClientEmployee> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClientEmployeesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _empRoleMeta = const VerificationMeta(
    'empRole',
  );
  @override
  late final GeneratedColumn<String> empRole = GeneratedColumn<String>(
    'emp_role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _clientIdMeta = const VerificationMeta(
    'clientId',
  );
  @override
  late final GeneratedColumn<int> clientId = GeneratedColumn<int>(
    'client_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _perviousClientIdMeta = const VerificationMeta(
    'perviousClientId',
  );
  @override
  late final GeneratedColumn<int> perviousClientId = GeneratedColumn<int>(
    'pervious_client_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _importantLevelMeta = const VerificationMeta(
    'importantLevel',
  );
  @override
  late final GeneratedColumn<int> importantLevel = GeneratedColumn<int>(
    'important_level',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String>
  phoneNumbers = GeneratedColumn<String>(
    'phone_numbers',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<List<String>>($ClientEmployeesTable.$converterphoneNumbers);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    empRole,
    clientId,
    perviousClientId,
    importantLevel,
    phoneNumbers,
    notes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'client_employees';
  @override
  VerificationContext validateIntegrity(
    Insertable<ClientEmployee> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('emp_role')) {
      context.handle(
        _empRoleMeta,
        empRole.isAcceptableOrUnknown(data['emp_role']!, _empRoleMeta),
      );
    } else if (isInserting) {
      context.missing(_empRoleMeta);
    }
    if (data.containsKey('client_id')) {
      context.handle(
        _clientIdMeta,
        clientId.isAcceptableOrUnknown(data['client_id']!, _clientIdMeta),
      );
    } else if (isInserting) {
      context.missing(_clientIdMeta);
    }
    if (data.containsKey('pervious_client_id')) {
      context.handle(
        _perviousClientIdMeta,
        perviousClientId.isAcceptableOrUnknown(
          data['pervious_client_id']!,
          _perviousClientIdMeta,
        ),
      );
    }
    if (data.containsKey('important_level')) {
      context.handle(
        _importantLevelMeta,
        importantLevel.isAcceptableOrUnknown(
          data['important_level']!,
          _importantLevelMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ClientEmployee map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ClientEmployee(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      empRole: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}emp_role'],
      )!,
      clientId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}client_id'],
      )!,
      perviousClientId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pervious_client_id'],
      ),
      importantLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}important_level'],
      )!,
      phoneNumbers: $ClientEmployeesTable.$converterphoneNumbers.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}phone_numbers'],
        )!,
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ClientEmployeesTable createAlias(String alias) {
    return $ClientEmployeesTable(attachedDatabase, alias);
  }

  static TypeConverter<List<String>, String> $converterphoneNumbers =
      const JsonConverter();
}

class ClientEmployee extends DataClass implements Insertable<ClientEmployee> {
  final int id;
  final String name;
  final String empRole;
  final int clientId;
  final int? perviousClientId;
  final int importantLevel;
  final List<String> phoneNumbers;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  const ClientEmployee({
    required this.id,
    required this.name,
    required this.empRole,
    required this.clientId,
    this.perviousClientId,
    required this.importantLevel,
    required this.phoneNumbers,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['emp_role'] = Variable<String>(empRole);
    map['client_id'] = Variable<int>(clientId);
    if (!nullToAbsent || perviousClientId != null) {
      map['pervious_client_id'] = Variable<int>(perviousClientId);
    }
    map['important_level'] = Variable<int>(importantLevel);
    {
      map['phone_numbers'] = Variable<String>(
        $ClientEmployeesTable.$converterphoneNumbers.toSql(phoneNumbers),
      );
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ClientEmployeesCompanion toCompanion(bool nullToAbsent) {
    return ClientEmployeesCompanion(
      id: Value(id),
      name: Value(name),
      empRole: Value(empRole),
      clientId: Value(clientId),
      perviousClientId: perviousClientId == null && nullToAbsent
          ? const Value.absent()
          : Value(perviousClientId),
      importantLevel: Value(importantLevel),
      phoneNumbers: Value(phoneNumbers),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ClientEmployee.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ClientEmployee(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      empRole: serializer.fromJson<String>(json['empRole']),
      clientId: serializer.fromJson<int>(json['clientId']),
      perviousClientId: serializer.fromJson<int?>(json['perviousClientId']),
      importantLevel: serializer.fromJson<int>(json['importantLevel']),
      phoneNumbers: serializer.fromJson<List<String>>(json['phoneNumbers']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'empRole': serializer.toJson<String>(empRole),
      'clientId': serializer.toJson<int>(clientId),
      'perviousClientId': serializer.toJson<int?>(perviousClientId),
      'importantLevel': serializer.toJson<int>(importantLevel),
      'phoneNumbers': serializer.toJson<List<String>>(phoneNumbers),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ClientEmployee copyWith({
    int? id,
    String? name,
    String? empRole,
    int? clientId,
    Value<int?> perviousClientId = const Value.absent(),
    int? importantLevel,
    List<String>? phoneNumbers,
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => ClientEmployee(
    id: id ?? this.id,
    name: name ?? this.name,
    empRole: empRole ?? this.empRole,
    clientId: clientId ?? this.clientId,
    perviousClientId: perviousClientId.present
        ? perviousClientId.value
        : this.perviousClientId,
    importantLevel: importantLevel ?? this.importantLevel,
    phoneNumbers: phoneNumbers ?? this.phoneNumbers,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ClientEmployee copyWithCompanion(ClientEmployeesCompanion data) {
    return ClientEmployee(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      empRole: data.empRole.present ? data.empRole.value : this.empRole,
      clientId: data.clientId.present ? data.clientId.value : this.clientId,
      perviousClientId: data.perviousClientId.present
          ? data.perviousClientId.value
          : this.perviousClientId,
      importantLevel: data.importantLevel.present
          ? data.importantLevel.value
          : this.importantLevel,
      phoneNumbers: data.phoneNumbers.present
          ? data.phoneNumbers.value
          : this.phoneNumbers,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ClientEmployee(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('empRole: $empRole, ')
          ..write('clientId: $clientId, ')
          ..write('perviousClientId: $perviousClientId, ')
          ..write('importantLevel: $importantLevel, ')
          ..write('phoneNumbers: $phoneNumbers, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    empRole,
    clientId,
    perviousClientId,
    importantLevel,
    phoneNumbers,
    notes,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClientEmployee &&
          other.id == this.id &&
          other.name == this.name &&
          other.empRole == this.empRole &&
          other.clientId == this.clientId &&
          other.perviousClientId == this.perviousClientId &&
          other.importantLevel == this.importantLevel &&
          other.phoneNumbers == this.phoneNumbers &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ClientEmployeesCompanion extends UpdateCompanion<ClientEmployee> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> empRole;
  final Value<int> clientId;
  final Value<int?> perviousClientId;
  final Value<int> importantLevel;
  final Value<List<String>> phoneNumbers;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const ClientEmployeesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.empRole = const Value.absent(),
    this.clientId = const Value.absent(),
    this.perviousClientId = const Value.absent(),
    this.importantLevel = const Value.absent(),
    this.phoneNumbers = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ClientEmployeesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String empRole,
    required int clientId,
    this.perviousClientId = const Value.absent(),
    this.importantLevel = const Value.absent(),
    required List<String> phoneNumbers,
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : name = Value(name),
       empRole = Value(empRole),
       clientId = Value(clientId),
       phoneNumbers = Value(phoneNumbers);
  static Insertable<ClientEmployee> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? empRole,
    Expression<int>? clientId,
    Expression<int>? perviousClientId,
    Expression<int>? importantLevel,
    Expression<String>? phoneNumbers,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (empRole != null) 'emp_role': empRole,
      if (clientId != null) 'client_id': clientId,
      if (perviousClientId != null) 'pervious_client_id': perviousClientId,
      if (importantLevel != null) 'important_level': importantLevel,
      if (phoneNumbers != null) 'phone_numbers': phoneNumbers,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ClientEmployeesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? empRole,
    Value<int>? clientId,
    Value<int?>? perviousClientId,
    Value<int>? importantLevel,
    Value<List<String>>? phoneNumbers,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return ClientEmployeesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      empRole: empRole ?? this.empRole,
      clientId: clientId ?? this.clientId,
      perviousClientId: perviousClientId ?? this.perviousClientId,
      importantLevel: importantLevel ?? this.importantLevel,
      phoneNumbers: phoneNumbers ?? this.phoneNumbers,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (empRole.present) {
      map['emp_role'] = Variable<String>(empRole.value);
    }
    if (clientId.present) {
      map['client_id'] = Variable<int>(clientId.value);
    }
    if (perviousClientId.present) {
      map['pervious_client_id'] = Variable<int>(perviousClientId.value);
    }
    if (importantLevel.present) {
      map['important_level'] = Variable<int>(importantLevel.value);
    }
    if (phoneNumbers.present) {
      map['phone_numbers'] = Variable<String>(
        $ClientEmployeesTable.$converterphoneNumbers.toSql(phoneNumbers.value),
      );
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClientEmployeesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('empRole: $empRole, ')
          ..write('clientId: $clientId, ')
          ..write('perviousClientId: $perviousClientId, ')
          ..write('importantLevel: $importantLevel, ')
          ..write('phoneNumbers: $phoneNumbers, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $BranchesTable extends Branches with TableInfo<$BranchesTable, Branch> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BranchesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _clientIdMeta = const VerificationMeta(
    'clientId',
  );
  @override
  late final GeneratedColumn<int> clientId = GeneratedColumn<int>(
    'client_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _agentIdMeta = const VerificationMeta(
    'agentId',
  );
  @override
  late final GeneratedColumn<int> agentId = GeneratedColumn<int>(
    'agent_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gpsLocationMeta = const VerificationMeta(
    'gpsLocation',
  );
  @override
  late final GeneratedColumn<String> gpsLocation = GeneratedColumn<String>(
    'gps_location',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cityIdMeta = const VerificationMeta('cityId');
  @override
  late final GeneratedColumn<int> cityId = GeneratedColumn<int>(
    'city_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String>
  branchPhoneNumbers = GeneratedColumn<String>(
    'branch_phone_numbers',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<List<String>>($BranchesTable.$converterbranchPhoneNumbers);
  static const VerificationMeta _mangerNameMeta = const VerificationMeta(
    'mangerName',
  );
  @override
  late final GeneratedColumn<String> mangerName = GeneratedColumn<String>(
    'manger_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String>
  mangerPhoneNumbers = GeneratedColumn<String>(
    'manger_phone_numbers',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<List<String>>($BranchesTable.$convertermangerPhoneNumbers);
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> images =
      GeneratedColumn<String>(
        'images',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<List<String>>($BranchesTable.$converterimages);
  static const VerificationMeta _createdByUserMeta = const VerificationMeta(
    'createdByUser',
  );
  @override
  late final GeneratedColumn<int> createdByUser = GeneratedColumn<int>(
    'created_by_user',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    clientId,
    agentId,
    address,
    gpsLocation,
    cityId,
    branchPhoneNumbers,
    mangerName,
    mangerPhoneNumbers,
    images,
    createdByUser,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'branches';
  @override
  VerificationContext validateIntegrity(
    Insertable<Branch> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('client_id')) {
      context.handle(
        _clientIdMeta,
        clientId.isAcceptableOrUnknown(data['client_id']!, _clientIdMeta),
      );
    } else if (isInserting) {
      context.missing(_clientIdMeta);
    }
    if (data.containsKey('agent_id')) {
      context.handle(
        _agentIdMeta,
        agentId.isAcceptableOrUnknown(data['agent_id']!, _agentIdMeta),
      );
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    } else if (isInserting) {
      context.missing(_addressMeta);
    }
    if (data.containsKey('gps_location')) {
      context.handle(
        _gpsLocationMeta,
        gpsLocation.isAcceptableOrUnknown(
          data['gps_location']!,
          _gpsLocationMeta,
        ),
      );
    }
    if (data.containsKey('city_id')) {
      context.handle(
        _cityIdMeta,
        cityId.isAcceptableOrUnknown(data['city_id']!, _cityIdMeta),
      );
    }
    if (data.containsKey('manger_name')) {
      context.handle(
        _mangerNameMeta,
        mangerName.isAcceptableOrUnknown(data['manger_name']!, _mangerNameMeta),
      );
    }
    if (data.containsKey('created_by_user')) {
      context.handle(
        _createdByUserMeta,
        createdByUser.isAcceptableOrUnknown(
          data['created_by_user']!,
          _createdByUserMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdByUserMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Branch map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Branch(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      clientId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}client_id'],
      )!,
      agentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}agent_id'],
      ),
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      )!,
      gpsLocation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gps_location'],
      ),
      cityId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}city_id'],
      ),
      branchPhoneNumbers: $BranchesTable.$converterbranchPhoneNumbers.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}branch_phone_numbers'],
        )!,
      ),
      mangerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}manger_name'],
      ),
      mangerPhoneNumbers: $BranchesTable.$convertermangerPhoneNumbers.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}manger_phone_numbers'],
        )!,
      ),
      images: $BranchesTable.$converterimages.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}images'],
        )!,
      ),
      createdByUser: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_by_user'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $BranchesTable createAlias(String alias) {
    return $BranchesTable(attachedDatabase, alias);
  }

  static TypeConverter<List<String>, String> $converterbranchPhoneNumbers =
      const JsonConverter();
  static TypeConverter<List<String>, String> $convertermangerPhoneNumbers =
      const JsonConverter();
  static TypeConverter<List<String>, String> $converterimages =
      const JsonConverter();
}

class Branch extends DataClass implements Insertable<Branch> {
  final int id;
  final String name;
  final int clientId;
  final int? agentId;
  final String address;
  final String? gpsLocation;
  final int? cityId;
  final List<String> branchPhoneNumbers;
  final String? mangerName;
  final List<String> mangerPhoneNumbers;
  final List<String> images;
  final int createdByUser;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Branch({
    required this.id,
    required this.name,
    required this.clientId,
    this.agentId,
    required this.address,
    this.gpsLocation,
    this.cityId,
    required this.branchPhoneNumbers,
    this.mangerName,
    required this.mangerPhoneNumbers,
    required this.images,
    required this.createdByUser,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['client_id'] = Variable<int>(clientId);
    if (!nullToAbsent || agentId != null) {
      map['agent_id'] = Variable<int>(agentId);
    }
    map['address'] = Variable<String>(address);
    if (!nullToAbsent || gpsLocation != null) {
      map['gps_location'] = Variable<String>(gpsLocation);
    }
    if (!nullToAbsent || cityId != null) {
      map['city_id'] = Variable<int>(cityId);
    }
    {
      map['branch_phone_numbers'] = Variable<String>(
        $BranchesTable.$converterbranchPhoneNumbers.toSql(branchPhoneNumbers),
      );
    }
    if (!nullToAbsent || mangerName != null) {
      map['manger_name'] = Variable<String>(mangerName);
    }
    {
      map['manger_phone_numbers'] = Variable<String>(
        $BranchesTable.$convertermangerPhoneNumbers.toSql(mangerPhoneNumbers),
      );
    }
    {
      map['images'] = Variable<String>(
        $BranchesTable.$converterimages.toSql(images),
      );
    }
    map['created_by_user'] = Variable<int>(createdByUser);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  BranchesCompanion toCompanion(bool nullToAbsent) {
    return BranchesCompanion(
      id: Value(id),
      name: Value(name),
      clientId: Value(clientId),
      agentId: agentId == null && nullToAbsent
          ? const Value.absent()
          : Value(agentId),
      address: Value(address),
      gpsLocation: gpsLocation == null && nullToAbsent
          ? const Value.absent()
          : Value(gpsLocation),
      cityId: cityId == null && nullToAbsent
          ? const Value.absent()
          : Value(cityId),
      branchPhoneNumbers: Value(branchPhoneNumbers),
      mangerName: mangerName == null && nullToAbsent
          ? const Value.absent()
          : Value(mangerName),
      mangerPhoneNumbers: Value(mangerPhoneNumbers),
      images: Value(images),
      createdByUser: Value(createdByUser),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Branch.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Branch(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      clientId: serializer.fromJson<int>(json['clientId']),
      agentId: serializer.fromJson<int?>(json['agentId']),
      address: serializer.fromJson<String>(json['address']),
      gpsLocation: serializer.fromJson<String?>(json['gpsLocation']),
      cityId: serializer.fromJson<int?>(json['cityId']),
      branchPhoneNumbers: serializer.fromJson<List<String>>(
        json['branchPhoneNumbers'],
      ),
      mangerName: serializer.fromJson<String?>(json['mangerName']),
      mangerPhoneNumbers: serializer.fromJson<List<String>>(
        json['mangerPhoneNumbers'],
      ),
      images: serializer.fromJson<List<String>>(json['images']),
      createdByUser: serializer.fromJson<int>(json['createdByUser']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'clientId': serializer.toJson<int>(clientId),
      'agentId': serializer.toJson<int?>(agentId),
      'address': serializer.toJson<String>(address),
      'gpsLocation': serializer.toJson<String?>(gpsLocation),
      'cityId': serializer.toJson<int?>(cityId),
      'branchPhoneNumbers': serializer.toJson<List<String>>(branchPhoneNumbers),
      'mangerName': serializer.toJson<String?>(mangerName),
      'mangerPhoneNumbers': serializer.toJson<List<String>>(mangerPhoneNumbers),
      'images': serializer.toJson<List<String>>(images),
      'createdByUser': serializer.toJson<int>(createdByUser),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Branch copyWith({
    int? id,
    String? name,
    int? clientId,
    Value<int?> agentId = const Value.absent(),
    String? address,
    Value<String?> gpsLocation = const Value.absent(),
    Value<int?> cityId = const Value.absent(),
    List<String>? branchPhoneNumbers,
    Value<String?> mangerName = const Value.absent(),
    List<String>? mangerPhoneNumbers,
    List<String>? images,
    int? createdByUser,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Branch(
    id: id ?? this.id,
    name: name ?? this.name,
    clientId: clientId ?? this.clientId,
    agentId: agentId.present ? agentId.value : this.agentId,
    address: address ?? this.address,
    gpsLocation: gpsLocation.present ? gpsLocation.value : this.gpsLocation,
    cityId: cityId.present ? cityId.value : this.cityId,
    branchPhoneNumbers: branchPhoneNumbers ?? this.branchPhoneNumbers,
    mangerName: mangerName.present ? mangerName.value : this.mangerName,
    mangerPhoneNumbers: mangerPhoneNumbers ?? this.mangerPhoneNumbers,
    images: images ?? this.images,
    createdByUser: createdByUser ?? this.createdByUser,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Branch copyWithCompanion(BranchesCompanion data) {
    return Branch(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      clientId: data.clientId.present ? data.clientId.value : this.clientId,
      agentId: data.agentId.present ? data.agentId.value : this.agentId,
      address: data.address.present ? data.address.value : this.address,
      gpsLocation: data.gpsLocation.present
          ? data.gpsLocation.value
          : this.gpsLocation,
      cityId: data.cityId.present ? data.cityId.value : this.cityId,
      branchPhoneNumbers: data.branchPhoneNumbers.present
          ? data.branchPhoneNumbers.value
          : this.branchPhoneNumbers,
      mangerName: data.mangerName.present
          ? data.mangerName.value
          : this.mangerName,
      mangerPhoneNumbers: data.mangerPhoneNumbers.present
          ? data.mangerPhoneNumbers.value
          : this.mangerPhoneNumbers,
      images: data.images.present ? data.images.value : this.images,
      createdByUser: data.createdByUser.present
          ? data.createdByUser.value
          : this.createdByUser,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Branch(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('clientId: $clientId, ')
          ..write('agentId: $agentId, ')
          ..write('address: $address, ')
          ..write('gpsLocation: $gpsLocation, ')
          ..write('cityId: $cityId, ')
          ..write('branchPhoneNumbers: $branchPhoneNumbers, ')
          ..write('mangerName: $mangerName, ')
          ..write('mangerPhoneNumbers: $mangerPhoneNumbers, ')
          ..write('images: $images, ')
          ..write('createdByUser: $createdByUser, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    clientId,
    agentId,
    address,
    gpsLocation,
    cityId,
    branchPhoneNumbers,
    mangerName,
    mangerPhoneNumbers,
    images,
    createdByUser,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Branch &&
          other.id == this.id &&
          other.name == this.name &&
          other.clientId == this.clientId &&
          other.agentId == this.agentId &&
          other.address == this.address &&
          other.gpsLocation == this.gpsLocation &&
          other.cityId == this.cityId &&
          other.branchPhoneNumbers == this.branchPhoneNumbers &&
          other.mangerName == this.mangerName &&
          other.mangerPhoneNumbers == this.mangerPhoneNumbers &&
          other.images == this.images &&
          other.createdByUser == this.createdByUser &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class BranchesCompanion extends UpdateCompanion<Branch> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> clientId;
  final Value<int?> agentId;
  final Value<String> address;
  final Value<String?> gpsLocation;
  final Value<int?> cityId;
  final Value<List<String>> branchPhoneNumbers;
  final Value<String?> mangerName;
  final Value<List<String>> mangerPhoneNumbers;
  final Value<List<String>> images;
  final Value<int> createdByUser;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const BranchesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.clientId = const Value.absent(),
    this.agentId = const Value.absent(),
    this.address = const Value.absent(),
    this.gpsLocation = const Value.absent(),
    this.cityId = const Value.absent(),
    this.branchPhoneNumbers = const Value.absent(),
    this.mangerName = const Value.absent(),
    this.mangerPhoneNumbers = const Value.absent(),
    this.images = const Value.absent(),
    this.createdByUser = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  BranchesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int clientId,
    this.agentId = const Value.absent(),
    required String address,
    this.gpsLocation = const Value.absent(),
    this.cityId = const Value.absent(),
    required List<String> branchPhoneNumbers,
    this.mangerName = const Value.absent(),
    required List<String> mangerPhoneNumbers,
    required List<String> images,
    required int createdByUser,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : name = Value(name),
       clientId = Value(clientId),
       address = Value(address),
       branchPhoneNumbers = Value(branchPhoneNumbers),
       mangerPhoneNumbers = Value(mangerPhoneNumbers),
       images = Value(images),
       createdByUser = Value(createdByUser);
  static Insertable<Branch> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? clientId,
    Expression<int>? agentId,
    Expression<String>? address,
    Expression<String>? gpsLocation,
    Expression<int>? cityId,
    Expression<String>? branchPhoneNumbers,
    Expression<String>? mangerName,
    Expression<String>? mangerPhoneNumbers,
    Expression<String>? images,
    Expression<int>? createdByUser,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (clientId != null) 'client_id': clientId,
      if (agentId != null) 'agent_id': agentId,
      if (address != null) 'address': address,
      if (gpsLocation != null) 'gps_location': gpsLocation,
      if (cityId != null) 'city_id': cityId,
      if (branchPhoneNumbers != null)
        'branch_phone_numbers': branchPhoneNumbers,
      if (mangerName != null) 'manger_name': mangerName,
      if (mangerPhoneNumbers != null)
        'manger_phone_numbers': mangerPhoneNumbers,
      if (images != null) 'images': images,
      if (createdByUser != null) 'created_by_user': createdByUser,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  BranchesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int>? clientId,
    Value<int?>? agentId,
    Value<String>? address,
    Value<String?>? gpsLocation,
    Value<int?>? cityId,
    Value<List<String>>? branchPhoneNumbers,
    Value<String?>? mangerName,
    Value<List<String>>? mangerPhoneNumbers,
    Value<List<String>>? images,
    Value<int>? createdByUser,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return BranchesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      clientId: clientId ?? this.clientId,
      agentId: agentId ?? this.agentId,
      address: address ?? this.address,
      gpsLocation: gpsLocation ?? this.gpsLocation,
      cityId: cityId ?? this.cityId,
      branchPhoneNumbers: branchPhoneNumbers ?? this.branchPhoneNumbers,
      mangerName: mangerName ?? this.mangerName,
      mangerPhoneNumbers: mangerPhoneNumbers ?? this.mangerPhoneNumbers,
      images: images ?? this.images,
      createdByUser: createdByUser ?? this.createdByUser,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (clientId.present) {
      map['client_id'] = Variable<int>(clientId.value);
    }
    if (agentId.present) {
      map['agent_id'] = Variable<int>(agentId.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (gpsLocation.present) {
      map['gps_location'] = Variable<String>(gpsLocation.value);
    }
    if (cityId.present) {
      map['city_id'] = Variable<int>(cityId.value);
    }
    if (branchPhoneNumbers.present) {
      map['branch_phone_numbers'] = Variable<String>(
        $BranchesTable.$converterbranchPhoneNumbers.toSql(
          branchPhoneNumbers.value,
        ),
      );
    }
    if (mangerName.present) {
      map['manger_name'] = Variable<String>(mangerName.value);
    }
    if (mangerPhoneNumbers.present) {
      map['manger_phone_numbers'] = Variable<String>(
        $BranchesTable.$convertermangerPhoneNumbers.toSql(
          mangerPhoneNumbers.value,
        ),
      );
    }
    if (images.present) {
      map['images'] = Variable<String>(
        $BranchesTable.$converterimages.toSql(images.value),
      );
    }
    if (createdByUser.present) {
      map['created_by_user'] = Variable<int>(createdByUser.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BranchesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('clientId: $clientId, ')
          ..write('agentId: $agentId, ')
          ..write('address: $address, ')
          ..write('gpsLocation: $gpsLocation, ')
          ..write('cityId: $cityId, ')
          ..write('branchPhoneNumbers: $branchPhoneNumbers, ')
          ..write('mangerName: $mangerName, ')
          ..write('mangerPhoneNumbers: $mangerPhoneNumbers, ')
          ..write('images: $images, ')
          ..write('createdByUser: $createdByUser, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $CampaignsTable extends Campaigns
    with TableInfo<$CampaignsTable, Campaign> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CampaignsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<DateTime> endDate = GeneratedColumn<DateTime>(
    'end_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('active'),
  );
  static const VerificationMeta _targetMeta = const VerificationMeta('target');
  @override
  late final GeneratedColumn<int> target = GeneratedColumn<int>(
    'target',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    description,
    startDate,
    endDate,
    status,
    target,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'campaigns';
  @override
  VerificationContext validateIntegrity(
    Insertable<Campaign> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(
        _endDateMeta,
        endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta),
      );
    } else if (isInserting) {
      context.missing(_endDateMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('target')) {
      context.handle(
        _targetMeta,
        target.isAcceptableOrUnknown(data['target']!, _targetMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Campaign map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Campaign(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      )!,
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_date'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      target: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $CampaignsTable createAlias(String alias) {
    return $CampaignsTable(attachedDatabase, alias);
  }
}

class Campaign extends DataClass implements Insertable<Campaign> {
  final int id;
  final String title;
  final String description;
  final DateTime startDate;
  final DateTime endDate;
  final String status;
  final int target;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Campaign({
    required this.id,
    required this.title,
    required this.description,
    required this.startDate,
    required this.endDate,
    required this.status,
    required this.target,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['description'] = Variable<String>(description);
    map['start_date'] = Variable<DateTime>(startDate);
    map['end_date'] = Variable<DateTime>(endDate);
    map['status'] = Variable<String>(status);
    map['target'] = Variable<int>(target);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  CampaignsCompanion toCompanion(bool nullToAbsent) {
    return CampaignsCompanion(
      id: Value(id),
      title: Value(title),
      description: Value(description),
      startDate: Value(startDate),
      endDate: Value(endDate),
      status: Value(status),
      target: Value(target),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Campaign.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Campaign(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String>(json['description']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      endDate: serializer.fromJson<DateTime>(json['endDate']),
      status: serializer.fromJson<String>(json['status']),
      target: serializer.fromJson<int>(json['target']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String>(description),
      'startDate': serializer.toJson<DateTime>(startDate),
      'endDate': serializer.toJson<DateTime>(endDate),
      'status': serializer.toJson<String>(status),
      'target': serializer.toJson<int>(target),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Campaign copyWith({
    int? id,
    String? title,
    String? description,
    DateTime? startDate,
    DateTime? endDate,
    String? status,
    int? target,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Campaign(
    id: id ?? this.id,
    title: title ?? this.title,
    description: description ?? this.description,
    startDate: startDate ?? this.startDate,
    endDate: endDate ?? this.endDate,
    status: status ?? this.status,
    target: target ?? this.target,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Campaign copyWithCompanion(CampaignsCompanion data) {
    return Campaign(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      status: data.status.present ? data.status.value : this.status,
      target: data.target.present ? data.target.value : this.target,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Campaign(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('status: $status, ')
          ..write('target: $target, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    description,
    startDate,
    endDate,
    status,
    target,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Campaign &&
          other.id == this.id &&
          other.title == this.title &&
          other.description == this.description &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.status == this.status &&
          other.target == this.target &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class CampaignsCompanion extends UpdateCompanion<Campaign> {
  final Value<int> id;
  final Value<String> title;
  final Value<String> description;
  final Value<DateTime> startDate;
  final Value<DateTime> endDate;
  final Value<String> status;
  final Value<int> target;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const CampaignsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.status = const Value.absent(),
    this.target = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  CampaignsCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required String description,
    required DateTime startDate,
    required DateTime endDate,
    this.status = const Value.absent(),
    this.target = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : title = Value(title),
       description = Value(description),
       startDate = Value(startDate),
       endDate = Value(endDate);
  static Insertable<Campaign> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? description,
    Expression<DateTime>? startDate,
    Expression<DateTime>? endDate,
    Expression<String>? status,
    Expression<int>? target,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (status != null) 'status': status,
      if (target != null) 'target': target,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  CampaignsCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<String>? description,
    Value<DateTime>? startDate,
    Value<DateTime>? endDate,
    Value<String>? status,
    Value<int>? target,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return CampaignsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      status: status ?? this.status,
      target: target ?? this.target,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<DateTime>(endDate.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (target.present) {
      map['target'] = Variable<int>(target.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CampaignsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('status: $status, ')
          ..write('target: $target, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $TasksTable extends Tasks with TableInfo<$TasksTable, Task> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TasksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _campaignIdMeta = const VerificationMeta(
    'campaignId',
  );
  @override
  late final GeneratedColumn<int> campaignId = GeneratedColumn<int>(
    'campaign_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _clientIdMeta = const VerificationMeta(
    'clientId',
  );
  @override
  late final GeneratedColumn<int> clientId = GeneratedColumn<int>(
    'client_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dueDateMeta = const VerificationMeta(
    'dueDate',
  );
  @override
  late final GeneratedColumn<DateTime> dueDate = GeneratedColumn<DateTime>(
    'due_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _priorityMeta = const VerificationMeta(
    'priority',
  );
  @override
  late final GeneratedColumn<String> priority = GeneratedColumn<String>(
    'priority',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('medium'),
  );
  static const VerificationMeta _progressMeta = const VerificationMeta(
    'progress',
  );
  @override
  late final GeneratedColumn<double> progress = GeneratedColumn<double>(
    'progress',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    description,
    campaignId,
    clientId,
    dueDate,
    status,
    priority,
    progress,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tasks';
  @override
  VerificationContext validateIntegrity(
    Insertable<Task> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('campaign_id')) {
      context.handle(
        _campaignIdMeta,
        campaignId.isAcceptableOrUnknown(data['campaign_id']!, _campaignIdMeta),
      );
    }
    if (data.containsKey('client_id')) {
      context.handle(
        _clientIdMeta,
        clientId.isAcceptableOrUnknown(data['client_id']!, _clientIdMeta),
      );
    }
    if (data.containsKey('due_date')) {
      context.handle(
        _dueDateMeta,
        dueDate.isAcceptableOrUnknown(data['due_date']!, _dueDateMeta),
      );
    } else if (isInserting) {
      context.missing(_dueDateMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('priority')) {
      context.handle(
        _priorityMeta,
        priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta),
      );
    }
    if (data.containsKey('progress')) {
      context.handle(
        _progressMeta,
        progress.isAcceptableOrUnknown(data['progress']!, _progressMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Task map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Task(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      campaignId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}campaign_id'],
      ),
      clientId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}client_id'],
      ),
      dueDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}due_date'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      priority: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}priority'],
      )!,
      progress: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}progress'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $TasksTable createAlias(String alias) {
    return $TasksTable(attachedDatabase, alias);
  }
}

class Task extends DataClass implements Insertable<Task> {
  final int id;
  final String title;
  final String? description;
  final int? campaignId;
  final int? clientId;
  final DateTime dueDate;
  final String status;
  final String priority;
  final double progress;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Task({
    required this.id,
    required this.title,
    this.description,
    this.campaignId,
    this.clientId,
    required this.dueDate,
    required this.status,
    required this.priority,
    required this.progress,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || campaignId != null) {
      map['campaign_id'] = Variable<int>(campaignId);
    }
    if (!nullToAbsent || clientId != null) {
      map['client_id'] = Variable<int>(clientId);
    }
    map['due_date'] = Variable<DateTime>(dueDate);
    map['status'] = Variable<String>(status);
    map['priority'] = Variable<String>(priority);
    map['progress'] = Variable<double>(progress);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  TasksCompanion toCompanion(bool nullToAbsent) {
    return TasksCompanion(
      id: Value(id),
      title: Value(title),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      campaignId: campaignId == null && nullToAbsent
          ? const Value.absent()
          : Value(campaignId),
      clientId: clientId == null && nullToAbsent
          ? const Value.absent()
          : Value(clientId),
      dueDate: Value(dueDate),
      status: Value(status),
      priority: Value(priority),
      progress: Value(progress),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Task.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Task(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String?>(json['description']),
      campaignId: serializer.fromJson<int?>(json['campaignId']),
      clientId: serializer.fromJson<int?>(json['clientId']),
      dueDate: serializer.fromJson<DateTime>(json['dueDate']),
      status: serializer.fromJson<String>(json['status']),
      priority: serializer.fromJson<String>(json['priority']),
      progress: serializer.fromJson<double>(json['progress']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String?>(description),
      'campaignId': serializer.toJson<int?>(campaignId),
      'clientId': serializer.toJson<int?>(clientId),
      'dueDate': serializer.toJson<DateTime>(dueDate),
      'status': serializer.toJson<String>(status),
      'priority': serializer.toJson<String>(priority),
      'progress': serializer.toJson<double>(progress),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Task copyWith({
    int? id,
    String? title,
    Value<String?> description = const Value.absent(),
    Value<int?> campaignId = const Value.absent(),
    Value<int?> clientId = const Value.absent(),
    DateTime? dueDate,
    String? status,
    String? priority,
    double? progress,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Task(
    id: id ?? this.id,
    title: title ?? this.title,
    description: description.present ? description.value : this.description,
    campaignId: campaignId.present ? campaignId.value : this.campaignId,
    clientId: clientId.present ? clientId.value : this.clientId,
    dueDate: dueDate ?? this.dueDate,
    status: status ?? this.status,
    priority: priority ?? this.priority,
    progress: progress ?? this.progress,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Task copyWithCompanion(TasksCompanion data) {
    return Task(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      campaignId: data.campaignId.present
          ? data.campaignId.value
          : this.campaignId,
      clientId: data.clientId.present ? data.clientId.value : this.clientId,
      dueDate: data.dueDate.present ? data.dueDate.value : this.dueDate,
      status: data.status.present ? data.status.value : this.status,
      priority: data.priority.present ? data.priority.value : this.priority,
      progress: data.progress.present ? data.progress.value : this.progress,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Task(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('campaignId: $campaignId, ')
          ..write('clientId: $clientId, ')
          ..write('dueDate: $dueDate, ')
          ..write('status: $status, ')
          ..write('priority: $priority, ')
          ..write('progress: $progress, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    description,
    campaignId,
    clientId,
    dueDate,
    status,
    priority,
    progress,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Task &&
          other.id == this.id &&
          other.title == this.title &&
          other.description == this.description &&
          other.campaignId == this.campaignId &&
          other.clientId == this.clientId &&
          other.dueDate == this.dueDate &&
          other.status == this.status &&
          other.priority == this.priority &&
          other.progress == this.progress &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class TasksCompanion extends UpdateCompanion<Task> {
  final Value<int> id;
  final Value<String> title;
  final Value<String?> description;
  final Value<int?> campaignId;
  final Value<int?> clientId;
  final Value<DateTime> dueDate;
  final Value<String> status;
  final Value<String> priority;
  final Value<double> progress;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const TasksCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.campaignId = const Value.absent(),
    this.clientId = const Value.absent(),
    this.dueDate = const Value.absent(),
    this.status = const Value.absent(),
    this.priority = const Value.absent(),
    this.progress = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  TasksCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    this.description = const Value.absent(),
    this.campaignId = const Value.absent(),
    this.clientId = const Value.absent(),
    required DateTime dueDate,
    this.status = const Value.absent(),
    this.priority = const Value.absent(),
    this.progress = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : title = Value(title),
       dueDate = Value(dueDate);
  static Insertable<Task> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? description,
    Expression<int>? campaignId,
    Expression<int>? clientId,
    Expression<DateTime>? dueDate,
    Expression<String>? status,
    Expression<String>? priority,
    Expression<double>? progress,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (campaignId != null) 'campaign_id': campaignId,
      if (clientId != null) 'client_id': clientId,
      if (dueDate != null) 'due_date': dueDate,
      if (status != null) 'status': status,
      if (priority != null) 'priority': priority,
      if (progress != null) 'progress': progress,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  TasksCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<String?>? description,
    Value<int?>? campaignId,
    Value<int?>? clientId,
    Value<DateTime>? dueDate,
    Value<String>? status,
    Value<String>? priority,
    Value<double>? progress,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return TasksCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      campaignId: campaignId ?? this.campaignId,
      clientId: clientId ?? this.clientId,
      dueDate: dueDate ?? this.dueDate,
      status: status ?? this.status,
      priority: priority ?? this.priority,
      progress: progress ?? this.progress,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (campaignId.present) {
      map['campaign_id'] = Variable<int>(campaignId.value);
    }
    if (clientId.present) {
      map['client_id'] = Variable<int>(clientId.value);
    }
    if (dueDate.present) {
      map['due_date'] = Variable<DateTime>(dueDate.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (priority.present) {
      map['priority'] = Variable<String>(priority.value);
    }
    if (progress.present) {
      map['progress'] = Variable<double>(progress.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TasksCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('campaignId: $campaignId, ')
          ..write('clientId: $clientId, ')
          ..write('dueDate: $dueDate, ')
          ..write('status: $status, ')
          ..write('priority: $priority, ')
          ..write('progress: $progress, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ClassificationsTable classifications = $ClassificationsTable(
    this,
  );
  late final $CitiesTable cities = $CitiesTable(this);
  late final $ClientsTable clients = $ClientsTable(this);
  late final $AgentsTable agents = $AgentsTable(this);
  late final $ClientEmployeesTable clientEmployees = $ClientEmployeesTable(
    this,
  );
  late final $BranchesTable branches = $BranchesTable(this);
  late final $CampaignsTable campaigns = $CampaignsTable(this);
  late final $TasksTable tasks = $TasksTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    classifications,
    cities,
    clients,
    agents,
    clientEmployees,
    branches,
    campaigns,
    tasks,
  ];
}

typedef $$ClassificationsTableCreateCompanionBuilder =
    ClassificationsCompanion Function({Value<int> id, required String name});
typedef $$ClassificationsTableUpdateCompanionBuilder =
    ClassificationsCompanion Function({Value<int> id, Value<String> name});

class $$ClassificationsTableFilterComposer
    extends Composer<_$AppDatabase, $ClassificationsTable> {
  $$ClassificationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ClassificationsTableOrderingComposer
    extends Composer<_$AppDatabase, $ClassificationsTable> {
  $$ClassificationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ClassificationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ClassificationsTable> {
  $$ClassificationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);
}

class $$ClassificationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ClassificationsTable,
          Classification,
          $$ClassificationsTableFilterComposer,
          $$ClassificationsTableOrderingComposer,
          $$ClassificationsTableAnnotationComposer,
          $$ClassificationsTableCreateCompanionBuilder,
          $$ClassificationsTableUpdateCompanionBuilder,
          (
            Classification,
            BaseReferences<
              _$AppDatabase,
              $ClassificationsTable,
              Classification
            >,
          ),
          Classification,
          PrefetchHooks Function()
        > {
  $$ClassificationsTableTableManager(
    _$AppDatabase db,
    $ClassificationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClassificationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ClassificationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ClassificationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
              }) => ClassificationsCompanion(id: id, name: name),
          createCompanionCallback:
              ({Value<int> id = const Value.absent(), required String name}) =>
                  ClassificationsCompanion.insert(id: id, name: name),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ClassificationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ClassificationsTable,
      Classification,
      $$ClassificationsTableFilterComposer,
      $$ClassificationsTableOrderingComposer,
      $$ClassificationsTableAnnotationComposer,
      $$ClassificationsTableCreateCompanionBuilder,
      $$ClassificationsTableUpdateCompanionBuilder,
      (
        Classification,
        BaseReferences<_$AppDatabase, $ClassificationsTable, Classification>,
      ),
      Classification,
      PrefetchHooks Function()
    >;
typedef $$CitiesTableCreateCompanionBuilder =
    CitiesCompanion Function({
      Value<int> id,
      required String arName,
      required String enName,
    });
typedef $$CitiesTableUpdateCompanionBuilder =
    CitiesCompanion Function({
      Value<int> id,
      Value<String> arName,
      Value<String> enName,
    });

class $$CitiesTableFilterComposer
    extends Composer<_$AppDatabase, $CitiesTable> {
  $$CitiesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get arName => $composableBuilder(
    column: $table.arName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get enName => $composableBuilder(
    column: $table.enName,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CitiesTableOrderingComposer
    extends Composer<_$AppDatabase, $CitiesTable> {
  $$CitiesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get arName => $composableBuilder(
    column: $table.arName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get enName => $composableBuilder(
    column: $table.enName,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CitiesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CitiesTable> {
  $$CitiesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get arName =>
      $composableBuilder(column: $table.arName, builder: (column) => column);

  GeneratedColumn<String> get enName =>
      $composableBuilder(column: $table.enName, builder: (column) => column);
}

class $$CitiesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CitiesTable,
          City,
          $$CitiesTableFilterComposer,
          $$CitiesTableOrderingComposer,
          $$CitiesTableAnnotationComposer,
          $$CitiesTableCreateCompanionBuilder,
          $$CitiesTableUpdateCompanionBuilder,
          (City, BaseReferences<_$AppDatabase, $CitiesTable, City>),
          City,
          PrefetchHooks Function()
        > {
  $$CitiesTableTableManager(_$AppDatabase db, $CitiesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CitiesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CitiesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CitiesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> arName = const Value.absent(),
                Value<String> enName = const Value.absent(),
              }) => CitiesCompanion(id: id, arName: arName, enName: enName),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String arName,
                required String enName,
              }) => CitiesCompanion.insert(
                id: id,
                arName: arName,
                enName: enName,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CitiesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CitiesTable,
      City,
      $$CitiesTableFilterComposer,
      $$CitiesTableOrderingComposer,
      $$CitiesTableAnnotationComposer,
      $$CitiesTableCreateCompanionBuilder,
      $$CitiesTableUpdateCompanionBuilder,
      (City, BaseReferences<_$AppDatabase, $CitiesTable, City>),
      City,
      PrefetchHooks Function()
    >;
typedef $$ClientsTableCreateCompanionBuilder =
    ClientsCompanion Function({
      Value<int> id,
      required String name,
      Value<int?> classificationId,
      Value<int?> cityId,
      required String address,
      Value<String?> gpsLocation,
      required List<String> shopPhoneNumbers,
      Value<String?> ownerName,
      required List<String> ownerPhoneNumbers,
      Value<String?> profileImage,
      required List<String> images,
      required int createdByUser,
      Value<bool> isDraft,
      Value<String?> importance,
      Value<bool> isAgent,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$ClientsTableUpdateCompanionBuilder =
    ClientsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int?> classificationId,
      Value<int?> cityId,
      Value<String> address,
      Value<String?> gpsLocation,
      Value<List<String>> shopPhoneNumbers,
      Value<String?> ownerName,
      Value<List<String>> ownerPhoneNumbers,
      Value<String?> profileImage,
      Value<List<String>> images,
      Value<int> createdByUser,
      Value<bool> isDraft,
      Value<String?> importance,
      Value<bool> isAgent,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

class $$ClientsTableFilterComposer
    extends Composer<_$AppDatabase, $ClientsTable> {
  $$ClientsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get classificationId => $composableBuilder(
    column: $table.classificationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cityId => $composableBuilder(
    column: $table.cityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gpsLocation => $composableBuilder(
    column: $table.gpsLocation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get shopPhoneNumbers => $composableBuilder(
    column: $table.shopPhoneNumbers,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get ownerName => $composableBuilder(
    column: $table.ownerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get ownerPhoneNumbers => $composableBuilder(
    column: $table.ownerPhoneNumbers,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get profileImage => $composableBuilder(
    column: $table.profileImage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get images => $composableBuilder(
    column: $table.images,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get createdByUser => $composableBuilder(
    column: $table.createdByUser,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDraft => $composableBuilder(
    column: $table.isDraft,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get importance => $composableBuilder(
    column: $table.importance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isAgent => $composableBuilder(
    column: $table.isAgent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ClientsTableOrderingComposer
    extends Composer<_$AppDatabase, $ClientsTable> {
  $$ClientsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get classificationId => $composableBuilder(
    column: $table.classificationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cityId => $composableBuilder(
    column: $table.cityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gpsLocation => $composableBuilder(
    column: $table.gpsLocation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get shopPhoneNumbers => $composableBuilder(
    column: $table.shopPhoneNumbers,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ownerName => $composableBuilder(
    column: $table.ownerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ownerPhoneNumbers => $composableBuilder(
    column: $table.ownerPhoneNumbers,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get profileImage => $composableBuilder(
    column: $table.profileImage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get images => $composableBuilder(
    column: $table.images,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdByUser => $composableBuilder(
    column: $table.createdByUser,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDraft => $composableBuilder(
    column: $table.isDraft,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get importance => $composableBuilder(
    column: $table.importance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isAgent => $composableBuilder(
    column: $table.isAgent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ClientsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ClientsTable> {
  $$ClientsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get classificationId => $composableBuilder(
    column: $table.classificationId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get cityId =>
      $composableBuilder(column: $table.cityId, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get gpsLocation => $composableBuilder(
    column: $table.gpsLocation,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>, String> get shopPhoneNumbers =>
      $composableBuilder(
        column: $table.shopPhoneNumbers,
        builder: (column) => column,
      );

  GeneratedColumn<String> get ownerName =>
      $composableBuilder(column: $table.ownerName, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>, String>
  get ownerPhoneNumbers => $composableBuilder(
    column: $table.ownerPhoneNumbers,
    builder: (column) => column,
  );

  GeneratedColumn<String> get profileImage => $composableBuilder(
    column: $table.profileImage,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>, String> get images =>
      $composableBuilder(column: $table.images, builder: (column) => column);

  GeneratedColumn<int> get createdByUser => $composableBuilder(
    column: $table.createdByUser,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDraft =>
      $composableBuilder(column: $table.isDraft, builder: (column) => column);

  GeneratedColumn<String> get importance => $composableBuilder(
    column: $table.importance,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isAgent =>
      $composableBuilder(column: $table.isAgent, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$ClientsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ClientsTable,
          Client,
          $$ClientsTableFilterComposer,
          $$ClientsTableOrderingComposer,
          $$ClientsTableAnnotationComposer,
          $$ClientsTableCreateCompanionBuilder,
          $$ClientsTableUpdateCompanionBuilder,
          (Client, BaseReferences<_$AppDatabase, $ClientsTable, Client>),
          Client,
          PrefetchHooks Function()
        > {
  $$ClientsTableTableManager(_$AppDatabase db, $ClientsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClientsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ClientsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ClientsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int?> classificationId = const Value.absent(),
                Value<int?> cityId = const Value.absent(),
                Value<String> address = const Value.absent(),
                Value<String?> gpsLocation = const Value.absent(),
                Value<List<String>> shopPhoneNumbers = const Value.absent(),
                Value<String?> ownerName = const Value.absent(),
                Value<List<String>> ownerPhoneNumbers = const Value.absent(),
                Value<String?> profileImage = const Value.absent(),
                Value<List<String>> images = const Value.absent(),
                Value<int> createdByUser = const Value.absent(),
                Value<bool> isDraft = const Value.absent(),
                Value<String?> importance = const Value.absent(),
                Value<bool> isAgent = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => ClientsCompanion(
                id: id,
                name: name,
                classificationId: classificationId,
                cityId: cityId,
                address: address,
                gpsLocation: gpsLocation,
                shopPhoneNumbers: shopPhoneNumbers,
                ownerName: ownerName,
                ownerPhoneNumbers: ownerPhoneNumbers,
                profileImage: profileImage,
                images: images,
                createdByUser: createdByUser,
                isDraft: isDraft,
                importance: importance,
                isAgent: isAgent,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<int?> classificationId = const Value.absent(),
                Value<int?> cityId = const Value.absent(),
                required String address,
                Value<String?> gpsLocation = const Value.absent(),
                required List<String> shopPhoneNumbers,
                Value<String?> ownerName = const Value.absent(),
                required List<String> ownerPhoneNumbers,
                Value<String?> profileImage = const Value.absent(),
                required List<String> images,
                required int createdByUser,
                Value<bool> isDraft = const Value.absent(),
                Value<String?> importance = const Value.absent(),
                Value<bool> isAgent = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => ClientsCompanion.insert(
                id: id,
                name: name,
                classificationId: classificationId,
                cityId: cityId,
                address: address,
                gpsLocation: gpsLocation,
                shopPhoneNumbers: shopPhoneNumbers,
                ownerName: ownerName,
                ownerPhoneNumbers: ownerPhoneNumbers,
                profileImage: profileImage,
                images: images,
                createdByUser: createdByUser,
                isDraft: isDraft,
                importance: importance,
                isAgent: isAgent,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ClientsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ClientsTable,
      Client,
      $$ClientsTableFilterComposer,
      $$ClientsTableOrderingComposer,
      $$ClientsTableAnnotationComposer,
      $$ClientsTableCreateCompanionBuilder,
      $$ClientsTableUpdateCompanionBuilder,
      (Client, BaseReferences<_$AppDatabase, $ClientsTable, Client>),
      Client,
      PrefetchHooks Function()
    >;
typedef $$AgentsTableCreateCompanionBuilder =
    AgentsCompanion Function({
      Value<int> id,
      required String name,
      Value<int?> classificationId,
      Value<int?> cityId,
      required String address,
      Value<String?> gpsLocation,
      required List<String> shopPhoneNumbers,
      Value<String?> ownerName,
      required List<String> ownerPhoneNumbers,
      required List<String> images,
      required int createdByUser,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$AgentsTableUpdateCompanionBuilder =
    AgentsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int?> classificationId,
      Value<int?> cityId,
      Value<String> address,
      Value<String?> gpsLocation,
      Value<List<String>> shopPhoneNumbers,
      Value<String?> ownerName,
      Value<List<String>> ownerPhoneNumbers,
      Value<List<String>> images,
      Value<int> createdByUser,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

class $$AgentsTableFilterComposer
    extends Composer<_$AppDatabase, $AgentsTable> {
  $$AgentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get classificationId => $composableBuilder(
    column: $table.classificationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cityId => $composableBuilder(
    column: $table.cityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gpsLocation => $composableBuilder(
    column: $table.gpsLocation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get shopPhoneNumbers => $composableBuilder(
    column: $table.shopPhoneNumbers,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get ownerName => $composableBuilder(
    column: $table.ownerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get ownerPhoneNumbers => $composableBuilder(
    column: $table.ownerPhoneNumbers,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get images => $composableBuilder(
    column: $table.images,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get createdByUser => $composableBuilder(
    column: $table.createdByUser,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AgentsTableOrderingComposer
    extends Composer<_$AppDatabase, $AgentsTable> {
  $$AgentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get classificationId => $composableBuilder(
    column: $table.classificationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cityId => $composableBuilder(
    column: $table.cityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gpsLocation => $composableBuilder(
    column: $table.gpsLocation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get shopPhoneNumbers => $composableBuilder(
    column: $table.shopPhoneNumbers,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ownerName => $composableBuilder(
    column: $table.ownerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ownerPhoneNumbers => $composableBuilder(
    column: $table.ownerPhoneNumbers,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get images => $composableBuilder(
    column: $table.images,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdByUser => $composableBuilder(
    column: $table.createdByUser,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AgentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AgentsTable> {
  $$AgentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get classificationId => $composableBuilder(
    column: $table.classificationId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get cityId =>
      $composableBuilder(column: $table.cityId, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get gpsLocation => $composableBuilder(
    column: $table.gpsLocation,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>, String> get shopPhoneNumbers =>
      $composableBuilder(
        column: $table.shopPhoneNumbers,
        builder: (column) => column,
      );

  GeneratedColumn<String> get ownerName =>
      $composableBuilder(column: $table.ownerName, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>, String>
  get ownerPhoneNumbers => $composableBuilder(
    column: $table.ownerPhoneNumbers,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>, String> get images =>
      $composableBuilder(column: $table.images, builder: (column) => column);

  GeneratedColumn<int> get createdByUser => $composableBuilder(
    column: $table.createdByUser,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AgentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AgentsTable,
          Agent,
          $$AgentsTableFilterComposer,
          $$AgentsTableOrderingComposer,
          $$AgentsTableAnnotationComposer,
          $$AgentsTableCreateCompanionBuilder,
          $$AgentsTableUpdateCompanionBuilder,
          (Agent, BaseReferences<_$AppDatabase, $AgentsTable, Agent>),
          Agent,
          PrefetchHooks Function()
        > {
  $$AgentsTableTableManager(_$AppDatabase db, $AgentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AgentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AgentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AgentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int?> classificationId = const Value.absent(),
                Value<int?> cityId = const Value.absent(),
                Value<String> address = const Value.absent(),
                Value<String?> gpsLocation = const Value.absent(),
                Value<List<String>> shopPhoneNumbers = const Value.absent(),
                Value<String?> ownerName = const Value.absent(),
                Value<List<String>> ownerPhoneNumbers = const Value.absent(),
                Value<List<String>> images = const Value.absent(),
                Value<int> createdByUser = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => AgentsCompanion(
                id: id,
                name: name,
                classificationId: classificationId,
                cityId: cityId,
                address: address,
                gpsLocation: gpsLocation,
                shopPhoneNumbers: shopPhoneNumbers,
                ownerName: ownerName,
                ownerPhoneNumbers: ownerPhoneNumbers,
                images: images,
                createdByUser: createdByUser,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<int?> classificationId = const Value.absent(),
                Value<int?> cityId = const Value.absent(),
                required String address,
                Value<String?> gpsLocation = const Value.absent(),
                required List<String> shopPhoneNumbers,
                Value<String?> ownerName = const Value.absent(),
                required List<String> ownerPhoneNumbers,
                required List<String> images,
                required int createdByUser,
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => AgentsCompanion.insert(
                id: id,
                name: name,
                classificationId: classificationId,
                cityId: cityId,
                address: address,
                gpsLocation: gpsLocation,
                shopPhoneNumbers: shopPhoneNumbers,
                ownerName: ownerName,
                ownerPhoneNumbers: ownerPhoneNumbers,
                images: images,
                createdByUser: createdByUser,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AgentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AgentsTable,
      Agent,
      $$AgentsTableFilterComposer,
      $$AgentsTableOrderingComposer,
      $$AgentsTableAnnotationComposer,
      $$AgentsTableCreateCompanionBuilder,
      $$AgentsTableUpdateCompanionBuilder,
      (Agent, BaseReferences<_$AppDatabase, $AgentsTable, Agent>),
      Agent,
      PrefetchHooks Function()
    >;
typedef $$ClientEmployeesTableCreateCompanionBuilder =
    ClientEmployeesCompanion Function({
      Value<int> id,
      required String name,
      required String empRole,
      required int clientId,
      Value<int?> perviousClientId,
      Value<int> importantLevel,
      required List<String> phoneNumbers,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$ClientEmployeesTableUpdateCompanionBuilder =
    ClientEmployeesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> empRole,
      Value<int> clientId,
      Value<int?> perviousClientId,
      Value<int> importantLevel,
      Value<List<String>> phoneNumbers,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

class $$ClientEmployeesTableFilterComposer
    extends Composer<_$AppDatabase, $ClientEmployeesTable> {
  $$ClientEmployeesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get empRole => $composableBuilder(
    column: $table.empRole,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get clientId => $composableBuilder(
    column: $table.clientId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get perviousClientId => $composableBuilder(
    column: $table.perviousClientId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get importantLevel => $composableBuilder(
    column: $table.importantLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get phoneNumbers => $composableBuilder(
    column: $table.phoneNumbers,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ClientEmployeesTableOrderingComposer
    extends Composer<_$AppDatabase, $ClientEmployeesTable> {
  $$ClientEmployeesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get empRole => $composableBuilder(
    column: $table.empRole,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get clientId => $composableBuilder(
    column: $table.clientId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get perviousClientId => $composableBuilder(
    column: $table.perviousClientId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get importantLevel => $composableBuilder(
    column: $table.importantLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phoneNumbers => $composableBuilder(
    column: $table.phoneNumbers,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ClientEmployeesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ClientEmployeesTable> {
  $$ClientEmployeesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get empRole =>
      $composableBuilder(column: $table.empRole, builder: (column) => column);

  GeneratedColumn<int> get clientId =>
      $composableBuilder(column: $table.clientId, builder: (column) => column);

  GeneratedColumn<int> get perviousClientId => $composableBuilder(
    column: $table.perviousClientId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get importantLevel => $composableBuilder(
    column: $table.importantLevel,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>, String> get phoneNumbers =>
      $composableBuilder(
        column: $table.phoneNumbers,
        builder: (column) => column,
      );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$ClientEmployeesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ClientEmployeesTable,
          ClientEmployee,
          $$ClientEmployeesTableFilterComposer,
          $$ClientEmployeesTableOrderingComposer,
          $$ClientEmployeesTableAnnotationComposer,
          $$ClientEmployeesTableCreateCompanionBuilder,
          $$ClientEmployeesTableUpdateCompanionBuilder,
          (
            ClientEmployee,
            BaseReferences<
              _$AppDatabase,
              $ClientEmployeesTable,
              ClientEmployee
            >,
          ),
          ClientEmployee,
          PrefetchHooks Function()
        > {
  $$ClientEmployeesTableTableManager(
    _$AppDatabase db,
    $ClientEmployeesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClientEmployeesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ClientEmployeesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ClientEmployeesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> empRole = const Value.absent(),
                Value<int> clientId = const Value.absent(),
                Value<int?> perviousClientId = const Value.absent(),
                Value<int> importantLevel = const Value.absent(),
                Value<List<String>> phoneNumbers = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => ClientEmployeesCompanion(
                id: id,
                name: name,
                empRole: empRole,
                clientId: clientId,
                perviousClientId: perviousClientId,
                importantLevel: importantLevel,
                phoneNumbers: phoneNumbers,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String empRole,
                required int clientId,
                Value<int?> perviousClientId = const Value.absent(),
                Value<int> importantLevel = const Value.absent(),
                required List<String> phoneNumbers,
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => ClientEmployeesCompanion.insert(
                id: id,
                name: name,
                empRole: empRole,
                clientId: clientId,
                perviousClientId: perviousClientId,
                importantLevel: importantLevel,
                phoneNumbers: phoneNumbers,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ClientEmployeesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ClientEmployeesTable,
      ClientEmployee,
      $$ClientEmployeesTableFilterComposer,
      $$ClientEmployeesTableOrderingComposer,
      $$ClientEmployeesTableAnnotationComposer,
      $$ClientEmployeesTableCreateCompanionBuilder,
      $$ClientEmployeesTableUpdateCompanionBuilder,
      (
        ClientEmployee,
        BaseReferences<_$AppDatabase, $ClientEmployeesTable, ClientEmployee>,
      ),
      ClientEmployee,
      PrefetchHooks Function()
    >;
typedef $$BranchesTableCreateCompanionBuilder =
    BranchesCompanion Function({
      Value<int> id,
      required String name,
      required int clientId,
      Value<int?> agentId,
      required String address,
      Value<String?> gpsLocation,
      Value<int?> cityId,
      required List<String> branchPhoneNumbers,
      Value<String?> mangerName,
      required List<String> mangerPhoneNumbers,
      required List<String> images,
      required int createdByUser,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$BranchesTableUpdateCompanionBuilder =
    BranchesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int> clientId,
      Value<int?> agentId,
      Value<String> address,
      Value<String?> gpsLocation,
      Value<int?> cityId,
      Value<List<String>> branchPhoneNumbers,
      Value<String?> mangerName,
      Value<List<String>> mangerPhoneNumbers,
      Value<List<String>> images,
      Value<int> createdByUser,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

class $$BranchesTableFilterComposer
    extends Composer<_$AppDatabase, $BranchesTable> {
  $$BranchesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get clientId => $composableBuilder(
    column: $table.clientId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get agentId => $composableBuilder(
    column: $table.agentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gpsLocation => $composableBuilder(
    column: $table.gpsLocation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cityId => $composableBuilder(
    column: $table.cityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get branchPhoneNumbers => $composableBuilder(
    column: $table.branchPhoneNumbers,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get mangerName => $composableBuilder(
    column: $table.mangerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get mangerPhoneNumbers => $composableBuilder(
    column: $table.mangerPhoneNumbers,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get images => $composableBuilder(
    column: $table.images,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get createdByUser => $composableBuilder(
    column: $table.createdByUser,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BranchesTableOrderingComposer
    extends Composer<_$AppDatabase, $BranchesTable> {
  $$BranchesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get clientId => $composableBuilder(
    column: $table.clientId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get agentId => $composableBuilder(
    column: $table.agentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gpsLocation => $composableBuilder(
    column: $table.gpsLocation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cityId => $composableBuilder(
    column: $table.cityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get branchPhoneNumbers => $composableBuilder(
    column: $table.branchPhoneNumbers,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mangerName => $composableBuilder(
    column: $table.mangerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mangerPhoneNumbers => $composableBuilder(
    column: $table.mangerPhoneNumbers,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get images => $composableBuilder(
    column: $table.images,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdByUser => $composableBuilder(
    column: $table.createdByUser,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BranchesTableAnnotationComposer
    extends Composer<_$AppDatabase, $BranchesTable> {
  $$BranchesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get clientId =>
      $composableBuilder(column: $table.clientId, builder: (column) => column);

  GeneratedColumn<int> get agentId =>
      $composableBuilder(column: $table.agentId, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get gpsLocation => $composableBuilder(
    column: $table.gpsLocation,
    builder: (column) => column,
  );

  GeneratedColumn<int> get cityId =>
      $composableBuilder(column: $table.cityId, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>, String>
  get branchPhoneNumbers => $composableBuilder(
    column: $table.branchPhoneNumbers,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mangerName => $composableBuilder(
    column: $table.mangerName,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>, String>
  get mangerPhoneNumbers => $composableBuilder(
    column: $table.mangerPhoneNumbers,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>, String> get images =>
      $composableBuilder(column: $table.images, builder: (column) => column);

  GeneratedColumn<int> get createdByUser => $composableBuilder(
    column: $table.createdByUser,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$BranchesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BranchesTable,
          Branch,
          $$BranchesTableFilterComposer,
          $$BranchesTableOrderingComposer,
          $$BranchesTableAnnotationComposer,
          $$BranchesTableCreateCompanionBuilder,
          $$BranchesTableUpdateCompanionBuilder,
          (Branch, BaseReferences<_$AppDatabase, $BranchesTable, Branch>),
          Branch,
          PrefetchHooks Function()
        > {
  $$BranchesTableTableManager(_$AppDatabase db, $BranchesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BranchesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BranchesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BranchesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> clientId = const Value.absent(),
                Value<int?> agentId = const Value.absent(),
                Value<String> address = const Value.absent(),
                Value<String?> gpsLocation = const Value.absent(),
                Value<int?> cityId = const Value.absent(),
                Value<List<String>> branchPhoneNumbers = const Value.absent(),
                Value<String?> mangerName = const Value.absent(),
                Value<List<String>> mangerPhoneNumbers = const Value.absent(),
                Value<List<String>> images = const Value.absent(),
                Value<int> createdByUser = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => BranchesCompanion(
                id: id,
                name: name,
                clientId: clientId,
                agentId: agentId,
                address: address,
                gpsLocation: gpsLocation,
                cityId: cityId,
                branchPhoneNumbers: branchPhoneNumbers,
                mangerName: mangerName,
                mangerPhoneNumbers: mangerPhoneNumbers,
                images: images,
                createdByUser: createdByUser,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required int clientId,
                Value<int?> agentId = const Value.absent(),
                required String address,
                Value<String?> gpsLocation = const Value.absent(),
                Value<int?> cityId = const Value.absent(),
                required List<String> branchPhoneNumbers,
                Value<String?> mangerName = const Value.absent(),
                required List<String> mangerPhoneNumbers,
                required List<String> images,
                required int createdByUser,
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => BranchesCompanion.insert(
                id: id,
                name: name,
                clientId: clientId,
                agentId: agentId,
                address: address,
                gpsLocation: gpsLocation,
                cityId: cityId,
                branchPhoneNumbers: branchPhoneNumbers,
                mangerName: mangerName,
                mangerPhoneNumbers: mangerPhoneNumbers,
                images: images,
                createdByUser: createdByUser,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BranchesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BranchesTable,
      Branch,
      $$BranchesTableFilterComposer,
      $$BranchesTableOrderingComposer,
      $$BranchesTableAnnotationComposer,
      $$BranchesTableCreateCompanionBuilder,
      $$BranchesTableUpdateCompanionBuilder,
      (Branch, BaseReferences<_$AppDatabase, $BranchesTable, Branch>),
      Branch,
      PrefetchHooks Function()
    >;
typedef $$CampaignsTableCreateCompanionBuilder =
    CampaignsCompanion Function({
      Value<int> id,
      required String title,
      required String description,
      required DateTime startDate,
      required DateTime endDate,
      Value<String> status,
      Value<int> target,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$CampaignsTableUpdateCompanionBuilder =
    CampaignsCompanion Function({
      Value<int> id,
      Value<String> title,
      Value<String> description,
      Value<DateTime> startDate,
      Value<DateTime> endDate,
      Value<String> status,
      Value<int> target,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

class $$CampaignsTableFilterComposer
    extends Composer<_$AppDatabase, $CampaignsTable> {
  $$CampaignsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get target => $composableBuilder(
    column: $table.target,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CampaignsTableOrderingComposer
    extends Composer<_$AppDatabase, $CampaignsTable> {
  $$CampaignsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get target => $composableBuilder(
    column: $table.target,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CampaignsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CampaignsTable> {
  $$CampaignsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get target =>
      $composableBuilder(column: $table.target, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$CampaignsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CampaignsTable,
          Campaign,
          $$CampaignsTableFilterComposer,
          $$CampaignsTableOrderingComposer,
          $$CampaignsTableAnnotationComposer,
          $$CampaignsTableCreateCompanionBuilder,
          $$CampaignsTableUpdateCompanionBuilder,
          (Campaign, BaseReferences<_$AppDatabase, $CampaignsTable, Campaign>),
          Campaign,
          PrefetchHooks Function()
        > {
  $$CampaignsTableTableManager(_$AppDatabase db, $CampaignsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CampaignsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CampaignsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CampaignsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<DateTime> startDate = const Value.absent(),
                Value<DateTime> endDate = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> target = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => CampaignsCompanion(
                id: id,
                title: title,
                description: description,
                startDate: startDate,
                endDate: endDate,
                status: status,
                target: target,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                required String description,
                required DateTime startDate,
                required DateTime endDate,
                Value<String> status = const Value.absent(),
                Value<int> target = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => CampaignsCompanion.insert(
                id: id,
                title: title,
                description: description,
                startDate: startDate,
                endDate: endDate,
                status: status,
                target: target,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CampaignsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CampaignsTable,
      Campaign,
      $$CampaignsTableFilterComposer,
      $$CampaignsTableOrderingComposer,
      $$CampaignsTableAnnotationComposer,
      $$CampaignsTableCreateCompanionBuilder,
      $$CampaignsTableUpdateCompanionBuilder,
      (Campaign, BaseReferences<_$AppDatabase, $CampaignsTable, Campaign>),
      Campaign,
      PrefetchHooks Function()
    >;
typedef $$TasksTableCreateCompanionBuilder =
    TasksCompanion Function({
      Value<int> id,
      required String title,
      Value<String?> description,
      Value<int?> campaignId,
      Value<int?> clientId,
      required DateTime dueDate,
      Value<String> status,
      Value<String> priority,
      Value<double> progress,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$TasksTableUpdateCompanionBuilder =
    TasksCompanion Function({
      Value<int> id,
      Value<String> title,
      Value<String?> description,
      Value<int?> campaignId,
      Value<int?> clientId,
      Value<DateTime> dueDate,
      Value<String> status,
      Value<String> priority,
      Value<double> progress,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

class $$TasksTableFilterComposer extends Composer<_$AppDatabase, $TasksTable> {
  $$TasksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get campaignId => $composableBuilder(
    column: $table.campaignId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get clientId => $composableBuilder(
    column: $table.clientId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get progress => $composableBuilder(
    column: $table.progress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TasksTableOrderingComposer
    extends Composer<_$AppDatabase, $TasksTable> {
  $$TasksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get campaignId => $composableBuilder(
    column: $table.campaignId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get clientId => $composableBuilder(
    column: $table.clientId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get progress => $composableBuilder(
    column: $table.progress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TasksTableAnnotationComposer
    extends Composer<_$AppDatabase, $TasksTable> {
  $$TasksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<int> get campaignId => $composableBuilder(
    column: $table.campaignId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get clientId =>
      $composableBuilder(column: $table.clientId, builder: (column) => column);

  GeneratedColumn<DateTime> get dueDate =>
      $composableBuilder(column: $table.dueDate, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get priority =>
      $composableBuilder(column: $table.priority, builder: (column) => column);

  GeneratedColumn<double> get progress =>
      $composableBuilder(column: $table.progress, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$TasksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TasksTable,
          Task,
          $$TasksTableFilterComposer,
          $$TasksTableOrderingComposer,
          $$TasksTableAnnotationComposer,
          $$TasksTableCreateCompanionBuilder,
          $$TasksTableUpdateCompanionBuilder,
          (Task, BaseReferences<_$AppDatabase, $TasksTable, Task>),
          Task,
          PrefetchHooks Function()
        > {
  $$TasksTableTableManager(_$AppDatabase db, $TasksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TasksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TasksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TasksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<int?> campaignId = const Value.absent(),
                Value<int?> clientId = const Value.absent(),
                Value<DateTime> dueDate = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> priority = const Value.absent(),
                Value<double> progress = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => TasksCompanion(
                id: id,
                title: title,
                description: description,
                campaignId: campaignId,
                clientId: clientId,
                dueDate: dueDate,
                status: status,
                priority: priority,
                progress: progress,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                Value<String?> description = const Value.absent(),
                Value<int?> campaignId = const Value.absent(),
                Value<int?> clientId = const Value.absent(),
                required DateTime dueDate,
                Value<String> status = const Value.absent(),
                Value<String> priority = const Value.absent(),
                Value<double> progress = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => TasksCompanion.insert(
                id: id,
                title: title,
                description: description,
                campaignId: campaignId,
                clientId: clientId,
                dueDate: dueDate,
                status: status,
                priority: priority,
                progress: progress,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TasksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TasksTable,
      Task,
      $$TasksTableFilterComposer,
      $$TasksTableOrderingComposer,
      $$TasksTableAnnotationComposer,
      $$TasksTableCreateCompanionBuilder,
      $$TasksTableUpdateCompanionBuilder,
      (Task, BaseReferences<_$AppDatabase, $TasksTable, Task>),
      Task,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ClassificationsTableTableManager get classifications =>
      $$ClassificationsTableTableManager(_db, _db.classifications);
  $$CitiesTableTableManager get cities =>
      $$CitiesTableTableManager(_db, _db.cities);
  $$ClientsTableTableManager get clients =>
      $$ClientsTableTableManager(_db, _db.clients);
  $$AgentsTableTableManager get agents =>
      $$AgentsTableTableManager(_db, _db.agents);
  $$ClientEmployeesTableTableManager get clientEmployees =>
      $$ClientEmployeesTableTableManager(_db, _db.clientEmployees);
  $$BranchesTableTableManager get branches =>
      $$BranchesTableTableManager(_db, _db.branches);
  $$CampaignsTableTableManager get campaigns =>
      $$CampaignsTableTableManager(_db, _db.campaigns);
  $$TasksTableTableManager get tasks =>
      $$TasksTableTableManager(_db, _db.tasks);
}
