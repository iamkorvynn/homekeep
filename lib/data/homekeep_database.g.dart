// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'homekeep_database.dart';

// ignore_for_file: type=lint
class $RoomsTable extends Rooms with TableInfo<$RoomsTable, Room> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RoomsTable(this.attachedDatabase, [this._alias]);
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
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 60,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iconKeyMeta = const VerificationMeta(
    'iconKey',
  );
  @override
  late final GeneratedColumn<String> iconKey = GeneratedColumn<String>(
    'icon_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('house'),
  );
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
    requiredDuringInsert: true,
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
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    iconKey,
    notes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'rooms';
  @override
  VerificationContext validateIntegrity(
    Insertable<Room> instance, {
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
    if (data.containsKey('icon_key')) {
      context.handle(
        _iconKeyMeta,
        iconKey.isAcceptableOrUnknown(data['icon_key']!, _iconKeyMeta),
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
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Room map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Room(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      iconKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon_key'],
      )!,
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
  $RoomsTable createAlias(String alias) {
    return $RoomsTable(attachedDatabase, alias);
  }
}

class Room extends DataClass implements Insertable<Room> {
  final int id;
  final String name;
  final String iconKey;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Room({
    required this.id,
    required this.name,
    required this.iconKey,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['icon_key'] = Variable<String>(iconKey);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  RoomsCompanion toCompanion(bool nullToAbsent) {
    return RoomsCompanion(
      id: Value(id),
      name: Value(name),
      iconKey: Value(iconKey),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Room.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Room(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      iconKey: serializer.fromJson<String>(json['iconKey']),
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
      'iconKey': serializer.toJson<String>(iconKey),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Room copyWith({
    int? id,
    String? name,
    String? iconKey,
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Room(
    id: id ?? this.id,
    name: name ?? this.name,
    iconKey: iconKey ?? this.iconKey,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Room copyWithCompanion(RoomsCompanion data) {
    return Room(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      iconKey: data.iconKey.present ? data.iconKey.value : this.iconKey,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Room(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('iconKey: $iconKey, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, iconKey, notes, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Room &&
          other.id == this.id &&
          other.name == this.name &&
          other.iconKey == this.iconKey &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class RoomsCompanion extends UpdateCompanion<Room> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> iconKey;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const RoomsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.iconKey = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  RoomsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.iconKey = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Room> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? iconKey,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (iconKey != null) 'icon_key': iconKey,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  RoomsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? iconKey,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return RoomsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      iconKey: iconKey ?? this.iconKey,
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
    if (iconKey.present) {
      map['icon_key'] = Variable<String>(iconKey.value);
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
    return (StringBuffer('RoomsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('iconKey: $iconKey, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $HomeItemsTable extends HomeItems
    with TableInfo<$HomeItemsTable, HomeItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HomeItemsTable(this.attachedDatabase, [this._alias]);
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
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 80,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roomIdMeta = const VerificationMeta('roomId');
  @override
  late final GeneratedColumn<int> roomId = GeneratedColumn<int>(
    'room_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES rooms (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _brandMeta = const VerificationMeta('brand');
  @override
  late final GeneratedColumn<String> brand = GeneratedColumn<String>(
    'brand',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _modelMeta = const VerificationMeta('model');
  @override
  late final GeneratedColumn<String> model = GeneratedColumn<String>(
    'model',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _serialNumberMeta = const VerificationMeta(
    'serialNumber',
  );
  @override
  late final GeneratedColumn<String> serialNumber = GeneratedColumn<String>(
    'serial_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _purchaseDateMeta = const VerificationMeta(
    'purchaseDate',
  );
  @override
  late final GeneratedColumn<DateTime> purchaseDate = GeneratedColumn<DateTime>(
    'purchase_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _purchasePriceMeta = const VerificationMeta(
    'purchasePrice',
  );
  @override
  late final GeneratedColumn<double> purchasePrice = GeneratedColumn<double>(
    'purchase_price',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _warrantyExpiryDateMeta =
      const VerificationMeta('warrantyExpiryDate');
  @override
  late final GeneratedColumn<DateTime> warrantyExpiryDate =
      GeneratedColumn<DateTime>(
        'warranty_expiry_date',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _photoPathMeta = const VerificationMeta(
    'photoPath',
  );
  @override
  late final GeneratedColumn<String> photoPath = GeneratedColumn<String>(
    'photo_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isArchivedMeta = const VerificationMeta(
    'isArchived',
  );
  @override
  late final GeneratedColumn<bool> isArchived = GeneratedColumn<bool>(
    'is_archived',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_archived" IN (0, 1))',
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
    requiredDuringInsert: true,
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
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    roomId,
    category,
    brand,
    model,
    serialNumber,
    purchaseDate,
    purchasePrice,
    warrantyExpiryDate,
    photoPath,
    notes,
    isArchived,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'home_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<HomeItem> instance, {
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
    if (data.containsKey('room_id')) {
      context.handle(
        _roomIdMeta,
        roomId.isAcceptableOrUnknown(data['room_id']!, _roomIdMeta),
      );
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('brand')) {
      context.handle(
        _brandMeta,
        brand.isAcceptableOrUnknown(data['brand']!, _brandMeta),
      );
    }
    if (data.containsKey('model')) {
      context.handle(
        _modelMeta,
        model.isAcceptableOrUnknown(data['model']!, _modelMeta),
      );
    }
    if (data.containsKey('serial_number')) {
      context.handle(
        _serialNumberMeta,
        serialNumber.isAcceptableOrUnknown(
          data['serial_number']!,
          _serialNumberMeta,
        ),
      );
    }
    if (data.containsKey('purchase_date')) {
      context.handle(
        _purchaseDateMeta,
        purchaseDate.isAcceptableOrUnknown(
          data['purchase_date']!,
          _purchaseDateMeta,
        ),
      );
    }
    if (data.containsKey('purchase_price')) {
      context.handle(
        _purchasePriceMeta,
        purchasePrice.isAcceptableOrUnknown(
          data['purchase_price']!,
          _purchasePriceMeta,
        ),
      );
    }
    if (data.containsKey('warranty_expiry_date')) {
      context.handle(
        _warrantyExpiryDateMeta,
        warrantyExpiryDate.isAcceptableOrUnknown(
          data['warranty_expiry_date']!,
          _warrantyExpiryDateMeta,
        ),
      );
    }
    if (data.containsKey('photo_path')) {
      context.handle(
        _photoPathMeta,
        photoPath.isAcceptableOrUnknown(data['photo_path']!, _photoPathMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('is_archived')) {
      context.handle(
        _isArchivedMeta,
        isArchived.isAcceptableOrUnknown(data['is_archived']!, _isArchivedMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HomeItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HomeItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      roomId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}room_id'],
      ),
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      brand: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}brand'],
      ),
      model: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model'],
      ),
      serialNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}serial_number'],
      ),
      purchaseDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}purchase_date'],
      ),
      purchasePrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}purchase_price'],
      ),
      warrantyExpiryDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}warranty_expiry_date'],
      ),
      photoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_path'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      isArchived: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_archived'],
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
  $HomeItemsTable createAlias(String alias) {
    return $HomeItemsTable(attachedDatabase, alias);
  }
}

class HomeItem extends DataClass implements Insertable<HomeItem> {
  final int id;
  final String name;
  final int? roomId;
  final String category;
  final String? brand;
  final String? model;
  final String? serialNumber;
  final DateTime? purchaseDate;
  final double? purchasePrice;
  final DateTime? warrantyExpiryDate;
  final String? photoPath;
  final String? notes;
  final bool isArchived;
  final DateTime createdAt;
  final DateTime updatedAt;
  const HomeItem({
    required this.id,
    required this.name,
    this.roomId,
    required this.category,
    this.brand,
    this.model,
    this.serialNumber,
    this.purchaseDate,
    this.purchasePrice,
    this.warrantyExpiryDate,
    this.photoPath,
    this.notes,
    required this.isArchived,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || roomId != null) {
      map['room_id'] = Variable<int>(roomId);
    }
    map['category'] = Variable<String>(category);
    if (!nullToAbsent || brand != null) {
      map['brand'] = Variable<String>(brand);
    }
    if (!nullToAbsent || model != null) {
      map['model'] = Variable<String>(model);
    }
    if (!nullToAbsent || serialNumber != null) {
      map['serial_number'] = Variable<String>(serialNumber);
    }
    if (!nullToAbsent || purchaseDate != null) {
      map['purchase_date'] = Variable<DateTime>(purchaseDate);
    }
    if (!nullToAbsent || purchasePrice != null) {
      map['purchase_price'] = Variable<double>(purchasePrice);
    }
    if (!nullToAbsent || warrantyExpiryDate != null) {
      map['warranty_expiry_date'] = Variable<DateTime>(warrantyExpiryDate);
    }
    if (!nullToAbsent || photoPath != null) {
      map['photo_path'] = Variable<String>(photoPath);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['is_archived'] = Variable<bool>(isArchived);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  HomeItemsCompanion toCompanion(bool nullToAbsent) {
    return HomeItemsCompanion(
      id: Value(id),
      name: Value(name),
      roomId: roomId == null && nullToAbsent
          ? const Value.absent()
          : Value(roomId),
      category: Value(category),
      brand: brand == null && nullToAbsent
          ? const Value.absent()
          : Value(brand),
      model: model == null && nullToAbsent
          ? const Value.absent()
          : Value(model),
      serialNumber: serialNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(serialNumber),
      purchaseDate: purchaseDate == null && nullToAbsent
          ? const Value.absent()
          : Value(purchaseDate),
      purchasePrice: purchasePrice == null && nullToAbsent
          ? const Value.absent()
          : Value(purchasePrice),
      warrantyExpiryDate: warrantyExpiryDate == null && nullToAbsent
          ? const Value.absent()
          : Value(warrantyExpiryDate),
      photoPath: photoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(photoPath),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      isArchived: Value(isArchived),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory HomeItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HomeItem(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      roomId: serializer.fromJson<int?>(json['roomId']),
      category: serializer.fromJson<String>(json['category']),
      brand: serializer.fromJson<String?>(json['brand']),
      model: serializer.fromJson<String?>(json['model']),
      serialNumber: serializer.fromJson<String?>(json['serialNumber']),
      purchaseDate: serializer.fromJson<DateTime?>(json['purchaseDate']),
      purchasePrice: serializer.fromJson<double?>(json['purchasePrice']),
      warrantyExpiryDate: serializer.fromJson<DateTime?>(
        json['warrantyExpiryDate'],
      ),
      photoPath: serializer.fromJson<String?>(json['photoPath']),
      notes: serializer.fromJson<String?>(json['notes']),
      isArchived: serializer.fromJson<bool>(json['isArchived']),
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
      'roomId': serializer.toJson<int?>(roomId),
      'category': serializer.toJson<String>(category),
      'brand': serializer.toJson<String?>(brand),
      'model': serializer.toJson<String?>(model),
      'serialNumber': serializer.toJson<String?>(serialNumber),
      'purchaseDate': serializer.toJson<DateTime?>(purchaseDate),
      'purchasePrice': serializer.toJson<double?>(purchasePrice),
      'warrantyExpiryDate': serializer.toJson<DateTime?>(warrantyExpiryDate),
      'photoPath': serializer.toJson<String?>(photoPath),
      'notes': serializer.toJson<String?>(notes),
      'isArchived': serializer.toJson<bool>(isArchived),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  HomeItem copyWith({
    int? id,
    String? name,
    Value<int?> roomId = const Value.absent(),
    String? category,
    Value<String?> brand = const Value.absent(),
    Value<String?> model = const Value.absent(),
    Value<String?> serialNumber = const Value.absent(),
    Value<DateTime?> purchaseDate = const Value.absent(),
    Value<double?> purchasePrice = const Value.absent(),
    Value<DateTime?> warrantyExpiryDate = const Value.absent(),
    Value<String?> photoPath = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    bool? isArchived,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => HomeItem(
    id: id ?? this.id,
    name: name ?? this.name,
    roomId: roomId.present ? roomId.value : this.roomId,
    category: category ?? this.category,
    brand: brand.present ? brand.value : this.brand,
    model: model.present ? model.value : this.model,
    serialNumber: serialNumber.present ? serialNumber.value : this.serialNumber,
    purchaseDate: purchaseDate.present ? purchaseDate.value : this.purchaseDate,
    purchasePrice: purchasePrice.present
        ? purchasePrice.value
        : this.purchasePrice,
    warrantyExpiryDate: warrantyExpiryDate.present
        ? warrantyExpiryDate.value
        : this.warrantyExpiryDate,
    photoPath: photoPath.present ? photoPath.value : this.photoPath,
    notes: notes.present ? notes.value : this.notes,
    isArchived: isArchived ?? this.isArchived,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  HomeItem copyWithCompanion(HomeItemsCompanion data) {
    return HomeItem(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      roomId: data.roomId.present ? data.roomId.value : this.roomId,
      category: data.category.present ? data.category.value : this.category,
      brand: data.brand.present ? data.brand.value : this.brand,
      model: data.model.present ? data.model.value : this.model,
      serialNumber: data.serialNumber.present
          ? data.serialNumber.value
          : this.serialNumber,
      purchaseDate: data.purchaseDate.present
          ? data.purchaseDate.value
          : this.purchaseDate,
      purchasePrice: data.purchasePrice.present
          ? data.purchasePrice.value
          : this.purchasePrice,
      warrantyExpiryDate: data.warrantyExpiryDate.present
          ? data.warrantyExpiryDate.value
          : this.warrantyExpiryDate,
      photoPath: data.photoPath.present ? data.photoPath.value : this.photoPath,
      notes: data.notes.present ? data.notes.value : this.notes,
      isArchived: data.isArchived.present
          ? data.isArchived.value
          : this.isArchived,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HomeItem(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('roomId: $roomId, ')
          ..write('category: $category, ')
          ..write('brand: $brand, ')
          ..write('model: $model, ')
          ..write('serialNumber: $serialNumber, ')
          ..write('purchaseDate: $purchaseDate, ')
          ..write('purchasePrice: $purchasePrice, ')
          ..write('warrantyExpiryDate: $warrantyExpiryDate, ')
          ..write('photoPath: $photoPath, ')
          ..write('notes: $notes, ')
          ..write('isArchived: $isArchived, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    roomId,
    category,
    brand,
    model,
    serialNumber,
    purchaseDate,
    purchasePrice,
    warrantyExpiryDate,
    photoPath,
    notes,
    isArchived,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HomeItem &&
          other.id == this.id &&
          other.name == this.name &&
          other.roomId == this.roomId &&
          other.category == this.category &&
          other.brand == this.brand &&
          other.model == this.model &&
          other.serialNumber == this.serialNumber &&
          other.purchaseDate == this.purchaseDate &&
          other.purchasePrice == this.purchasePrice &&
          other.warrantyExpiryDate == this.warrantyExpiryDate &&
          other.photoPath == this.photoPath &&
          other.notes == this.notes &&
          other.isArchived == this.isArchived &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class HomeItemsCompanion extends UpdateCompanion<HomeItem> {
  final Value<int> id;
  final Value<String> name;
  final Value<int?> roomId;
  final Value<String> category;
  final Value<String?> brand;
  final Value<String?> model;
  final Value<String?> serialNumber;
  final Value<DateTime?> purchaseDate;
  final Value<double?> purchasePrice;
  final Value<DateTime?> warrantyExpiryDate;
  final Value<String?> photoPath;
  final Value<String?> notes;
  final Value<bool> isArchived;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const HomeItemsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.roomId = const Value.absent(),
    this.category = const Value.absent(),
    this.brand = const Value.absent(),
    this.model = const Value.absent(),
    this.serialNumber = const Value.absent(),
    this.purchaseDate = const Value.absent(),
    this.purchasePrice = const Value.absent(),
    this.warrantyExpiryDate = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.notes = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  HomeItemsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.roomId = const Value.absent(),
    required String category,
    this.brand = const Value.absent(),
    this.model = const Value.absent(),
    this.serialNumber = const Value.absent(),
    this.purchaseDate = const Value.absent(),
    this.purchasePrice = const Value.absent(),
    this.warrantyExpiryDate = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.notes = const Value.absent(),
    this.isArchived = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : name = Value(name),
       category = Value(category),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<HomeItem> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? roomId,
    Expression<String>? category,
    Expression<String>? brand,
    Expression<String>? model,
    Expression<String>? serialNumber,
    Expression<DateTime>? purchaseDate,
    Expression<double>? purchasePrice,
    Expression<DateTime>? warrantyExpiryDate,
    Expression<String>? photoPath,
    Expression<String>? notes,
    Expression<bool>? isArchived,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (roomId != null) 'room_id': roomId,
      if (category != null) 'category': category,
      if (brand != null) 'brand': brand,
      if (model != null) 'model': model,
      if (serialNumber != null) 'serial_number': serialNumber,
      if (purchaseDate != null) 'purchase_date': purchaseDate,
      if (purchasePrice != null) 'purchase_price': purchasePrice,
      if (warrantyExpiryDate != null)
        'warranty_expiry_date': warrantyExpiryDate,
      if (photoPath != null) 'photo_path': photoPath,
      if (notes != null) 'notes': notes,
      if (isArchived != null) 'is_archived': isArchived,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  HomeItemsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int?>? roomId,
    Value<String>? category,
    Value<String?>? brand,
    Value<String?>? model,
    Value<String?>? serialNumber,
    Value<DateTime?>? purchaseDate,
    Value<double?>? purchasePrice,
    Value<DateTime?>? warrantyExpiryDate,
    Value<String?>? photoPath,
    Value<String?>? notes,
    Value<bool>? isArchived,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return HomeItemsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      roomId: roomId ?? this.roomId,
      category: category ?? this.category,
      brand: brand ?? this.brand,
      model: model ?? this.model,
      serialNumber: serialNumber ?? this.serialNumber,
      purchaseDate: purchaseDate ?? this.purchaseDate,
      purchasePrice: purchasePrice ?? this.purchasePrice,
      warrantyExpiryDate: warrantyExpiryDate ?? this.warrantyExpiryDate,
      photoPath: photoPath ?? this.photoPath,
      notes: notes ?? this.notes,
      isArchived: isArchived ?? this.isArchived,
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
    if (roomId.present) {
      map['room_id'] = Variable<int>(roomId.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (brand.present) {
      map['brand'] = Variable<String>(brand.value);
    }
    if (model.present) {
      map['model'] = Variable<String>(model.value);
    }
    if (serialNumber.present) {
      map['serial_number'] = Variable<String>(serialNumber.value);
    }
    if (purchaseDate.present) {
      map['purchase_date'] = Variable<DateTime>(purchaseDate.value);
    }
    if (purchasePrice.present) {
      map['purchase_price'] = Variable<double>(purchasePrice.value);
    }
    if (warrantyExpiryDate.present) {
      map['warranty_expiry_date'] = Variable<DateTime>(
        warrantyExpiryDate.value,
      );
    }
    if (photoPath.present) {
      map['photo_path'] = Variable<String>(photoPath.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (isArchived.present) {
      map['is_archived'] = Variable<bool>(isArchived.value);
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
    return (StringBuffer('HomeItemsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('roomId: $roomId, ')
          ..write('category: $category, ')
          ..write('brand: $brand, ')
          ..write('model: $model, ')
          ..write('serialNumber: $serialNumber, ')
          ..write('purchaseDate: $purchaseDate, ')
          ..write('purchasePrice: $purchasePrice, ')
          ..write('warrantyExpiryDate: $warrantyExpiryDate, ')
          ..write('photoPath: $photoPath, ')
          ..write('notes: $notes, ')
          ..write('isArchived: $isArchived, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $MaintenanceTasksTable extends MaintenanceTasks
    with TableInfo<$MaintenanceTasksTable, MaintenanceTask> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MaintenanceTasksTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<int> itemId = GeneratedColumn<int>(
    'item_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES home_items (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _roomIdMeta = const VerificationMeta('roomId');
  @override
  late final GeneratedColumn<int> roomId = GeneratedColumn<int>(
    'room_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES rooms (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _intervalDaysMeta = const VerificationMeta(
    'intervalDays',
  );
  @override
  late final GeneratedColumn<int> intervalDays = GeneratedColumn<int>(
    'interval_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
  static const VerificationMeta _lastCompletedAtMeta = const VerificationMeta(
    'lastCompletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastCompletedAt =
      GeneratedColumn<DateTime>(
        'last_completed_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _nextDueAtMeta = const VerificationMeta(
    'nextDueAt',
  );
  @override
  late final GeneratedColumn<DateTime> nextDueAt = GeneratedColumn<DateTime>(
    'next_due_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _snoozedUntilMeta = const VerificationMeta(
    'snoozedUntil',
  );
  @override
  late final GeneratedColumn<DateTime> snoozedUntil = GeneratedColumn<DateTime>(
    'snoozed_until',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isEnabledMeta = const VerificationMeta(
    'isEnabled',
  );
  @override
  late final GeneratedColumn<bool> isEnabled = GeneratedColumn<bool>(
    'is_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    itemId,
    roomId,
    title,
    intervalDays,
    startDate,
    lastCompletedAt,
    nextDueAt,
    snoozedUntil,
    notes,
    isEnabled,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'maintenance_tasks';
  @override
  VerificationContext validateIntegrity(
    Insertable<MaintenanceTask> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    }
    if (data.containsKey('room_id')) {
      context.handle(
        _roomIdMeta,
        roomId.isAcceptableOrUnknown(data['room_id']!, _roomIdMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('interval_days')) {
      context.handle(
        _intervalDaysMeta,
        intervalDays.isAcceptableOrUnknown(
          data['interval_days']!,
          _intervalDaysMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_intervalDaysMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('last_completed_at')) {
      context.handle(
        _lastCompletedAtMeta,
        lastCompletedAt.isAcceptableOrUnknown(
          data['last_completed_at']!,
          _lastCompletedAtMeta,
        ),
      );
    }
    if (data.containsKey('next_due_at')) {
      context.handle(
        _nextDueAtMeta,
        nextDueAt.isAcceptableOrUnknown(data['next_due_at']!, _nextDueAtMeta),
      );
    } else if (isInserting) {
      context.missing(_nextDueAtMeta);
    }
    if (data.containsKey('snoozed_until')) {
      context.handle(
        _snoozedUntilMeta,
        snoozedUntil.isAcceptableOrUnknown(
          data['snoozed_until']!,
          _snoozedUntilMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('is_enabled')) {
      context.handle(
        _isEnabledMeta,
        isEnabled.isAcceptableOrUnknown(data['is_enabled']!, _isEnabledMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MaintenanceTask map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MaintenanceTask(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}item_id'],
      ),
      roomId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}room_id'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      intervalDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}interval_days'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      )!,
      lastCompletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_completed_at'],
      ),
      nextDueAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_due_at'],
      )!,
      snoozedUntil: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}snoozed_until'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      isEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_enabled'],
      )!,
    );
  }

  @override
  $MaintenanceTasksTable createAlias(String alias) {
    return $MaintenanceTasksTable(attachedDatabase, alias);
  }
}

class MaintenanceTask extends DataClass implements Insertable<MaintenanceTask> {
  final int id;
  final int? itemId;
  final int? roomId;
  final String title;
  final int intervalDays;
  final DateTime startDate;
  final DateTime? lastCompletedAt;
  final DateTime nextDueAt;
  final DateTime? snoozedUntil;
  final String? notes;
  final bool isEnabled;
  const MaintenanceTask({
    required this.id,
    this.itemId,
    this.roomId,
    required this.title,
    required this.intervalDays,
    required this.startDate,
    this.lastCompletedAt,
    required this.nextDueAt,
    this.snoozedUntil,
    this.notes,
    required this.isEnabled,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || itemId != null) {
      map['item_id'] = Variable<int>(itemId);
    }
    if (!nullToAbsent || roomId != null) {
      map['room_id'] = Variable<int>(roomId);
    }
    map['title'] = Variable<String>(title);
    map['interval_days'] = Variable<int>(intervalDays);
    map['start_date'] = Variable<DateTime>(startDate);
    if (!nullToAbsent || lastCompletedAt != null) {
      map['last_completed_at'] = Variable<DateTime>(lastCompletedAt);
    }
    map['next_due_at'] = Variable<DateTime>(nextDueAt);
    if (!nullToAbsent || snoozedUntil != null) {
      map['snoozed_until'] = Variable<DateTime>(snoozedUntil);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['is_enabled'] = Variable<bool>(isEnabled);
    return map;
  }

  MaintenanceTasksCompanion toCompanion(bool nullToAbsent) {
    return MaintenanceTasksCompanion(
      id: Value(id),
      itemId: itemId == null && nullToAbsent
          ? const Value.absent()
          : Value(itemId),
      roomId: roomId == null && nullToAbsent
          ? const Value.absent()
          : Value(roomId),
      title: Value(title),
      intervalDays: Value(intervalDays),
      startDate: Value(startDate),
      lastCompletedAt: lastCompletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastCompletedAt),
      nextDueAt: Value(nextDueAt),
      snoozedUntil: snoozedUntil == null && nullToAbsent
          ? const Value.absent()
          : Value(snoozedUntil),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      isEnabled: Value(isEnabled),
    );
  }

  factory MaintenanceTask.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MaintenanceTask(
      id: serializer.fromJson<int>(json['id']),
      itemId: serializer.fromJson<int?>(json['itemId']),
      roomId: serializer.fromJson<int?>(json['roomId']),
      title: serializer.fromJson<String>(json['title']),
      intervalDays: serializer.fromJson<int>(json['intervalDays']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      lastCompletedAt: serializer.fromJson<DateTime?>(json['lastCompletedAt']),
      nextDueAt: serializer.fromJson<DateTime>(json['nextDueAt']),
      snoozedUntil: serializer.fromJson<DateTime?>(json['snoozedUntil']),
      notes: serializer.fromJson<String?>(json['notes']),
      isEnabled: serializer.fromJson<bool>(json['isEnabled']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'itemId': serializer.toJson<int?>(itemId),
      'roomId': serializer.toJson<int?>(roomId),
      'title': serializer.toJson<String>(title),
      'intervalDays': serializer.toJson<int>(intervalDays),
      'startDate': serializer.toJson<DateTime>(startDate),
      'lastCompletedAt': serializer.toJson<DateTime?>(lastCompletedAt),
      'nextDueAt': serializer.toJson<DateTime>(nextDueAt),
      'snoozedUntil': serializer.toJson<DateTime?>(snoozedUntil),
      'notes': serializer.toJson<String?>(notes),
      'isEnabled': serializer.toJson<bool>(isEnabled),
    };
  }

  MaintenanceTask copyWith({
    int? id,
    Value<int?> itemId = const Value.absent(),
    Value<int?> roomId = const Value.absent(),
    String? title,
    int? intervalDays,
    DateTime? startDate,
    Value<DateTime?> lastCompletedAt = const Value.absent(),
    DateTime? nextDueAt,
    Value<DateTime?> snoozedUntil = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    bool? isEnabled,
  }) => MaintenanceTask(
    id: id ?? this.id,
    itemId: itemId.present ? itemId.value : this.itemId,
    roomId: roomId.present ? roomId.value : this.roomId,
    title: title ?? this.title,
    intervalDays: intervalDays ?? this.intervalDays,
    startDate: startDate ?? this.startDate,
    lastCompletedAt: lastCompletedAt.present
        ? lastCompletedAt.value
        : this.lastCompletedAt,
    nextDueAt: nextDueAt ?? this.nextDueAt,
    snoozedUntil: snoozedUntil.present ? snoozedUntil.value : this.snoozedUntil,
    notes: notes.present ? notes.value : this.notes,
    isEnabled: isEnabled ?? this.isEnabled,
  );
  MaintenanceTask copyWithCompanion(MaintenanceTasksCompanion data) {
    return MaintenanceTask(
      id: data.id.present ? data.id.value : this.id,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      roomId: data.roomId.present ? data.roomId.value : this.roomId,
      title: data.title.present ? data.title.value : this.title,
      intervalDays: data.intervalDays.present
          ? data.intervalDays.value
          : this.intervalDays,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      lastCompletedAt: data.lastCompletedAt.present
          ? data.lastCompletedAt.value
          : this.lastCompletedAt,
      nextDueAt: data.nextDueAt.present ? data.nextDueAt.value : this.nextDueAt,
      snoozedUntil: data.snoozedUntil.present
          ? data.snoozedUntil.value
          : this.snoozedUntil,
      notes: data.notes.present ? data.notes.value : this.notes,
      isEnabled: data.isEnabled.present ? data.isEnabled.value : this.isEnabled,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MaintenanceTask(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('roomId: $roomId, ')
          ..write('title: $title, ')
          ..write('intervalDays: $intervalDays, ')
          ..write('startDate: $startDate, ')
          ..write('lastCompletedAt: $lastCompletedAt, ')
          ..write('nextDueAt: $nextDueAt, ')
          ..write('snoozedUntil: $snoozedUntil, ')
          ..write('notes: $notes, ')
          ..write('isEnabled: $isEnabled')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    itemId,
    roomId,
    title,
    intervalDays,
    startDate,
    lastCompletedAt,
    nextDueAt,
    snoozedUntil,
    notes,
    isEnabled,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MaintenanceTask &&
          other.id == this.id &&
          other.itemId == this.itemId &&
          other.roomId == this.roomId &&
          other.title == this.title &&
          other.intervalDays == this.intervalDays &&
          other.startDate == this.startDate &&
          other.lastCompletedAt == this.lastCompletedAt &&
          other.nextDueAt == this.nextDueAt &&
          other.snoozedUntil == this.snoozedUntil &&
          other.notes == this.notes &&
          other.isEnabled == this.isEnabled);
}

class MaintenanceTasksCompanion extends UpdateCompanion<MaintenanceTask> {
  final Value<int> id;
  final Value<int?> itemId;
  final Value<int?> roomId;
  final Value<String> title;
  final Value<int> intervalDays;
  final Value<DateTime> startDate;
  final Value<DateTime?> lastCompletedAt;
  final Value<DateTime> nextDueAt;
  final Value<DateTime?> snoozedUntil;
  final Value<String?> notes;
  final Value<bool> isEnabled;
  const MaintenanceTasksCompanion({
    this.id = const Value.absent(),
    this.itemId = const Value.absent(),
    this.roomId = const Value.absent(),
    this.title = const Value.absent(),
    this.intervalDays = const Value.absent(),
    this.startDate = const Value.absent(),
    this.lastCompletedAt = const Value.absent(),
    this.nextDueAt = const Value.absent(),
    this.snoozedUntil = const Value.absent(),
    this.notes = const Value.absent(),
    this.isEnabled = const Value.absent(),
  });
  MaintenanceTasksCompanion.insert({
    this.id = const Value.absent(),
    this.itemId = const Value.absent(),
    this.roomId = const Value.absent(),
    required String title,
    required int intervalDays,
    required DateTime startDate,
    this.lastCompletedAt = const Value.absent(),
    required DateTime nextDueAt,
    this.snoozedUntil = const Value.absent(),
    this.notes = const Value.absent(),
    this.isEnabled = const Value.absent(),
  }) : title = Value(title),
       intervalDays = Value(intervalDays),
       startDate = Value(startDate),
       nextDueAt = Value(nextDueAt);
  static Insertable<MaintenanceTask> custom({
    Expression<int>? id,
    Expression<int>? itemId,
    Expression<int>? roomId,
    Expression<String>? title,
    Expression<int>? intervalDays,
    Expression<DateTime>? startDate,
    Expression<DateTime>? lastCompletedAt,
    Expression<DateTime>? nextDueAt,
    Expression<DateTime>? snoozedUntil,
    Expression<String>? notes,
    Expression<bool>? isEnabled,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (itemId != null) 'item_id': itemId,
      if (roomId != null) 'room_id': roomId,
      if (title != null) 'title': title,
      if (intervalDays != null) 'interval_days': intervalDays,
      if (startDate != null) 'start_date': startDate,
      if (lastCompletedAt != null) 'last_completed_at': lastCompletedAt,
      if (nextDueAt != null) 'next_due_at': nextDueAt,
      if (snoozedUntil != null) 'snoozed_until': snoozedUntil,
      if (notes != null) 'notes': notes,
      if (isEnabled != null) 'is_enabled': isEnabled,
    });
  }

  MaintenanceTasksCompanion copyWith({
    Value<int>? id,
    Value<int?>? itemId,
    Value<int?>? roomId,
    Value<String>? title,
    Value<int>? intervalDays,
    Value<DateTime>? startDate,
    Value<DateTime?>? lastCompletedAt,
    Value<DateTime>? nextDueAt,
    Value<DateTime?>? snoozedUntil,
    Value<String?>? notes,
    Value<bool>? isEnabled,
  }) {
    return MaintenanceTasksCompanion(
      id: id ?? this.id,
      itemId: itemId ?? this.itemId,
      roomId: roomId ?? this.roomId,
      title: title ?? this.title,
      intervalDays: intervalDays ?? this.intervalDays,
      startDate: startDate ?? this.startDate,
      lastCompletedAt: lastCompletedAt ?? this.lastCompletedAt,
      nextDueAt: nextDueAt ?? this.nextDueAt,
      snoozedUntil: snoozedUntil ?? this.snoozedUntil,
      notes: notes ?? this.notes,
      isEnabled: isEnabled ?? this.isEnabled,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<int>(itemId.value);
    }
    if (roomId.present) {
      map['room_id'] = Variable<int>(roomId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (intervalDays.present) {
      map['interval_days'] = Variable<int>(intervalDays.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (lastCompletedAt.present) {
      map['last_completed_at'] = Variable<DateTime>(lastCompletedAt.value);
    }
    if (nextDueAt.present) {
      map['next_due_at'] = Variable<DateTime>(nextDueAt.value);
    }
    if (snoozedUntil.present) {
      map['snoozed_until'] = Variable<DateTime>(snoozedUntil.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (isEnabled.present) {
      map['is_enabled'] = Variable<bool>(isEnabled.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MaintenanceTasksCompanion(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('roomId: $roomId, ')
          ..write('title: $title, ')
          ..write('intervalDays: $intervalDays, ')
          ..write('startDate: $startDate, ')
          ..write('lastCompletedAt: $lastCompletedAt, ')
          ..write('nextDueAt: $nextDueAt, ')
          ..write('snoozedUntil: $snoozedUntil, ')
          ..write('notes: $notes, ')
          ..write('isEnabled: $isEnabled')
          ..write(')'))
        .toString();
  }
}

class $ServiceLogsTable extends ServiceLogs
    with TableInfo<$ServiceLogsTable, ServiceLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ServiceLogsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<int> itemId = GeneratedColumn<int>(
    'item_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES home_items (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _taskIdMeta = const VerificationMeta('taskId');
  @override
  late final GeneratedColumn<int> taskId = GeneratedColumn<int>(
    'task_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES maintenance_tasks (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _roomIdMeta = const VerificationMeta('roomId');
  @override
  late final GeneratedColumn<int> roomId = GeneratedColumn<int>(
    'room_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES rooms (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _serviceTypeMeta = const VerificationMeta(
    'serviceType',
  );
  @override
  late final GeneratedColumn<String> serviceType = GeneratedColumn<String>(
    'service_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _performedAtMeta = const VerificationMeta(
    'performedAt',
  );
  @override
  late final GeneratedColumn<DateTime> performedAt = GeneratedColumn<DateTime>(
    'performed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _costMeta = const VerificationMeta('cost');
  @override
  late final GeneratedColumn<double> cost = GeneratedColumn<double>(
    'cost',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _providerMeta = const VerificationMeta(
    'provider',
  );
  @override
  late final GeneratedColumn<String> provider = GeneratedColumn<String>(
    'provider',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _wasSkippedMeta = const VerificationMeta(
    'wasSkipped',
  );
  @override
  late final GeneratedColumn<bool> wasSkipped = GeneratedColumn<bool>(
    'was_skipped',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("was_skipped" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _previousDueAtMeta = const VerificationMeta(
    'previousDueAt',
  );
  @override
  late final GeneratedColumn<DateTime> previousDueAt =
      GeneratedColumn<DateTime>(
        'previous_due_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _previousLastCompletedAtMeta =
      const VerificationMeta('previousLastCompletedAt');
  @override
  late final GeneratedColumn<DateTime> previousLastCompletedAt =
      GeneratedColumn<DateTime>(
        'previous_last_completed_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _previousSnoozedUntilMeta =
      const VerificationMeta('previousSnoozedUntil');
  @override
  late final GeneratedColumn<DateTime> previousSnoozedUntil =
      GeneratedColumn<DateTime>(
        'previous_snoozed_until',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    itemId,
    taskId,
    roomId,
    title,
    serviceType,
    performedAt,
    cost,
    provider,
    notes,
    wasSkipped,
    previousDueAt,
    previousLastCompletedAt,
    previousSnoozedUntil,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'service_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<ServiceLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    }
    if (data.containsKey('task_id')) {
      context.handle(
        _taskIdMeta,
        taskId.isAcceptableOrUnknown(data['task_id']!, _taskIdMeta),
      );
    }
    if (data.containsKey('room_id')) {
      context.handle(
        _roomIdMeta,
        roomId.isAcceptableOrUnknown(data['room_id']!, _roomIdMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('service_type')) {
      context.handle(
        _serviceTypeMeta,
        serviceType.isAcceptableOrUnknown(
          data['service_type']!,
          _serviceTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_serviceTypeMeta);
    }
    if (data.containsKey('performed_at')) {
      context.handle(
        _performedAtMeta,
        performedAt.isAcceptableOrUnknown(
          data['performed_at']!,
          _performedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_performedAtMeta);
    }
    if (data.containsKey('cost')) {
      context.handle(
        _costMeta,
        cost.isAcceptableOrUnknown(data['cost']!, _costMeta),
      );
    }
    if (data.containsKey('provider')) {
      context.handle(
        _providerMeta,
        provider.isAcceptableOrUnknown(data['provider']!, _providerMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('was_skipped')) {
      context.handle(
        _wasSkippedMeta,
        wasSkipped.isAcceptableOrUnknown(data['was_skipped']!, _wasSkippedMeta),
      );
    }
    if (data.containsKey('previous_due_at')) {
      context.handle(
        _previousDueAtMeta,
        previousDueAt.isAcceptableOrUnknown(
          data['previous_due_at']!,
          _previousDueAtMeta,
        ),
      );
    }
    if (data.containsKey('previous_last_completed_at')) {
      context.handle(
        _previousLastCompletedAtMeta,
        previousLastCompletedAt.isAcceptableOrUnknown(
          data['previous_last_completed_at']!,
          _previousLastCompletedAtMeta,
        ),
      );
    }
    if (data.containsKey('previous_snoozed_until')) {
      context.handle(
        _previousSnoozedUntilMeta,
        previousSnoozedUntil.isAcceptableOrUnknown(
          data['previous_snoozed_until']!,
          _previousSnoozedUntilMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ServiceLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ServiceLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}item_id'],
      ),
      taskId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}task_id'],
      ),
      roomId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}room_id'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      serviceType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}service_type'],
      )!,
      performedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}performed_at'],
      )!,
      cost: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}cost'],
      ),
      provider: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}provider'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      wasSkipped: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}was_skipped'],
      )!,
      previousDueAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}previous_due_at'],
      ),
      previousLastCompletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}previous_last_completed_at'],
      ),
      previousSnoozedUntil: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}previous_snoozed_until'],
      ),
    );
  }

  @override
  $ServiceLogsTable createAlias(String alias) {
    return $ServiceLogsTable(attachedDatabase, alias);
  }
}

class ServiceLog extends DataClass implements Insertable<ServiceLog> {
  final int id;
  final int? itemId;
  final int? taskId;
  final int? roomId;
  final String title;
  final String serviceType;
  final DateTime performedAt;
  final double? cost;
  final String? provider;
  final String? notes;
  final bool wasSkipped;
  final DateTime? previousDueAt;
  final DateTime? previousLastCompletedAt;
  final DateTime? previousSnoozedUntil;
  const ServiceLog({
    required this.id,
    this.itemId,
    this.taskId,
    this.roomId,
    required this.title,
    required this.serviceType,
    required this.performedAt,
    this.cost,
    this.provider,
    this.notes,
    required this.wasSkipped,
    this.previousDueAt,
    this.previousLastCompletedAt,
    this.previousSnoozedUntil,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || itemId != null) {
      map['item_id'] = Variable<int>(itemId);
    }
    if (!nullToAbsent || taskId != null) {
      map['task_id'] = Variable<int>(taskId);
    }
    if (!nullToAbsent || roomId != null) {
      map['room_id'] = Variable<int>(roomId);
    }
    map['title'] = Variable<String>(title);
    map['service_type'] = Variable<String>(serviceType);
    map['performed_at'] = Variable<DateTime>(performedAt);
    if (!nullToAbsent || cost != null) {
      map['cost'] = Variable<double>(cost);
    }
    if (!nullToAbsent || provider != null) {
      map['provider'] = Variable<String>(provider);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['was_skipped'] = Variable<bool>(wasSkipped);
    if (!nullToAbsent || previousDueAt != null) {
      map['previous_due_at'] = Variable<DateTime>(previousDueAt);
    }
    if (!nullToAbsent || previousLastCompletedAt != null) {
      map['previous_last_completed_at'] = Variable<DateTime>(
        previousLastCompletedAt,
      );
    }
    if (!nullToAbsent || previousSnoozedUntil != null) {
      map['previous_snoozed_until'] = Variable<DateTime>(previousSnoozedUntil);
    }
    return map;
  }

  ServiceLogsCompanion toCompanion(bool nullToAbsent) {
    return ServiceLogsCompanion(
      id: Value(id),
      itemId: itemId == null && nullToAbsent
          ? const Value.absent()
          : Value(itemId),
      taskId: taskId == null && nullToAbsent
          ? const Value.absent()
          : Value(taskId),
      roomId: roomId == null && nullToAbsent
          ? const Value.absent()
          : Value(roomId),
      title: Value(title),
      serviceType: Value(serviceType),
      performedAt: Value(performedAt),
      cost: cost == null && nullToAbsent ? const Value.absent() : Value(cost),
      provider: provider == null && nullToAbsent
          ? const Value.absent()
          : Value(provider),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      wasSkipped: Value(wasSkipped),
      previousDueAt: previousDueAt == null && nullToAbsent
          ? const Value.absent()
          : Value(previousDueAt),
      previousLastCompletedAt: previousLastCompletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(previousLastCompletedAt),
      previousSnoozedUntil: previousSnoozedUntil == null && nullToAbsent
          ? const Value.absent()
          : Value(previousSnoozedUntil),
    );
  }

  factory ServiceLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ServiceLog(
      id: serializer.fromJson<int>(json['id']),
      itemId: serializer.fromJson<int?>(json['itemId']),
      taskId: serializer.fromJson<int?>(json['taskId']),
      roomId: serializer.fromJson<int?>(json['roomId']),
      title: serializer.fromJson<String>(json['title']),
      serviceType: serializer.fromJson<String>(json['serviceType']),
      performedAt: serializer.fromJson<DateTime>(json['performedAt']),
      cost: serializer.fromJson<double?>(json['cost']),
      provider: serializer.fromJson<String?>(json['provider']),
      notes: serializer.fromJson<String?>(json['notes']),
      wasSkipped: serializer.fromJson<bool>(json['wasSkipped']),
      previousDueAt: serializer.fromJson<DateTime?>(json['previousDueAt']),
      previousLastCompletedAt: serializer.fromJson<DateTime?>(
        json['previousLastCompletedAt'],
      ),
      previousSnoozedUntil: serializer.fromJson<DateTime?>(
        json['previousSnoozedUntil'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'itemId': serializer.toJson<int?>(itemId),
      'taskId': serializer.toJson<int?>(taskId),
      'roomId': serializer.toJson<int?>(roomId),
      'title': serializer.toJson<String>(title),
      'serviceType': serializer.toJson<String>(serviceType),
      'performedAt': serializer.toJson<DateTime>(performedAt),
      'cost': serializer.toJson<double?>(cost),
      'provider': serializer.toJson<String?>(provider),
      'notes': serializer.toJson<String?>(notes),
      'wasSkipped': serializer.toJson<bool>(wasSkipped),
      'previousDueAt': serializer.toJson<DateTime?>(previousDueAt),
      'previousLastCompletedAt': serializer.toJson<DateTime?>(
        previousLastCompletedAt,
      ),
      'previousSnoozedUntil': serializer.toJson<DateTime?>(
        previousSnoozedUntil,
      ),
    };
  }

  ServiceLog copyWith({
    int? id,
    Value<int?> itemId = const Value.absent(),
    Value<int?> taskId = const Value.absent(),
    Value<int?> roomId = const Value.absent(),
    String? title,
    String? serviceType,
    DateTime? performedAt,
    Value<double?> cost = const Value.absent(),
    Value<String?> provider = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    bool? wasSkipped,
    Value<DateTime?> previousDueAt = const Value.absent(),
    Value<DateTime?> previousLastCompletedAt = const Value.absent(),
    Value<DateTime?> previousSnoozedUntil = const Value.absent(),
  }) => ServiceLog(
    id: id ?? this.id,
    itemId: itemId.present ? itemId.value : this.itemId,
    taskId: taskId.present ? taskId.value : this.taskId,
    roomId: roomId.present ? roomId.value : this.roomId,
    title: title ?? this.title,
    serviceType: serviceType ?? this.serviceType,
    performedAt: performedAt ?? this.performedAt,
    cost: cost.present ? cost.value : this.cost,
    provider: provider.present ? provider.value : this.provider,
    notes: notes.present ? notes.value : this.notes,
    wasSkipped: wasSkipped ?? this.wasSkipped,
    previousDueAt: previousDueAt.present
        ? previousDueAt.value
        : this.previousDueAt,
    previousLastCompletedAt: previousLastCompletedAt.present
        ? previousLastCompletedAt.value
        : this.previousLastCompletedAt,
    previousSnoozedUntil: previousSnoozedUntil.present
        ? previousSnoozedUntil.value
        : this.previousSnoozedUntil,
  );
  ServiceLog copyWithCompanion(ServiceLogsCompanion data) {
    return ServiceLog(
      id: data.id.present ? data.id.value : this.id,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      taskId: data.taskId.present ? data.taskId.value : this.taskId,
      roomId: data.roomId.present ? data.roomId.value : this.roomId,
      title: data.title.present ? data.title.value : this.title,
      serviceType: data.serviceType.present
          ? data.serviceType.value
          : this.serviceType,
      performedAt: data.performedAt.present
          ? data.performedAt.value
          : this.performedAt,
      cost: data.cost.present ? data.cost.value : this.cost,
      provider: data.provider.present ? data.provider.value : this.provider,
      notes: data.notes.present ? data.notes.value : this.notes,
      wasSkipped: data.wasSkipped.present
          ? data.wasSkipped.value
          : this.wasSkipped,
      previousDueAt: data.previousDueAt.present
          ? data.previousDueAt.value
          : this.previousDueAt,
      previousLastCompletedAt: data.previousLastCompletedAt.present
          ? data.previousLastCompletedAt.value
          : this.previousLastCompletedAt,
      previousSnoozedUntil: data.previousSnoozedUntil.present
          ? data.previousSnoozedUntil.value
          : this.previousSnoozedUntil,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ServiceLog(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('taskId: $taskId, ')
          ..write('roomId: $roomId, ')
          ..write('title: $title, ')
          ..write('serviceType: $serviceType, ')
          ..write('performedAt: $performedAt, ')
          ..write('cost: $cost, ')
          ..write('provider: $provider, ')
          ..write('notes: $notes, ')
          ..write('wasSkipped: $wasSkipped, ')
          ..write('previousDueAt: $previousDueAt, ')
          ..write('previousLastCompletedAt: $previousLastCompletedAt, ')
          ..write('previousSnoozedUntil: $previousSnoozedUntil')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    itemId,
    taskId,
    roomId,
    title,
    serviceType,
    performedAt,
    cost,
    provider,
    notes,
    wasSkipped,
    previousDueAt,
    previousLastCompletedAt,
    previousSnoozedUntil,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ServiceLog &&
          other.id == this.id &&
          other.itemId == this.itemId &&
          other.taskId == this.taskId &&
          other.roomId == this.roomId &&
          other.title == this.title &&
          other.serviceType == this.serviceType &&
          other.performedAt == this.performedAt &&
          other.cost == this.cost &&
          other.provider == this.provider &&
          other.notes == this.notes &&
          other.wasSkipped == this.wasSkipped &&
          other.previousDueAt == this.previousDueAt &&
          other.previousLastCompletedAt == this.previousLastCompletedAt &&
          other.previousSnoozedUntil == this.previousSnoozedUntil);
}

class ServiceLogsCompanion extends UpdateCompanion<ServiceLog> {
  final Value<int> id;
  final Value<int?> itemId;
  final Value<int?> taskId;
  final Value<int?> roomId;
  final Value<String> title;
  final Value<String> serviceType;
  final Value<DateTime> performedAt;
  final Value<double?> cost;
  final Value<String?> provider;
  final Value<String?> notes;
  final Value<bool> wasSkipped;
  final Value<DateTime?> previousDueAt;
  final Value<DateTime?> previousLastCompletedAt;
  final Value<DateTime?> previousSnoozedUntil;
  const ServiceLogsCompanion({
    this.id = const Value.absent(),
    this.itemId = const Value.absent(),
    this.taskId = const Value.absent(),
    this.roomId = const Value.absent(),
    this.title = const Value.absent(),
    this.serviceType = const Value.absent(),
    this.performedAt = const Value.absent(),
    this.cost = const Value.absent(),
    this.provider = const Value.absent(),
    this.notes = const Value.absent(),
    this.wasSkipped = const Value.absent(),
    this.previousDueAt = const Value.absent(),
    this.previousLastCompletedAt = const Value.absent(),
    this.previousSnoozedUntil = const Value.absent(),
  });
  ServiceLogsCompanion.insert({
    this.id = const Value.absent(),
    this.itemId = const Value.absent(),
    this.taskId = const Value.absent(),
    this.roomId = const Value.absent(),
    required String title,
    required String serviceType,
    required DateTime performedAt,
    this.cost = const Value.absent(),
    this.provider = const Value.absent(),
    this.notes = const Value.absent(),
    this.wasSkipped = const Value.absent(),
    this.previousDueAt = const Value.absent(),
    this.previousLastCompletedAt = const Value.absent(),
    this.previousSnoozedUntil = const Value.absent(),
  }) : title = Value(title),
       serviceType = Value(serviceType),
       performedAt = Value(performedAt);
  static Insertable<ServiceLog> custom({
    Expression<int>? id,
    Expression<int>? itemId,
    Expression<int>? taskId,
    Expression<int>? roomId,
    Expression<String>? title,
    Expression<String>? serviceType,
    Expression<DateTime>? performedAt,
    Expression<double>? cost,
    Expression<String>? provider,
    Expression<String>? notes,
    Expression<bool>? wasSkipped,
    Expression<DateTime>? previousDueAt,
    Expression<DateTime>? previousLastCompletedAt,
    Expression<DateTime>? previousSnoozedUntil,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (itemId != null) 'item_id': itemId,
      if (taskId != null) 'task_id': taskId,
      if (roomId != null) 'room_id': roomId,
      if (title != null) 'title': title,
      if (serviceType != null) 'service_type': serviceType,
      if (performedAt != null) 'performed_at': performedAt,
      if (cost != null) 'cost': cost,
      if (provider != null) 'provider': provider,
      if (notes != null) 'notes': notes,
      if (wasSkipped != null) 'was_skipped': wasSkipped,
      if (previousDueAt != null) 'previous_due_at': previousDueAt,
      if (previousLastCompletedAt != null)
        'previous_last_completed_at': previousLastCompletedAt,
      if (previousSnoozedUntil != null)
        'previous_snoozed_until': previousSnoozedUntil,
    });
  }

  ServiceLogsCompanion copyWith({
    Value<int>? id,
    Value<int?>? itemId,
    Value<int?>? taskId,
    Value<int?>? roomId,
    Value<String>? title,
    Value<String>? serviceType,
    Value<DateTime>? performedAt,
    Value<double?>? cost,
    Value<String?>? provider,
    Value<String?>? notes,
    Value<bool>? wasSkipped,
    Value<DateTime?>? previousDueAt,
    Value<DateTime?>? previousLastCompletedAt,
    Value<DateTime?>? previousSnoozedUntil,
  }) {
    return ServiceLogsCompanion(
      id: id ?? this.id,
      itemId: itemId ?? this.itemId,
      taskId: taskId ?? this.taskId,
      roomId: roomId ?? this.roomId,
      title: title ?? this.title,
      serviceType: serviceType ?? this.serviceType,
      performedAt: performedAt ?? this.performedAt,
      cost: cost ?? this.cost,
      provider: provider ?? this.provider,
      notes: notes ?? this.notes,
      wasSkipped: wasSkipped ?? this.wasSkipped,
      previousDueAt: previousDueAt ?? this.previousDueAt,
      previousLastCompletedAt:
          previousLastCompletedAt ?? this.previousLastCompletedAt,
      previousSnoozedUntil: previousSnoozedUntil ?? this.previousSnoozedUntil,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<int>(itemId.value);
    }
    if (taskId.present) {
      map['task_id'] = Variable<int>(taskId.value);
    }
    if (roomId.present) {
      map['room_id'] = Variable<int>(roomId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (serviceType.present) {
      map['service_type'] = Variable<String>(serviceType.value);
    }
    if (performedAt.present) {
      map['performed_at'] = Variable<DateTime>(performedAt.value);
    }
    if (cost.present) {
      map['cost'] = Variable<double>(cost.value);
    }
    if (provider.present) {
      map['provider'] = Variable<String>(provider.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (wasSkipped.present) {
      map['was_skipped'] = Variable<bool>(wasSkipped.value);
    }
    if (previousDueAt.present) {
      map['previous_due_at'] = Variable<DateTime>(previousDueAt.value);
    }
    if (previousLastCompletedAt.present) {
      map['previous_last_completed_at'] = Variable<DateTime>(
        previousLastCompletedAt.value,
      );
    }
    if (previousSnoozedUntil.present) {
      map['previous_snoozed_until'] = Variable<DateTime>(
        previousSnoozedUntil.value,
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ServiceLogsCompanion(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('taskId: $taskId, ')
          ..write('roomId: $roomId, ')
          ..write('title: $title, ')
          ..write('serviceType: $serviceType, ')
          ..write('performedAt: $performedAt, ')
          ..write('cost: $cost, ')
          ..write('provider: $provider, ')
          ..write('notes: $notes, ')
          ..write('wasSkipped: $wasSkipped, ')
          ..write('previousDueAt: $previousDueAt, ')
          ..write('previousLastCompletedAt: $previousLastCompletedAt, ')
          ..write('previousSnoozedUntil: $previousSnoozedUntil')
          ..write(')'))
        .toString();
  }
}

class $ItemDocumentsTable extends ItemDocuments
    with TableInfo<$ItemDocumentsTable, ItemDocument> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ItemDocumentsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<int> itemId = GeneratedColumn<int>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES home_items (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _docTypeMeta = const VerificationMeta(
    'docType',
  );
  @override
  late final GeneratedColumn<String> docType = GeneratedColumn<String>(
    'doc_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _filePathMeta = const VerificationMeta(
    'filePath',
  );
  @override
  late final GeneratedColumn<String> filePath = GeneratedColumn<String>(
    'file_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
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
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    itemId,
    title,
    docType,
    date,
    filePath,
    notes,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'item_documents';
  @override
  VerificationContext validateIntegrity(
    Insertable<ItemDocument> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('doc_type')) {
      context.handle(
        _docTypeMeta,
        docType.isAcceptableOrUnknown(data['doc_type']!, _docTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_docTypeMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('file_path')) {
      context.handle(
        _filePathMeta,
        filePath.isAcceptableOrUnknown(data['file_path']!, _filePathMeta),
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
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ItemDocument map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ItemDocument(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}item_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      docType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}doc_type'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      filePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_path'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ItemDocumentsTable createAlias(String alias) {
    return $ItemDocumentsTable(attachedDatabase, alias);
  }
}

class ItemDocument extends DataClass implements Insertable<ItemDocument> {
  final int id;
  final int itemId;
  final String title;
  final String docType;
  final DateTime date;
  final String? filePath;
  final String? notes;
  final DateTime createdAt;
  const ItemDocument({
    required this.id,
    required this.itemId,
    required this.title,
    required this.docType,
    required this.date,
    this.filePath,
    this.notes,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['item_id'] = Variable<int>(itemId);
    map['title'] = Variable<String>(title);
    map['doc_type'] = Variable<String>(docType);
    map['date'] = Variable<DateTime>(date);
    if (!nullToAbsent || filePath != null) {
      map['file_path'] = Variable<String>(filePath);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ItemDocumentsCompanion toCompanion(bool nullToAbsent) {
    return ItemDocumentsCompanion(
      id: Value(id),
      itemId: Value(itemId),
      title: Value(title),
      docType: Value(docType),
      date: Value(date),
      filePath: filePath == null && nullToAbsent
          ? const Value.absent()
          : Value(filePath),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory ItemDocument.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ItemDocument(
      id: serializer.fromJson<int>(json['id']),
      itemId: serializer.fromJson<int>(json['itemId']),
      title: serializer.fromJson<String>(json['title']),
      docType: serializer.fromJson<String>(json['docType']),
      date: serializer.fromJson<DateTime>(json['date']),
      filePath: serializer.fromJson<String?>(json['filePath']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'itemId': serializer.toJson<int>(itemId),
      'title': serializer.toJson<String>(title),
      'docType': serializer.toJson<String>(docType),
      'date': serializer.toJson<DateTime>(date),
      'filePath': serializer.toJson<String?>(filePath),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ItemDocument copyWith({
    int? id,
    int? itemId,
    String? title,
    String? docType,
    DateTime? date,
    Value<String?> filePath = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
  }) => ItemDocument(
    id: id ?? this.id,
    itemId: itemId ?? this.itemId,
    title: title ?? this.title,
    docType: docType ?? this.docType,
    date: date ?? this.date,
    filePath: filePath.present ? filePath.value : this.filePath,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
  );
  ItemDocument copyWithCompanion(ItemDocumentsCompanion data) {
    return ItemDocument(
      id: data.id.present ? data.id.value : this.id,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      title: data.title.present ? data.title.value : this.title,
      docType: data.docType.present ? data.docType.value : this.docType,
      date: data.date.present ? data.date.value : this.date,
      filePath: data.filePath.present ? data.filePath.value : this.filePath,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ItemDocument(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('title: $title, ')
          ..write('docType: $docType, ')
          ..write('date: $date, ')
          ..write('filePath: $filePath, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, itemId, title, docType, date, filePath, notes, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ItemDocument &&
          other.id == this.id &&
          other.itemId == this.itemId &&
          other.title == this.title &&
          other.docType == this.docType &&
          other.date == this.date &&
          other.filePath == this.filePath &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class ItemDocumentsCompanion extends UpdateCompanion<ItemDocument> {
  final Value<int> id;
  final Value<int> itemId;
  final Value<String> title;
  final Value<String> docType;
  final Value<DateTime> date;
  final Value<String?> filePath;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  const ItemDocumentsCompanion({
    this.id = const Value.absent(),
    this.itemId = const Value.absent(),
    this.title = const Value.absent(),
    this.docType = const Value.absent(),
    this.date = const Value.absent(),
    this.filePath = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ItemDocumentsCompanion.insert({
    this.id = const Value.absent(),
    required int itemId,
    required String title,
    required String docType,
    required DateTime date,
    this.filePath = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime createdAt,
  }) : itemId = Value(itemId),
       title = Value(title),
       docType = Value(docType),
       date = Value(date),
       createdAt = Value(createdAt);
  static Insertable<ItemDocument> custom({
    Expression<int>? id,
    Expression<int>? itemId,
    Expression<String>? title,
    Expression<String>? docType,
    Expression<DateTime>? date,
    Expression<String>? filePath,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (itemId != null) 'item_id': itemId,
      if (title != null) 'title': title,
      if (docType != null) 'doc_type': docType,
      if (date != null) 'date': date,
      if (filePath != null) 'file_path': filePath,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ItemDocumentsCompanion copyWith({
    Value<int>? id,
    Value<int>? itemId,
    Value<String>? title,
    Value<String>? docType,
    Value<DateTime>? date,
    Value<String?>? filePath,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
  }) {
    return ItemDocumentsCompanion(
      id: id ?? this.id,
      itemId: itemId ?? this.itemId,
      title: title ?? this.title,
      docType: docType ?? this.docType,
      date: date ?? this.date,
      filePath: filePath ?? this.filePath,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<int>(itemId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (docType.present) {
      map['doc_type'] = Variable<String>(docType.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (filePath.present) {
      map['file_path'] = Variable<String>(filePath.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ItemDocumentsCompanion(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('title: $title, ')
          ..write('docType: $docType, ')
          ..write('date: $date, ')
          ..write('filePath: $filePath, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTable extends AppSettings
    with TableInfo<$AppSettingsTable, AppSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _themeModeMeta = const VerificationMeta(
    'themeMode',
  );
  @override
  late final GeneratedColumn<String> themeMode = GeneratedColumn<String>(
    'theme_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('system'),
  );
  static const VerificationMeta _currencyMeta = const VerificationMeta(
    'currency',
  );
  @override
  late final GeneratedColumn<String> currency = GeneratedColumn<String>(
    'currency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('USD'),
  );
  static const VerificationMeta _notificationsEnabledMeta =
      const VerificationMeta('notificationsEnabled');
  @override
  late final GeneratedColumn<bool> notificationsEnabled = GeneratedColumn<bool>(
    'notifications_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("notifications_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _onboardingCompletedMeta =
      const VerificationMeta('onboardingCompleted');
  @override
  late final GeneratedColumn<bool> onboardingCompleted = GeneratedColumn<bool>(
    'onboarding_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("onboarding_completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _digestEnabledMeta = const VerificationMeta(
    'digestEnabled',
  );
  @override
  late final GeneratedColumn<bool> digestEnabled = GeneratedColumn<bool>(
    'digest_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("digest_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _digestHourMeta = const VerificationMeta(
    'digestHour',
  );
  @override
  late final GeneratedColumn<int> digestHour = GeneratedColumn<int>(
    'digest_hour',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(8),
  );
  static const VerificationMeta _quietStartHourMeta = const VerificationMeta(
    'quietStartHour',
  );
  @override
  late final GeneratedColumn<int> quietStartHour = GeneratedColumn<int>(
    'quiet_start_hour',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(22),
  );
  static const VerificationMeta _quietEndHourMeta = const VerificationMeta(
    'quietEndHour',
  );
  @override
  late final GeneratedColumn<int> quietEndHour = GeneratedColumn<int>(
    'quiet_end_hour',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(7),
  );
  static const VerificationMeta _reduceMotionMeta = const VerificationMeta(
    'reduceMotion',
  );
  @override
  late final GeneratedColumn<bool> reduceMotion = GeneratedColumn<bool>(
    'reduce_motion',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("reduce_motion" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _largeTextMeta = const VerificationMeta(
    'largeText',
  );
  @override
  late final GeneratedColumn<bool> largeText = GeneratedColumn<bool>(
    'large_text',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("large_text" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    themeMode,
    currency,
    notificationsEnabled,
    onboardingCompleted,
    digestEnabled,
    digestHour,
    quietStartHour,
    quietEndHour,
    reduceMotion,
    largeText,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSetting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('theme_mode')) {
      context.handle(
        _themeModeMeta,
        themeMode.isAcceptableOrUnknown(data['theme_mode']!, _themeModeMeta),
      );
    }
    if (data.containsKey('currency')) {
      context.handle(
        _currencyMeta,
        currency.isAcceptableOrUnknown(data['currency']!, _currencyMeta),
      );
    }
    if (data.containsKey('notifications_enabled')) {
      context.handle(
        _notificationsEnabledMeta,
        notificationsEnabled.isAcceptableOrUnknown(
          data['notifications_enabled']!,
          _notificationsEnabledMeta,
        ),
      );
    }
    if (data.containsKey('onboarding_completed')) {
      context.handle(
        _onboardingCompletedMeta,
        onboardingCompleted.isAcceptableOrUnknown(
          data['onboarding_completed']!,
          _onboardingCompletedMeta,
        ),
      );
    }
    if (data.containsKey('digest_enabled')) {
      context.handle(
        _digestEnabledMeta,
        digestEnabled.isAcceptableOrUnknown(
          data['digest_enabled']!,
          _digestEnabledMeta,
        ),
      );
    }
    if (data.containsKey('digest_hour')) {
      context.handle(
        _digestHourMeta,
        digestHour.isAcceptableOrUnknown(data['digest_hour']!, _digestHourMeta),
      );
    }
    if (data.containsKey('quiet_start_hour')) {
      context.handle(
        _quietStartHourMeta,
        quietStartHour.isAcceptableOrUnknown(
          data['quiet_start_hour']!,
          _quietStartHourMeta,
        ),
      );
    }
    if (data.containsKey('quiet_end_hour')) {
      context.handle(
        _quietEndHourMeta,
        quietEndHour.isAcceptableOrUnknown(
          data['quiet_end_hour']!,
          _quietEndHourMeta,
        ),
      );
    }
    if (data.containsKey('reduce_motion')) {
      context.handle(
        _reduceMotionMeta,
        reduceMotion.isAcceptableOrUnknown(
          data['reduce_motion']!,
          _reduceMotionMeta,
        ),
      );
    }
    if (data.containsKey('large_text')) {
      context.handle(
        _largeTextMeta,
        largeText.isAcceptableOrUnknown(data['large_text']!, _largeTextMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSetting(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      themeMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme_mode'],
      )!,
      currency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency'],
      )!,
      notificationsEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notifications_enabled'],
      )!,
      onboardingCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}onboarding_completed'],
      )!,
      digestEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}digest_enabled'],
      )!,
      digestHour: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}digest_hour'],
      )!,
      quietStartHour: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quiet_start_hour'],
      )!,
      quietEndHour: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quiet_end_hour'],
      )!,
      reduceMotion: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}reduce_motion'],
      )!,
      largeText: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}large_text'],
      )!,
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }
}

class AppSetting extends DataClass implements Insertable<AppSetting> {
  final int id;
  final String themeMode;
  final String currency;
  final bool notificationsEnabled;
  final bool onboardingCompleted;
  final bool digestEnabled;
  final int digestHour;
  final int quietStartHour;
  final int quietEndHour;
  final bool reduceMotion;
  final bool largeText;
  const AppSetting({
    required this.id,
    required this.themeMode,
    required this.currency,
    required this.notificationsEnabled,
    required this.onboardingCompleted,
    required this.digestEnabled,
    required this.digestHour,
    required this.quietStartHour,
    required this.quietEndHour,
    required this.reduceMotion,
    required this.largeText,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['theme_mode'] = Variable<String>(themeMode);
    map['currency'] = Variable<String>(currency);
    map['notifications_enabled'] = Variable<bool>(notificationsEnabled);
    map['onboarding_completed'] = Variable<bool>(onboardingCompleted);
    map['digest_enabled'] = Variable<bool>(digestEnabled);
    map['digest_hour'] = Variable<int>(digestHour);
    map['quiet_start_hour'] = Variable<int>(quietStartHour);
    map['quiet_end_hour'] = Variable<int>(quietEndHour);
    map['reduce_motion'] = Variable<bool>(reduceMotion);
    map['large_text'] = Variable<bool>(largeText);
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(
      id: Value(id),
      themeMode: Value(themeMode),
      currency: Value(currency),
      notificationsEnabled: Value(notificationsEnabled),
      onboardingCompleted: Value(onboardingCompleted),
      digestEnabled: Value(digestEnabled),
      digestHour: Value(digestHour),
      quietStartHour: Value(quietStartHour),
      quietEndHour: Value(quietEndHour),
      reduceMotion: Value(reduceMotion),
      largeText: Value(largeText),
    );
  }

  factory AppSetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSetting(
      id: serializer.fromJson<int>(json['id']),
      themeMode: serializer.fromJson<String>(json['themeMode']),
      currency: serializer.fromJson<String>(json['currency']),
      notificationsEnabled: serializer.fromJson<bool>(
        json['notificationsEnabled'],
      ),
      onboardingCompleted: serializer.fromJson<bool>(
        json['onboardingCompleted'],
      ),
      digestEnabled: serializer.fromJson<bool>(json['digestEnabled']),
      digestHour: serializer.fromJson<int>(json['digestHour']),
      quietStartHour: serializer.fromJson<int>(json['quietStartHour']),
      quietEndHour: serializer.fromJson<int>(json['quietEndHour']),
      reduceMotion: serializer.fromJson<bool>(json['reduceMotion']),
      largeText: serializer.fromJson<bool>(json['largeText']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'themeMode': serializer.toJson<String>(themeMode),
      'currency': serializer.toJson<String>(currency),
      'notificationsEnabled': serializer.toJson<bool>(notificationsEnabled),
      'onboardingCompleted': serializer.toJson<bool>(onboardingCompleted),
      'digestEnabled': serializer.toJson<bool>(digestEnabled),
      'digestHour': serializer.toJson<int>(digestHour),
      'quietStartHour': serializer.toJson<int>(quietStartHour),
      'quietEndHour': serializer.toJson<int>(quietEndHour),
      'reduceMotion': serializer.toJson<bool>(reduceMotion),
      'largeText': serializer.toJson<bool>(largeText),
    };
  }

  AppSetting copyWith({
    int? id,
    String? themeMode,
    String? currency,
    bool? notificationsEnabled,
    bool? onboardingCompleted,
    bool? digestEnabled,
    int? digestHour,
    int? quietStartHour,
    int? quietEndHour,
    bool? reduceMotion,
    bool? largeText,
  }) => AppSetting(
    id: id ?? this.id,
    themeMode: themeMode ?? this.themeMode,
    currency: currency ?? this.currency,
    notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
    digestEnabled: digestEnabled ?? this.digestEnabled,
    digestHour: digestHour ?? this.digestHour,
    quietStartHour: quietStartHour ?? this.quietStartHour,
    quietEndHour: quietEndHour ?? this.quietEndHour,
    reduceMotion: reduceMotion ?? this.reduceMotion,
    largeText: largeText ?? this.largeText,
  );
  AppSetting copyWithCompanion(AppSettingsCompanion data) {
    return AppSetting(
      id: data.id.present ? data.id.value : this.id,
      themeMode: data.themeMode.present ? data.themeMode.value : this.themeMode,
      currency: data.currency.present ? data.currency.value : this.currency,
      notificationsEnabled: data.notificationsEnabled.present
          ? data.notificationsEnabled.value
          : this.notificationsEnabled,
      onboardingCompleted: data.onboardingCompleted.present
          ? data.onboardingCompleted.value
          : this.onboardingCompleted,
      digestEnabled: data.digestEnabled.present
          ? data.digestEnabled.value
          : this.digestEnabled,
      digestHour: data.digestHour.present
          ? data.digestHour.value
          : this.digestHour,
      quietStartHour: data.quietStartHour.present
          ? data.quietStartHour.value
          : this.quietStartHour,
      quietEndHour: data.quietEndHour.present
          ? data.quietEndHour.value
          : this.quietEndHour,
      reduceMotion: data.reduceMotion.present
          ? data.reduceMotion.value
          : this.reduceMotion,
      largeText: data.largeText.present ? data.largeText.value : this.largeText,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSetting(')
          ..write('id: $id, ')
          ..write('themeMode: $themeMode, ')
          ..write('currency: $currency, ')
          ..write('notificationsEnabled: $notificationsEnabled, ')
          ..write('onboardingCompleted: $onboardingCompleted, ')
          ..write('digestEnabled: $digestEnabled, ')
          ..write('digestHour: $digestHour, ')
          ..write('quietStartHour: $quietStartHour, ')
          ..write('quietEndHour: $quietEndHour, ')
          ..write('reduceMotion: $reduceMotion, ')
          ..write('largeText: $largeText')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    themeMode,
    currency,
    notificationsEnabled,
    onboardingCompleted,
    digestEnabled,
    digestHour,
    quietStartHour,
    quietEndHour,
    reduceMotion,
    largeText,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSetting &&
          other.id == this.id &&
          other.themeMode == this.themeMode &&
          other.currency == this.currency &&
          other.notificationsEnabled == this.notificationsEnabled &&
          other.onboardingCompleted == this.onboardingCompleted &&
          other.digestEnabled == this.digestEnabled &&
          other.digestHour == this.digestHour &&
          other.quietStartHour == this.quietStartHour &&
          other.quietEndHour == this.quietEndHour &&
          other.reduceMotion == this.reduceMotion &&
          other.largeText == this.largeText);
}

class AppSettingsCompanion extends UpdateCompanion<AppSetting> {
  final Value<int> id;
  final Value<String> themeMode;
  final Value<String> currency;
  final Value<bool> notificationsEnabled;
  final Value<bool> onboardingCompleted;
  final Value<bool> digestEnabled;
  final Value<int> digestHour;
  final Value<int> quietStartHour;
  final Value<int> quietEndHour;
  final Value<bool> reduceMotion;
  final Value<bool> largeText;
  const AppSettingsCompanion({
    this.id = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.currency = const Value.absent(),
    this.notificationsEnabled = const Value.absent(),
    this.onboardingCompleted = const Value.absent(),
    this.digestEnabled = const Value.absent(),
    this.digestHour = const Value.absent(),
    this.quietStartHour = const Value.absent(),
    this.quietEndHour = const Value.absent(),
    this.reduceMotion = const Value.absent(),
    this.largeText = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    this.id = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.currency = const Value.absent(),
    this.notificationsEnabled = const Value.absent(),
    this.onboardingCompleted = const Value.absent(),
    this.digestEnabled = const Value.absent(),
    this.digestHour = const Value.absent(),
    this.quietStartHour = const Value.absent(),
    this.quietEndHour = const Value.absent(),
    this.reduceMotion = const Value.absent(),
    this.largeText = const Value.absent(),
  });
  static Insertable<AppSetting> custom({
    Expression<int>? id,
    Expression<String>? themeMode,
    Expression<String>? currency,
    Expression<bool>? notificationsEnabled,
    Expression<bool>? onboardingCompleted,
    Expression<bool>? digestEnabled,
    Expression<int>? digestHour,
    Expression<int>? quietStartHour,
    Expression<int>? quietEndHour,
    Expression<bool>? reduceMotion,
    Expression<bool>? largeText,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (themeMode != null) 'theme_mode': themeMode,
      if (currency != null) 'currency': currency,
      if (notificationsEnabled != null)
        'notifications_enabled': notificationsEnabled,
      if (onboardingCompleted != null)
        'onboarding_completed': onboardingCompleted,
      if (digestEnabled != null) 'digest_enabled': digestEnabled,
      if (digestHour != null) 'digest_hour': digestHour,
      if (quietStartHour != null) 'quiet_start_hour': quietStartHour,
      if (quietEndHour != null) 'quiet_end_hour': quietEndHour,
      if (reduceMotion != null) 'reduce_motion': reduceMotion,
      if (largeText != null) 'large_text': largeText,
    });
  }

  AppSettingsCompanion copyWith({
    Value<int>? id,
    Value<String>? themeMode,
    Value<String>? currency,
    Value<bool>? notificationsEnabled,
    Value<bool>? onboardingCompleted,
    Value<bool>? digestEnabled,
    Value<int>? digestHour,
    Value<int>? quietStartHour,
    Value<int>? quietEndHour,
    Value<bool>? reduceMotion,
    Value<bool>? largeText,
  }) {
    return AppSettingsCompanion(
      id: id ?? this.id,
      themeMode: themeMode ?? this.themeMode,
      currency: currency ?? this.currency,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
      digestEnabled: digestEnabled ?? this.digestEnabled,
      digestHour: digestHour ?? this.digestHour,
      quietStartHour: quietStartHour ?? this.quietStartHour,
      quietEndHour: quietEndHour ?? this.quietEndHour,
      reduceMotion: reduceMotion ?? this.reduceMotion,
      largeText: largeText ?? this.largeText,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (themeMode.present) {
      map['theme_mode'] = Variable<String>(themeMode.value);
    }
    if (currency.present) {
      map['currency'] = Variable<String>(currency.value);
    }
    if (notificationsEnabled.present) {
      map['notifications_enabled'] = Variable<bool>(notificationsEnabled.value);
    }
    if (onboardingCompleted.present) {
      map['onboarding_completed'] = Variable<bool>(onboardingCompleted.value);
    }
    if (digestEnabled.present) {
      map['digest_enabled'] = Variable<bool>(digestEnabled.value);
    }
    if (digestHour.present) {
      map['digest_hour'] = Variable<int>(digestHour.value);
    }
    if (quietStartHour.present) {
      map['quiet_start_hour'] = Variable<int>(quietStartHour.value);
    }
    if (quietEndHour.present) {
      map['quiet_end_hour'] = Variable<int>(quietEndHour.value);
    }
    if (reduceMotion.present) {
      map['reduce_motion'] = Variable<bool>(reduceMotion.value);
    }
    if (largeText.present) {
      map['large_text'] = Variable<bool>(largeText.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('id: $id, ')
          ..write('themeMode: $themeMode, ')
          ..write('currency: $currency, ')
          ..write('notificationsEnabled: $notificationsEnabled, ')
          ..write('onboardingCompleted: $onboardingCompleted, ')
          ..write('digestEnabled: $digestEnabled, ')
          ..write('digestHour: $digestHour, ')
          ..write('quietStartHour: $quietStartHour, ')
          ..write('quietEndHour: $quietEndHour, ')
          ..write('reduceMotion: $reduceMotion, ')
          ..write('largeText: $largeText')
          ..write(')'))
        .toString();
  }
}

class $BudgetsTable extends Budgets with TableInfo<$BudgetsTable, Budget> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BudgetsTable(this.attachedDatabase, [this._alias]);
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
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 80,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scopeMeta = const VerificationMeta('scope');
  @override
  late final GeneratedColumn<String> scope = GeneratedColumn<String>(
    'scope',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('home'),
  );
  static const VerificationMeta _roomIdMeta = const VerificationMeta('roomId');
  @override
  late final GeneratedColumn<int> roomId = GeneratedColumn<int>(
    'room_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES rooms (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _monthlyLimitMeta = const VerificationMeta(
    'monthlyLimit',
  );
  @override
  late final GeneratedColumn<double> monthlyLimit = GeneratedColumn<double>(
    'monthly_limit',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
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
    requiredDuringInsert: true,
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
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    scope,
    roomId,
    category,
    monthlyLimit,
    notes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'budgets';
  @override
  VerificationContext validateIntegrity(
    Insertable<Budget> instance, {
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
    if (data.containsKey('scope')) {
      context.handle(
        _scopeMeta,
        scope.isAcceptableOrUnknown(data['scope']!, _scopeMeta),
      );
    }
    if (data.containsKey('room_id')) {
      context.handle(
        _roomIdMeta,
        roomId.isAcceptableOrUnknown(data['room_id']!, _roomIdMeta),
      );
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    }
    if (data.containsKey('monthly_limit')) {
      context.handle(
        _monthlyLimitMeta,
        monthlyLimit.isAcceptableOrUnknown(
          data['monthly_limit']!,
          _monthlyLimitMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_monthlyLimitMeta);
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
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Budget map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Budget(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      scope: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scope'],
      )!,
      roomId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}room_id'],
      ),
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      ),
      monthlyLimit: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}monthly_limit'],
      )!,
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
  $BudgetsTable createAlias(String alias) {
    return $BudgetsTable(attachedDatabase, alias);
  }
}

class Budget extends DataClass implements Insertable<Budget> {
  final int id;
  final String name;
  final String scope;
  final int? roomId;
  final String? category;
  final double monthlyLimit;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Budget({
    required this.id,
    required this.name,
    required this.scope,
    this.roomId,
    this.category,
    required this.monthlyLimit,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['scope'] = Variable<String>(scope);
    if (!nullToAbsent || roomId != null) {
      map['room_id'] = Variable<int>(roomId);
    }
    if (!nullToAbsent || category != null) {
      map['category'] = Variable<String>(category);
    }
    map['monthly_limit'] = Variable<double>(monthlyLimit);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  BudgetsCompanion toCompanion(bool nullToAbsent) {
    return BudgetsCompanion(
      id: Value(id),
      name: Value(name),
      scope: Value(scope),
      roomId: roomId == null && nullToAbsent
          ? const Value.absent()
          : Value(roomId),
      category: category == null && nullToAbsent
          ? const Value.absent()
          : Value(category),
      monthlyLimit: Value(monthlyLimit),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Budget.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Budget(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      scope: serializer.fromJson<String>(json['scope']),
      roomId: serializer.fromJson<int?>(json['roomId']),
      category: serializer.fromJson<String?>(json['category']),
      monthlyLimit: serializer.fromJson<double>(json['monthlyLimit']),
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
      'scope': serializer.toJson<String>(scope),
      'roomId': serializer.toJson<int?>(roomId),
      'category': serializer.toJson<String?>(category),
      'monthlyLimit': serializer.toJson<double>(monthlyLimit),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Budget copyWith({
    int? id,
    String? name,
    String? scope,
    Value<int?> roomId = const Value.absent(),
    Value<String?> category = const Value.absent(),
    double? monthlyLimit,
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Budget(
    id: id ?? this.id,
    name: name ?? this.name,
    scope: scope ?? this.scope,
    roomId: roomId.present ? roomId.value : this.roomId,
    category: category.present ? category.value : this.category,
    monthlyLimit: monthlyLimit ?? this.monthlyLimit,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Budget copyWithCompanion(BudgetsCompanion data) {
    return Budget(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      scope: data.scope.present ? data.scope.value : this.scope,
      roomId: data.roomId.present ? data.roomId.value : this.roomId,
      category: data.category.present ? data.category.value : this.category,
      monthlyLimit: data.monthlyLimit.present
          ? data.monthlyLimit.value
          : this.monthlyLimit,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Budget(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('scope: $scope, ')
          ..write('roomId: $roomId, ')
          ..write('category: $category, ')
          ..write('monthlyLimit: $monthlyLimit, ')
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
    scope,
    roomId,
    category,
    monthlyLimit,
    notes,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Budget &&
          other.id == this.id &&
          other.name == this.name &&
          other.scope == this.scope &&
          other.roomId == this.roomId &&
          other.category == this.category &&
          other.monthlyLimit == this.monthlyLimit &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class BudgetsCompanion extends UpdateCompanion<Budget> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> scope;
  final Value<int?> roomId;
  final Value<String?> category;
  final Value<double> monthlyLimit;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const BudgetsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.scope = const Value.absent(),
    this.roomId = const Value.absent(),
    this.category = const Value.absent(),
    this.monthlyLimit = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  BudgetsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.scope = const Value.absent(),
    this.roomId = const Value.absent(),
    this.category = const Value.absent(),
    required double monthlyLimit,
    this.notes = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : name = Value(name),
       monthlyLimit = Value(monthlyLimit),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Budget> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? scope,
    Expression<int>? roomId,
    Expression<String>? category,
    Expression<double>? monthlyLimit,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (scope != null) 'scope': scope,
      if (roomId != null) 'room_id': roomId,
      if (category != null) 'category': category,
      if (monthlyLimit != null) 'monthly_limit': monthlyLimit,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  BudgetsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? scope,
    Value<int?>? roomId,
    Value<String?>? category,
    Value<double>? monthlyLimit,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return BudgetsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      scope: scope ?? this.scope,
      roomId: roomId ?? this.roomId,
      category: category ?? this.category,
      monthlyLimit: monthlyLimit ?? this.monthlyLimit,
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
    if (scope.present) {
      map['scope'] = Variable<String>(scope.value);
    }
    if (roomId.present) {
      map['room_id'] = Variable<int>(roomId.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (monthlyLimit.present) {
      map['monthly_limit'] = Variable<double>(monthlyLimit.value);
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
    return (StringBuffer('BudgetsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('scope: $scope, ')
          ..write('roomId: $roomId, ')
          ..write('category: $category, ')
          ..write('monthlyLimit: $monthlyLimit, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $MeterReadingsTable extends MeterReadings
    with TableInfo<$MeterReadingsTable, MeterReading> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MeterReadingsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _meterTypeMeta = const VerificationMeta(
    'meterType',
  );
  @override
  late final GeneratedColumn<String> meterType = GeneratedColumn<String>(
    'meter_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _readingMeta = const VerificationMeta(
    'reading',
  );
  @override
  late final GeneratedColumn<double> reading = GeneratedColumn<double>(
    'reading',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('kWh'),
  );
  static const VerificationMeta _readAtMeta = const VerificationMeta('readAt');
  @override
  late final GeneratedColumn<DateTime> readAt = GeneratedColumn<DateTime>(
    'read_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _costPerUnitMeta = const VerificationMeta(
    'costPerUnit',
  );
  @override
  late final GeneratedColumn<double> costPerUnit = GeneratedColumn<double>(
    'cost_per_unit',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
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
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    meterType,
    reading,
    unit,
    readAt,
    costPerUnit,
    notes,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'meter_readings';
  @override
  VerificationContext validateIntegrity(
    Insertable<MeterReading> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('meter_type')) {
      context.handle(
        _meterTypeMeta,
        meterType.isAcceptableOrUnknown(data['meter_type']!, _meterTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_meterTypeMeta);
    }
    if (data.containsKey('reading')) {
      context.handle(
        _readingMeta,
        reading.isAcceptableOrUnknown(data['reading']!, _readingMeta),
      );
    } else if (isInserting) {
      context.missing(_readingMeta);
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    }
    if (data.containsKey('read_at')) {
      context.handle(
        _readAtMeta,
        readAt.isAcceptableOrUnknown(data['read_at']!, _readAtMeta),
      );
    } else if (isInserting) {
      context.missing(_readAtMeta);
    }
    if (data.containsKey('cost_per_unit')) {
      context.handle(
        _costPerUnitMeta,
        costPerUnit.isAcceptableOrUnknown(
          data['cost_per_unit']!,
          _costPerUnitMeta,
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
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MeterReading map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MeterReading(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      meterType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meter_type'],
      )!,
      reading: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}reading'],
      )!,
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      )!,
      readAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}read_at'],
      )!,
      costPerUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}cost_per_unit'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $MeterReadingsTable createAlias(String alias) {
    return $MeterReadingsTable(attachedDatabase, alias);
  }
}

class MeterReading extends DataClass implements Insertable<MeterReading> {
  final int id;
  final String meterType;
  final double reading;
  final String unit;
  final DateTime readAt;
  final double? costPerUnit;
  final String? notes;
  final DateTime createdAt;
  const MeterReading({
    required this.id,
    required this.meterType,
    required this.reading,
    required this.unit,
    required this.readAt,
    this.costPerUnit,
    this.notes,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['meter_type'] = Variable<String>(meterType);
    map['reading'] = Variable<double>(reading);
    map['unit'] = Variable<String>(unit);
    map['read_at'] = Variable<DateTime>(readAt);
    if (!nullToAbsent || costPerUnit != null) {
      map['cost_per_unit'] = Variable<double>(costPerUnit);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  MeterReadingsCompanion toCompanion(bool nullToAbsent) {
    return MeterReadingsCompanion(
      id: Value(id),
      meterType: Value(meterType),
      reading: Value(reading),
      unit: Value(unit),
      readAt: Value(readAt),
      costPerUnit: costPerUnit == null && nullToAbsent
          ? const Value.absent()
          : Value(costPerUnit),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory MeterReading.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MeterReading(
      id: serializer.fromJson<int>(json['id']),
      meterType: serializer.fromJson<String>(json['meterType']),
      reading: serializer.fromJson<double>(json['reading']),
      unit: serializer.fromJson<String>(json['unit']),
      readAt: serializer.fromJson<DateTime>(json['readAt']),
      costPerUnit: serializer.fromJson<double?>(json['costPerUnit']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'meterType': serializer.toJson<String>(meterType),
      'reading': serializer.toJson<double>(reading),
      'unit': serializer.toJson<String>(unit),
      'readAt': serializer.toJson<DateTime>(readAt),
      'costPerUnit': serializer.toJson<double?>(costPerUnit),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  MeterReading copyWith({
    int? id,
    String? meterType,
    double? reading,
    String? unit,
    DateTime? readAt,
    Value<double?> costPerUnit = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
  }) => MeterReading(
    id: id ?? this.id,
    meterType: meterType ?? this.meterType,
    reading: reading ?? this.reading,
    unit: unit ?? this.unit,
    readAt: readAt ?? this.readAt,
    costPerUnit: costPerUnit.present ? costPerUnit.value : this.costPerUnit,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
  );
  MeterReading copyWithCompanion(MeterReadingsCompanion data) {
    return MeterReading(
      id: data.id.present ? data.id.value : this.id,
      meterType: data.meterType.present ? data.meterType.value : this.meterType,
      reading: data.reading.present ? data.reading.value : this.reading,
      unit: data.unit.present ? data.unit.value : this.unit,
      readAt: data.readAt.present ? data.readAt.value : this.readAt,
      costPerUnit: data.costPerUnit.present
          ? data.costPerUnit.value
          : this.costPerUnit,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MeterReading(')
          ..write('id: $id, ')
          ..write('meterType: $meterType, ')
          ..write('reading: $reading, ')
          ..write('unit: $unit, ')
          ..write('readAt: $readAt, ')
          ..write('costPerUnit: $costPerUnit, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    meterType,
    reading,
    unit,
    readAt,
    costPerUnit,
    notes,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MeterReading &&
          other.id == this.id &&
          other.meterType == this.meterType &&
          other.reading == this.reading &&
          other.unit == this.unit &&
          other.readAt == this.readAt &&
          other.costPerUnit == this.costPerUnit &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class MeterReadingsCompanion extends UpdateCompanion<MeterReading> {
  final Value<int> id;
  final Value<String> meterType;
  final Value<double> reading;
  final Value<String> unit;
  final Value<DateTime> readAt;
  final Value<double?> costPerUnit;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  const MeterReadingsCompanion({
    this.id = const Value.absent(),
    this.meterType = const Value.absent(),
    this.reading = const Value.absent(),
    this.unit = const Value.absent(),
    this.readAt = const Value.absent(),
    this.costPerUnit = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  MeterReadingsCompanion.insert({
    this.id = const Value.absent(),
    required String meterType,
    required double reading,
    this.unit = const Value.absent(),
    required DateTime readAt,
    this.costPerUnit = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime createdAt,
  }) : meterType = Value(meterType),
       reading = Value(reading),
       readAt = Value(readAt),
       createdAt = Value(createdAt);
  static Insertable<MeterReading> custom({
    Expression<int>? id,
    Expression<String>? meterType,
    Expression<double>? reading,
    Expression<String>? unit,
    Expression<DateTime>? readAt,
    Expression<double>? costPerUnit,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (meterType != null) 'meter_type': meterType,
      if (reading != null) 'reading': reading,
      if (unit != null) 'unit': unit,
      if (readAt != null) 'read_at': readAt,
      if (costPerUnit != null) 'cost_per_unit': costPerUnit,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  MeterReadingsCompanion copyWith({
    Value<int>? id,
    Value<String>? meterType,
    Value<double>? reading,
    Value<String>? unit,
    Value<DateTime>? readAt,
    Value<double?>? costPerUnit,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
  }) {
    return MeterReadingsCompanion(
      id: id ?? this.id,
      meterType: meterType ?? this.meterType,
      reading: reading ?? this.reading,
      unit: unit ?? this.unit,
      readAt: readAt ?? this.readAt,
      costPerUnit: costPerUnit ?? this.costPerUnit,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (meterType.present) {
      map['meter_type'] = Variable<String>(meterType.value);
    }
    if (reading.present) {
      map['reading'] = Variable<double>(reading.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (readAt.present) {
      map['read_at'] = Variable<DateTime>(readAt.value);
    }
    if (costPerUnit.present) {
      map['cost_per_unit'] = Variable<double>(costPerUnit.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MeterReadingsCompanion(')
          ..write('id: $id, ')
          ..write('meterType: $meterType, ')
          ..write('reading: $reading, ')
          ..write('unit: $unit, ')
          ..write('readAt: $readAt, ')
          ..write('costPerUnit: $costPerUnit, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $ConsumablesTable extends Consumables
    with TableInfo<$ConsumablesTable, Consumable> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ConsumablesTable(this.attachedDatabase, [this._alias]);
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
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 80,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('general'),
  );
  static const VerificationMeta _roomIdMeta = const VerificationMeta('roomId');
  @override
  late final GeneratedColumn<int> roomId = GeneratedColumn<int>(
    'room_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES rooms (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<double> quantity = GeneratedColumn<double>(
    'quantity',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pcs'),
  );
  static const VerificationMeta _reorderThresholdMeta = const VerificationMeta(
    'reorderThreshold',
  );
  @override
  late final GeneratedColumn<double> reorderThreshold = GeneratedColumn<double>(
    'reorder_threshold',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _unitCostMeta = const VerificationMeta(
    'unitCost',
  );
  @override
  late final GeneratedColumn<double> unitCost = GeneratedColumn<double>(
    'unit_cost',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _expiryDateMeta = const VerificationMeta(
    'expiryDate',
  );
  @override
  late final GeneratedColumn<DateTime> expiryDate = GeneratedColumn<DateTime>(
    'expiry_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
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
    requiredDuringInsert: true,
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
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    category,
    roomId,
    quantity,
    unit,
    reorderThreshold,
    unitCost,
    expiryDate,
    notes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'consumables';
  @override
  VerificationContext validateIntegrity(
    Insertable<Consumable> instance, {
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
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    }
    if (data.containsKey('room_id')) {
      context.handle(
        _roomIdMeta,
        roomId.isAcceptableOrUnknown(data['room_id']!, _roomIdMeta),
      );
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    }
    if (data.containsKey('reorder_threshold')) {
      context.handle(
        _reorderThresholdMeta,
        reorderThreshold.isAcceptableOrUnknown(
          data['reorder_threshold']!,
          _reorderThresholdMeta,
        ),
      );
    }
    if (data.containsKey('unit_cost')) {
      context.handle(
        _unitCostMeta,
        unitCost.isAcceptableOrUnknown(data['unit_cost']!, _unitCostMeta),
      );
    }
    if (data.containsKey('expiry_date')) {
      context.handle(
        _expiryDateMeta,
        expiryDate.isAcceptableOrUnknown(data['expiry_date']!, _expiryDateMeta),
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
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Consumable map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Consumable(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      roomId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}room_id'],
      ),
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}quantity'],
      )!,
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      )!,
      reorderThreshold: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}reorder_threshold'],
      )!,
      unitCost: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}unit_cost'],
      ),
      expiryDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}expiry_date'],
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
  $ConsumablesTable createAlias(String alias) {
    return $ConsumablesTable(attachedDatabase, alias);
  }
}

class Consumable extends DataClass implements Insertable<Consumable> {
  final int id;
  final String name;
  final String category;
  final int? roomId;
  final double quantity;
  final String unit;
  final double reorderThreshold;
  final double? unitCost;
  final DateTime? expiryDate;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Consumable({
    required this.id,
    required this.name,
    required this.category,
    this.roomId,
    required this.quantity,
    required this.unit,
    required this.reorderThreshold,
    this.unitCost,
    this.expiryDate,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['category'] = Variable<String>(category);
    if (!nullToAbsent || roomId != null) {
      map['room_id'] = Variable<int>(roomId);
    }
    map['quantity'] = Variable<double>(quantity);
    map['unit'] = Variable<String>(unit);
    map['reorder_threshold'] = Variable<double>(reorderThreshold);
    if (!nullToAbsent || unitCost != null) {
      map['unit_cost'] = Variable<double>(unitCost);
    }
    if (!nullToAbsent || expiryDate != null) {
      map['expiry_date'] = Variable<DateTime>(expiryDate);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ConsumablesCompanion toCompanion(bool nullToAbsent) {
    return ConsumablesCompanion(
      id: Value(id),
      name: Value(name),
      category: Value(category),
      roomId: roomId == null && nullToAbsent
          ? const Value.absent()
          : Value(roomId),
      quantity: Value(quantity),
      unit: Value(unit),
      reorderThreshold: Value(reorderThreshold),
      unitCost: unitCost == null && nullToAbsent
          ? const Value.absent()
          : Value(unitCost),
      expiryDate: expiryDate == null && nullToAbsent
          ? const Value.absent()
          : Value(expiryDate),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Consumable.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Consumable(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      category: serializer.fromJson<String>(json['category']),
      roomId: serializer.fromJson<int?>(json['roomId']),
      quantity: serializer.fromJson<double>(json['quantity']),
      unit: serializer.fromJson<String>(json['unit']),
      reorderThreshold: serializer.fromJson<double>(json['reorderThreshold']),
      unitCost: serializer.fromJson<double?>(json['unitCost']),
      expiryDate: serializer.fromJson<DateTime?>(json['expiryDate']),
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
      'category': serializer.toJson<String>(category),
      'roomId': serializer.toJson<int?>(roomId),
      'quantity': serializer.toJson<double>(quantity),
      'unit': serializer.toJson<String>(unit),
      'reorderThreshold': serializer.toJson<double>(reorderThreshold),
      'unitCost': serializer.toJson<double?>(unitCost),
      'expiryDate': serializer.toJson<DateTime?>(expiryDate),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Consumable copyWith({
    int? id,
    String? name,
    String? category,
    Value<int?> roomId = const Value.absent(),
    double? quantity,
    String? unit,
    double? reorderThreshold,
    Value<double?> unitCost = const Value.absent(),
    Value<DateTime?> expiryDate = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Consumable(
    id: id ?? this.id,
    name: name ?? this.name,
    category: category ?? this.category,
    roomId: roomId.present ? roomId.value : this.roomId,
    quantity: quantity ?? this.quantity,
    unit: unit ?? this.unit,
    reorderThreshold: reorderThreshold ?? this.reorderThreshold,
    unitCost: unitCost.present ? unitCost.value : this.unitCost,
    expiryDate: expiryDate.present ? expiryDate.value : this.expiryDate,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Consumable copyWithCompanion(ConsumablesCompanion data) {
    return Consumable(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      category: data.category.present ? data.category.value : this.category,
      roomId: data.roomId.present ? data.roomId.value : this.roomId,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      unit: data.unit.present ? data.unit.value : this.unit,
      reorderThreshold: data.reorderThreshold.present
          ? data.reorderThreshold.value
          : this.reorderThreshold,
      unitCost: data.unitCost.present ? data.unitCost.value : this.unitCost,
      expiryDate: data.expiryDate.present
          ? data.expiryDate.value
          : this.expiryDate,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Consumable(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('roomId: $roomId, ')
          ..write('quantity: $quantity, ')
          ..write('unit: $unit, ')
          ..write('reorderThreshold: $reorderThreshold, ')
          ..write('unitCost: $unitCost, ')
          ..write('expiryDate: $expiryDate, ')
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
    category,
    roomId,
    quantity,
    unit,
    reorderThreshold,
    unitCost,
    expiryDate,
    notes,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Consumable &&
          other.id == this.id &&
          other.name == this.name &&
          other.category == this.category &&
          other.roomId == this.roomId &&
          other.quantity == this.quantity &&
          other.unit == this.unit &&
          other.reorderThreshold == this.reorderThreshold &&
          other.unitCost == this.unitCost &&
          other.expiryDate == this.expiryDate &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ConsumablesCompanion extends UpdateCompanion<Consumable> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> category;
  final Value<int?> roomId;
  final Value<double> quantity;
  final Value<String> unit;
  final Value<double> reorderThreshold;
  final Value<double?> unitCost;
  final Value<DateTime?> expiryDate;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const ConsumablesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.category = const Value.absent(),
    this.roomId = const Value.absent(),
    this.quantity = const Value.absent(),
    this.unit = const Value.absent(),
    this.reorderThreshold = const Value.absent(),
    this.unitCost = const Value.absent(),
    this.expiryDate = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ConsumablesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.category = const Value.absent(),
    this.roomId = const Value.absent(),
    this.quantity = const Value.absent(),
    this.unit = const Value.absent(),
    this.reorderThreshold = const Value.absent(),
    this.unitCost = const Value.absent(),
    this.expiryDate = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Consumable> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? category,
    Expression<int>? roomId,
    Expression<double>? quantity,
    Expression<String>? unit,
    Expression<double>? reorderThreshold,
    Expression<double>? unitCost,
    Expression<DateTime>? expiryDate,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (category != null) 'category': category,
      if (roomId != null) 'room_id': roomId,
      if (quantity != null) 'quantity': quantity,
      if (unit != null) 'unit': unit,
      if (reorderThreshold != null) 'reorder_threshold': reorderThreshold,
      if (unitCost != null) 'unit_cost': unitCost,
      if (expiryDate != null) 'expiry_date': expiryDate,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ConsumablesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? category,
    Value<int?>? roomId,
    Value<double>? quantity,
    Value<String>? unit,
    Value<double>? reorderThreshold,
    Value<double?>? unitCost,
    Value<DateTime?>? expiryDate,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return ConsumablesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      roomId: roomId ?? this.roomId,
      quantity: quantity ?? this.quantity,
      unit: unit ?? this.unit,
      reorderThreshold: reorderThreshold ?? this.reorderThreshold,
      unitCost: unitCost ?? this.unitCost,
      expiryDate: expiryDate ?? this.expiryDate,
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
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (roomId.present) {
      map['room_id'] = Variable<int>(roomId.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<double>(quantity.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (reorderThreshold.present) {
      map['reorder_threshold'] = Variable<double>(reorderThreshold.value);
    }
    if (unitCost.present) {
      map['unit_cost'] = Variable<double>(unitCost.value);
    }
    if (expiryDate.present) {
      map['expiry_date'] = Variable<DateTime>(expiryDate.value);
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
    return (StringBuffer('ConsumablesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('roomId: $roomId, ')
          ..write('quantity: $quantity, ')
          ..write('unit: $unit, ')
          ..write('reorderThreshold: $reorderThreshold, ')
          ..write('unitCost: $unitCost, ')
          ..write('expiryDate: $expiryDate, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $ContractorsTable extends Contractors
    with TableInfo<$ContractorsTable, Contractor> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ContractorsTable(this.attachedDatabase, [this._alias]);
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
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 80,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tradeMeta = const VerificationMeta('trade');
  @override
  late final GeneratedColumn<String> trade = GeneratedColumn<String>(
    'trade',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('general'),
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ratingMeta = const VerificationMeta('rating');
  @override
  late final GeneratedColumn<int> rating = GeneratedColumn<int>(
    'rating',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _isFavoriteMeta = const VerificationMeta(
    'isFavorite',
  );
  @override
  late final GeneratedColumn<bool> isFavorite = GeneratedColumn<bool>(
    'is_favorite',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_favorite" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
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
    requiredDuringInsert: true,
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
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    trade,
    phone,
    email,
    rating,
    isFavorite,
    notes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'contractors';
  @override
  VerificationContext validateIntegrity(
    Insertable<Contractor> instance, {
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
    if (data.containsKey('trade')) {
      context.handle(
        _tradeMeta,
        trade.isAcceptableOrUnknown(data['trade']!, _tradeMeta),
      );
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    }
    if (data.containsKey('rating')) {
      context.handle(
        _ratingMeta,
        rating.isAcceptableOrUnknown(data['rating']!, _ratingMeta),
      );
    }
    if (data.containsKey('is_favorite')) {
      context.handle(
        _isFavoriteMeta,
        isFavorite.isAcceptableOrUnknown(data['is_favorite']!, _isFavoriteMeta),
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
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Contractor map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Contractor(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      trade: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trade'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      ),
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      ),
      rating: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rating'],
      )!,
      isFavorite: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_favorite'],
      )!,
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
  $ContractorsTable createAlias(String alias) {
    return $ContractorsTable(attachedDatabase, alias);
  }
}

class Contractor extends DataClass implements Insertable<Contractor> {
  final int id;
  final String name;
  final String trade;
  final String? phone;
  final String? email;
  final int rating;
  final bool isFavorite;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Contractor({
    required this.id,
    required this.name,
    required this.trade,
    this.phone,
    this.email,
    required this.rating,
    required this.isFavorite,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['trade'] = Variable<String>(trade);
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    map['rating'] = Variable<int>(rating);
    map['is_favorite'] = Variable<bool>(isFavorite);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ContractorsCompanion toCompanion(bool nullToAbsent) {
    return ContractorsCompanion(
      id: Value(id),
      name: Value(name),
      trade: Value(trade),
      phone: phone == null && nullToAbsent
          ? const Value.absent()
          : Value(phone),
      email: email == null && nullToAbsent
          ? const Value.absent()
          : Value(email),
      rating: Value(rating),
      isFavorite: Value(isFavorite),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Contractor.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Contractor(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      trade: serializer.fromJson<String>(json['trade']),
      phone: serializer.fromJson<String?>(json['phone']),
      email: serializer.fromJson<String?>(json['email']),
      rating: serializer.fromJson<int>(json['rating']),
      isFavorite: serializer.fromJson<bool>(json['isFavorite']),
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
      'trade': serializer.toJson<String>(trade),
      'phone': serializer.toJson<String?>(phone),
      'email': serializer.toJson<String?>(email),
      'rating': serializer.toJson<int>(rating),
      'isFavorite': serializer.toJson<bool>(isFavorite),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Contractor copyWith({
    int? id,
    String? name,
    String? trade,
    Value<String?> phone = const Value.absent(),
    Value<String?> email = const Value.absent(),
    int? rating,
    bool? isFavorite,
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Contractor(
    id: id ?? this.id,
    name: name ?? this.name,
    trade: trade ?? this.trade,
    phone: phone.present ? phone.value : this.phone,
    email: email.present ? email.value : this.email,
    rating: rating ?? this.rating,
    isFavorite: isFavorite ?? this.isFavorite,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Contractor copyWithCompanion(ContractorsCompanion data) {
    return Contractor(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      trade: data.trade.present ? data.trade.value : this.trade,
      phone: data.phone.present ? data.phone.value : this.phone,
      email: data.email.present ? data.email.value : this.email,
      rating: data.rating.present ? data.rating.value : this.rating,
      isFavorite: data.isFavorite.present
          ? data.isFavorite.value
          : this.isFavorite,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Contractor(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('trade: $trade, ')
          ..write('phone: $phone, ')
          ..write('email: $email, ')
          ..write('rating: $rating, ')
          ..write('isFavorite: $isFavorite, ')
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
    trade,
    phone,
    email,
    rating,
    isFavorite,
    notes,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Contractor &&
          other.id == this.id &&
          other.name == this.name &&
          other.trade == this.trade &&
          other.phone == this.phone &&
          other.email == this.email &&
          other.rating == this.rating &&
          other.isFavorite == this.isFavorite &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ContractorsCompanion extends UpdateCompanion<Contractor> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> trade;
  final Value<String?> phone;
  final Value<String?> email;
  final Value<int> rating;
  final Value<bool> isFavorite;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const ContractorsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.trade = const Value.absent(),
    this.phone = const Value.absent(),
    this.email = const Value.absent(),
    this.rating = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ContractorsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.trade = const Value.absent(),
    this.phone = const Value.absent(),
    this.email = const Value.absent(),
    this.rating = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Contractor> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? trade,
    Expression<String>? phone,
    Expression<String>? email,
    Expression<int>? rating,
    Expression<bool>? isFavorite,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (trade != null) 'trade': trade,
      if (phone != null) 'phone': phone,
      if (email != null) 'email': email,
      if (rating != null) 'rating': rating,
      if (isFavorite != null) 'is_favorite': isFavorite,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ContractorsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? trade,
    Value<String?>? phone,
    Value<String?>? email,
    Value<int>? rating,
    Value<bool>? isFavorite,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return ContractorsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      trade: trade ?? this.trade,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      rating: rating ?? this.rating,
      isFavorite: isFavorite ?? this.isFavorite,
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
    if (trade.present) {
      map['trade'] = Variable<String>(trade.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (rating.present) {
      map['rating'] = Variable<int>(rating.value);
    }
    if (isFavorite.present) {
      map['is_favorite'] = Variable<bool>(isFavorite.value);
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
    return (StringBuffer('ContractorsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('trade: $trade, ')
          ..write('phone: $phone, ')
          ..write('email: $email, ')
          ..write('rating: $rating, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $ContractorVisitsTable extends ContractorVisits
    with TableInfo<$ContractorVisitsTable, ContractorVisit> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ContractorVisitsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _contractorIdMeta = const VerificationMeta(
    'contractorId',
  );
  @override
  late final GeneratedColumn<int> contractorId = GeneratedColumn<int>(
    'contractor_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES contractors (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<int> itemId = GeneratedColumn<int>(
    'item_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES home_items (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _roomIdMeta = const VerificationMeta('roomId');
  @override
  late final GeneratedColumn<int> roomId = GeneratedColumn<int>(
    'room_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES rooms (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _visitedAtMeta = const VerificationMeta(
    'visitedAt',
  );
  @override
  late final GeneratedColumn<DateTime> visitedAt = GeneratedColumn<DateTime>(
    'visited_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _costMeta = const VerificationMeta('cost');
  @override
  late final GeneratedColumn<double> cost = GeneratedColumn<double>(
    'cost',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ratingMeta = const VerificationMeta('rating');
  @override
  late final GeneratedColumn<int> rating = GeneratedColumn<int>(
    'rating',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    contractorId,
    itemId,
    roomId,
    title,
    visitedAt,
    cost,
    rating,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'contractor_visits';
  @override
  VerificationContext validateIntegrity(
    Insertable<ContractorVisit> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('contractor_id')) {
      context.handle(
        _contractorIdMeta,
        contractorId.isAcceptableOrUnknown(
          data['contractor_id']!,
          _contractorIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contractorIdMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    }
    if (data.containsKey('room_id')) {
      context.handle(
        _roomIdMeta,
        roomId.isAcceptableOrUnknown(data['room_id']!, _roomIdMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('visited_at')) {
      context.handle(
        _visitedAtMeta,
        visitedAt.isAcceptableOrUnknown(data['visited_at']!, _visitedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_visitedAtMeta);
    }
    if (data.containsKey('cost')) {
      context.handle(
        _costMeta,
        cost.isAcceptableOrUnknown(data['cost']!, _costMeta),
      );
    }
    if (data.containsKey('rating')) {
      context.handle(
        _ratingMeta,
        rating.isAcceptableOrUnknown(data['rating']!, _ratingMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ContractorVisit map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ContractorVisit(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      contractorId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}contractor_id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}item_id'],
      ),
      roomId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}room_id'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      visitedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}visited_at'],
      )!,
      cost: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}cost'],
      ),
      rating: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rating'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $ContractorVisitsTable createAlias(String alias) {
    return $ContractorVisitsTable(attachedDatabase, alias);
  }
}

class ContractorVisit extends DataClass implements Insertable<ContractorVisit> {
  final int id;
  final int contractorId;
  final int? itemId;
  final int? roomId;
  final String title;
  final DateTime visitedAt;
  final double? cost;
  final int? rating;
  final String? notes;
  const ContractorVisit({
    required this.id,
    required this.contractorId,
    this.itemId,
    this.roomId,
    required this.title,
    required this.visitedAt,
    this.cost,
    this.rating,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['contractor_id'] = Variable<int>(contractorId);
    if (!nullToAbsent || itemId != null) {
      map['item_id'] = Variable<int>(itemId);
    }
    if (!nullToAbsent || roomId != null) {
      map['room_id'] = Variable<int>(roomId);
    }
    map['title'] = Variable<String>(title);
    map['visited_at'] = Variable<DateTime>(visitedAt);
    if (!nullToAbsent || cost != null) {
      map['cost'] = Variable<double>(cost);
    }
    if (!nullToAbsent || rating != null) {
      map['rating'] = Variable<int>(rating);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  ContractorVisitsCompanion toCompanion(bool nullToAbsent) {
    return ContractorVisitsCompanion(
      id: Value(id),
      contractorId: Value(contractorId),
      itemId: itemId == null && nullToAbsent
          ? const Value.absent()
          : Value(itemId),
      roomId: roomId == null && nullToAbsent
          ? const Value.absent()
          : Value(roomId),
      title: Value(title),
      visitedAt: Value(visitedAt),
      cost: cost == null && nullToAbsent ? const Value.absent() : Value(cost),
      rating: rating == null && nullToAbsent
          ? const Value.absent()
          : Value(rating),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory ContractorVisit.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ContractorVisit(
      id: serializer.fromJson<int>(json['id']),
      contractorId: serializer.fromJson<int>(json['contractorId']),
      itemId: serializer.fromJson<int?>(json['itemId']),
      roomId: serializer.fromJson<int?>(json['roomId']),
      title: serializer.fromJson<String>(json['title']),
      visitedAt: serializer.fromJson<DateTime>(json['visitedAt']),
      cost: serializer.fromJson<double?>(json['cost']),
      rating: serializer.fromJson<int?>(json['rating']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'contractorId': serializer.toJson<int>(contractorId),
      'itemId': serializer.toJson<int?>(itemId),
      'roomId': serializer.toJson<int?>(roomId),
      'title': serializer.toJson<String>(title),
      'visitedAt': serializer.toJson<DateTime>(visitedAt),
      'cost': serializer.toJson<double?>(cost),
      'rating': serializer.toJson<int?>(rating),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  ContractorVisit copyWith({
    int? id,
    int? contractorId,
    Value<int?> itemId = const Value.absent(),
    Value<int?> roomId = const Value.absent(),
    String? title,
    DateTime? visitedAt,
    Value<double?> cost = const Value.absent(),
    Value<int?> rating = const Value.absent(),
    Value<String?> notes = const Value.absent(),
  }) => ContractorVisit(
    id: id ?? this.id,
    contractorId: contractorId ?? this.contractorId,
    itemId: itemId.present ? itemId.value : this.itemId,
    roomId: roomId.present ? roomId.value : this.roomId,
    title: title ?? this.title,
    visitedAt: visitedAt ?? this.visitedAt,
    cost: cost.present ? cost.value : this.cost,
    rating: rating.present ? rating.value : this.rating,
    notes: notes.present ? notes.value : this.notes,
  );
  ContractorVisit copyWithCompanion(ContractorVisitsCompanion data) {
    return ContractorVisit(
      id: data.id.present ? data.id.value : this.id,
      contractorId: data.contractorId.present
          ? data.contractorId.value
          : this.contractorId,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      roomId: data.roomId.present ? data.roomId.value : this.roomId,
      title: data.title.present ? data.title.value : this.title,
      visitedAt: data.visitedAt.present ? data.visitedAt.value : this.visitedAt,
      cost: data.cost.present ? data.cost.value : this.cost,
      rating: data.rating.present ? data.rating.value : this.rating,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ContractorVisit(')
          ..write('id: $id, ')
          ..write('contractorId: $contractorId, ')
          ..write('itemId: $itemId, ')
          ..write('roomId: $roomId, ')
          ..write('title: $title, ')
          ..write('visitedAt: $visitedAt, ')
          ..write('cost: $cost, ')
          ..write('rating: $rating, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    contractorId,
    itemId,
    roomId,
    title,
    visitedAt,
    cost,
    rating,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ContractorVisit &&
          other.id == this.id &&
          other.contractorId == this.contractorId &&
          other.itemId == this.itemId &&
          other.roomId == this.roomId &&
          other.title == this.title &&
          other.visitedAt == this.visitedAt &&
          other.cost == this.cost &&
          other.rating == this.rating &&
          other.notes == this.notes);
}

class ContractorVisitsCompanion extends UpdateCompanion<ContractorVisit> {
  final Value<int> id;
  final Value<int> contractorId;
  final Value<int?> itemId;
  final Value<int?> roomId;
  final Value<String> title;
  final Value<DateTime> visitedAt;
  final Value<double?> cost;
  final Value<int?> rating;
  final Value<String?> notes;
  const ContractorVisitsCompanion({
    this.id = const Value.absent(),
    this.contractorId = const Value.absent(),
    this.itemId = const Value.absent(),
    this.roomId = const Value.absent(),
    this.title = const Value.absent(),
    this.visitedAt = const Value.absent(),
    this.cost = const Value.absent(),
    this.rating = const Value.absent(),
    this.notes = const Value.absent(),
  });
  ContractorVisitsCompanion.insert({
    this.id = const Value.absent(),
    required int contractorId,
    this.itemId = const Value.absent(),
    this.roomId = const Value.absent(),
    required String title,
    required DateTime visitedAt,
    this.cost = const Value.absent(),
    this.rating = const Value.absent(),
    this.notes = const Value.absent(),
  }) : contractorId = Value(contractorId),
       title = Value(title),
       visitedAt = Value(visitedAt);
  static Insertable<ContractorVisit> custom({
    Expression<int>? id,
    Expression<int>? contractorId,
    Expression<int>? itemId,
    Expression<int>? roomId,
    Expression<String>? title,
    Expression<DateTime>? visitedAt,
    Expression<double>? cost,
    Expression<int>? rating,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (contractorId != null) 'contractor_id': contractorId,
      if (itemId != null) 'item_id': itemId,
      if (roomId != null) 'room_id': roomId,
      if (title != null) 'title': title,
      if (visitedAt != null) 'visited_at': visitedAt,
      if (cost != null) 'cost': cost,
      if (rating != null) 'rating': rating,
      if (notes != null) 'notes': notes,
    });
  }

  ContractorVisitsCompanion copyWith({
    Value<int>? id,
    Value<int>? contractorId,
    Value<int?>? itemId,
    Value<int?>? roomId,
    Value<String>? title,
    Value<DateTime>? visitedAt,
    Value<double?>? cost,
    Value<int?>? rating,
    Value<String?>? notes,
  }) {
    return ContractorVisitsCompanion(
      id: id ?? this.id,
      contractorId: contractorId ?? this.contractorId,
      itemId: itemId ?? this.itemId,
      roomId: roomId ?? this.roomId,
      title: title ?? this.title,
      visitedAt: visitedAt ?? this.visitedAt,
      cost: cost ?? this.cost,
      rating: rating ?? this.rating,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (contractorId.present) {
      map['contractor_id'] = Variable<int>(contractorId.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<int>(itemId.value);
    }
    if (roomId.present) {
      map['room_id'] = Variable<int>(roomId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (visitedAt.present) {
      map['visited_at'] = Variable<DateTime>(visitedAt.value);
    }
    if (cost.present) {
      map['cost'] = Variable<double>(cost.value);
    }
    if (rating.present) {
      map['rating'] = Variable<int>(rating.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ContractorVisitsCompanion(')
          ..write('id: $id, ')
          ..write('contractorId: $contractorId, ')
          ..write('itemId: $itemId, ')
          ..write('roomId: $roomId, ')
          ..write('title: $title, ')
          ..write('visitedAt: $visitedAt, ')
          ..write('cost: $cost, ')
          ..write('rating: $rating, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $WarrantyClaimsTable extends WarrantyClaims
    with TableInfo<$WarrantyClaimsTable, WarrantyClaim> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WarrantyClaimsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<int> itemId = GeneratedColumn<int>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES home_items (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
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
    defaultValue: const Constant('draft'),
  );
  static const VerificationMeta _claimNumberMeta = const VerificationMeta(
    'claimNumber',
  );
  @override
  late final GeneratedColumn<String> claimNumber = GeneratedColumn<String>(
    'claim_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _filedAtMeta = const VerificationMeta(
    'filedAt',
  );
  @override
  late final GeneratedColumn<DateTime> filedAt = GeneratedColumn<DateTime>(
    'filed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _resolvedAtMeta = const VerificationMeta(
    'resolvedAt',
  );
  @override
  late final GeneratedColumn<DateTime> resolvedAt = GeneratedColumn<DateTime>(
    'resolved_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _amountClaimedMeta = const VerificationMeta(
    'amountClaimed',
  );
  @override
  late final GeneratedColumn<double> amountClaimed = GeneratedColumn<double>(
    'amount_claimed',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _amountApprovedMeta = const VerificationMeta(
    'amountApproved',
  );
  @override
  late final GeneratedColumn<double> amountApproved = GeneratedColumn<double>(
    'amount_approved',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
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
    requiredDuringInsert: true,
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
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    itemId,
    title,
    status,
    claimNumber,
    filedAt,
    resolvedAt,
    amountClaimed,
    amountApproved,
    notes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'warranty_claims';
  @override
  VerificationContext validateIntegrity(
    Insertable<WarrantyClaim> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('claim_number')) {
      context.handle(
        _claimNumberMeta,
        claimNumber.isAcceptableOrUnknown(
          data['claim_number']!,
          _claimNumberMeta,
        ),
      );
    }
    if (data.containsKey('filed_at')) {
      context.handle(
        _filedAtMeta,
        filedAt.isAcceptableOrUnknown(data['filed_at']!, _filedAtMeta),
      );
    }
    if (data.containsKey('resolved_at')) {
      context.handle(
        _resolvedAtMeta,
        resolvedAt.isAcceptableOrUnknown(data['resolved_at']!, _resolvedAtMeta),
      );
    }
    if (data.containsKey('amount_claimed')) {
      context.handle(
        _amountClaimedMeta,
        amountClaimed.isAcceptableOrUnknown(
          data['amount_claimed']!,
          _amountClaimedMeta,
        ),
      );
    }
    if (data.containsKey('amount_approved')) {
      context.handle(
        _amountApprovedMeta,
        amountApproved.isAcceptableOrUnknown(
          data['amount_approved']!,
          _amountApprovedMeta,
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
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WarrantyClaim map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WarrantyClaim(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}item_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      claimNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}claim_number'],
      ),
      filedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}filed_at'],
      ),
      resolvedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}resolved_at'],
      ),
      amountClaimed: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount_claimed'],
      ),
      amountApproved: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount_approved'],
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
  $WarrantyClaimsTable createAlias(String alias) {
    return $WarrantyClaimsTable(attachedDatabase, alias);
  }
}

class WarrantyClaim extends DataClass implements Insertable<WarrantyClaim> {
  final int id;
  final int itemId;
  final String title;
  final String status;
  final String? claimNumber;
  final DateTime? filedAt;
  final DateTime? resolvedAt;
  final double? amountClaimed;
  final double? amountApproved;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  const WarrantyClaim({
    required this.id,
    required this.itemId,
    required this.title,
    required this.status,
    this.claimNumber,
    this.filedAt,
    this.resolvedAt,
    this.amountClaimed,
    this.amountApproved,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['item_id'] = Variable<int>(itemId);
    map['title'] = Variable<String>(title);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || claimNumber != null) {
      map['claim_number'] = Variable<String>(claimNumber);
    }
    if (!nullToAbsent || filedAt != null) {
      map['filed_at'] = Variable<DateTime>(filedAt);
    }
    if (!nullToAbsent || resolvedAt != null) {
      map['resolved_at'] = Variable<DateTime>(resolvedAt);
    }
    if (!nullToAbsent || amountClaimed != null) {
      map['amount_claimed'] = Variable<double>(amountClaimed);
    }
    if (!nullToAbsent || amountApproved != null) {
      map['amount_approved'] = Variable<double>(amountApproved);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  WarrantyClaimsCompanion toCompanion(bool nullToAbsent) {
    return WarrantyClaimsCompanion(
      id: Value(id),
      itemId: Value(itemId),
      title: Value(title),
      status: Value(status),
      claimNumber: claimNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(claimNumber),
      filedAt: filedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(filedAt),
      resolvedAt: resolvedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(resolvedAt),
      amountClaimed: amountClaimed == null && nullToAbsent
          ? const Value.absent()
          : Value(amountClaimed),
      amountApproved: amountApproved == null && nullToAbsent
          ? const Value.absent()
          : Value(amountApproved),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory WarrantyClaim.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WarrantyClaim(
      id: serializer.fromJson<int>(json['id']),
      itemId: serializer.fromJson<int>(json['itemId']),
      title: serializer.fromJson<String>(json['title']),
      status: serializer.fromJson<String>(json['status']),
      claimNumber: serializer.fromJson<String?>(json['claimNumber']),
      filedAt: serializer.fromJson<DateTime?>(json['filedAt']),
      resolvedAt: serializer.fromJson<DateTime?>(json['resolvedAt']),
      amountClaimed: serializer.fromJson<double?>(json['amountClaimed']),
      amountApproved: serializer.fromJson<double?>(json['amountApproved']),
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
      'itemId': serializer.toJson<int>(itemId),
      'title': serializer.toJson<String>(title),
      'status': serializer.toJson<String>(status),
      'claimNumber': serializer.toJson<String?>(claimNumber),
      'filedAt': serializer.toJson<DateTime?>(filedAt),
      'resolvedAt': serializer.toJson<DateTime?>(resolvedAt),
      'amountClaimed': serializer.toJson<double?>(amountClaimed),
      'amountApproved': serializer.toJson<double?>(amountApproved),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  WarrantyClaim copyWith({
    int? id,
    int? itemId,
    String? title,
    String? status,
    Value<String?> claimNumber = const Value.absent(),
    Value<DateTime?> filedAt = const Value.absent(),
    Value<DateTime?> resolvedAt = const Value.absent(),
    Value<double?> amountClaimed = const Value.absent(),
    Value<double?> amountApproved = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => WarrantyClaim(
    id: id ?? this.id,
    itemId: itemId ?? this.itemId,
    title: title ?? this.title,
    status: status ?? this.status,
    claimNumber: claimNumber.present ? claimNumber.value : this.claimNumber,
    filedAt: filedAt.present ? filedAt.value : this.filedAt,
    resolvedAt: resolvedAt.present ? resolvedAt.value : this.resolvedAt,
    amountClaimed: amountClaimed.present
        ? amountClaimed.value
        : this.amountClaimed,
    amountApproved: amountApproved.present
        ? amountApproved.value
        : this.amountApproved,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  WarrantyClaim copyWithCompanion(WarrantyClaimsCompanion data) {
    return WarrantyClaim(
      id: data.id.present ? data.id.value : this.id,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      title: data.title.present ? data.title.value : this.title,
      status: data.status.present ? data.status.value : this.status,
      claimNumber: data.claimNumber.present
          ? data.claimNumber.value
          : this.claimNumber,
      filedAt: data.filedAt.present ? data.filedAt.value : this.filedAt,
      resolvedAt: data.resolvedAt.present
          ? data.resolvedAt.value
          : this.resolvedAt,
      amountClaimed: data.amountClaimed.present
          ? data.amountClaimed.value
          : this.amountClaimed,
      amountApproved: data.amountApproved.present
          ? data.amountApproved.value
          : this.amountApproved,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WarrantyClaim(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('title: $title, ')
          ..write('status: $status, ')
          ..write('claimNumber: $claimNumber, ')
          ..write('filedAt: $filedAt, ')
          ..write('resolvedAt: $resolvedAt, ')
          ..write('amountClaimed: $amountClaimed, ')
          ..write('amountApproved: $amountApproved, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    itemId,
    title,
    status,
    claimNumber,
    filedAt,
    resolvedAt,
    amountClaimed,
    amountApproved,
    notes,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WarrantyClaim &&
          other.id == this.id &&
          other.itemId == this.itemId &&
          other.title == this.title &&
          other.status == this.status &&
          other.claimNumber == this.claimNumber &&
          other.filedAt == this.filedAt &&
          other.resolvedAt == this.resolvedAt &&
          other.amountClaimed == this.amountClaimed &&
          other.amountApproved == this.amountApproved &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class WarrantyClaimsCompanion extends UpdateCompanion<WarrantyClaim> {
  final Value<int> id;
  final Value<int> itemId;
  final Value<String> title;
  final Value<String> status;
  final Value<String?> claimNumber;
  final Value<DateTime?> filedAt;
  final Value<DateTime?> resolvedAt;
  final Value<double?> amountClaimed;
  final Value<double?> amountApproved;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const WarrantyClaimsCompanion({
    this.id = const Value.absent(),
    this.itemId = const Value.absent(),
    this.title = const Value.absent(),
    this.status = const Value.absent(),
    this.claimNumber = const Value.absent(),
    this.filedAt = const Value.absent(),
    this.resolvedAt = const Value.absent(),
    this.amountClaimed = const Value.absent(),
    this.amountApproved = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  WarrantyClaimsCompanion.insert({
    this.id = const Value.absent(),
    required int itemId,
    required String title,
    this.status = const Value.absent(),
    this.claimNumber = const Value.absent(),
    this.filedAt = const Value.absent(),
    this.resolvedAt = const Value.absent(),
    this.amountClaimed = const Value.absent(),
    this.amountApproved = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : itemId = Value(itemId),
       title = Value(title),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<WarrantyClaim> custom({
    Expression<int>? id,
    Expression<int>? itemId,
    Expression<String>? title,
    Expression<String>? status,
    Expression<String>? claimNumber,
    Expression<DateTime>? filedAt,
    Expression<DateTime>? resolvedAt,
    Expression<double>? amountClaimed,
    Expression<double>? amountApproved,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (itemId != null) 'item_id': itemId,
      if (title != null) 'title': title,
      if (status != null) 'status': status,
      if (claimNumber != null) 'claim_number': claimNumber,
      if (filedAt != null) 'filed_at': filedAt,
      if (resolvedAt != null) 'resolved_at': resolvedAt,
      if (amountClaimed != null) 'amount_claimed': amountClaimed,
      if (amountApproved != null) 'amount_approved': amountApproved,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  WarrantyClaimsCompanion copyWith({
    Value<int>? id,
    Value<int>? itemId,
    Value<String>? title,
    Value<String>? status,
    Value<String?>? claimNumber,
    Value<DateTime?>? filedAt,
    Value<DateTime?>? resolvedAt,
    Value<double?>? amountClaimed,
    Value<double?>? amountApproved,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return WarrantyClaimsCompanion(
      id: id ?? this.id,
      itemId: itemId ?? this.itemId,
      title: title ?? this.title,
      status: status ?? this.status,
      claimNumber: claimNumber ?? this.claimNumber,
      filedAt: filedAt ?? this.filedAt,
      resolvedAt: resolvedAt ?? this.resolvedAt,
      amountClaimed: amountClaimed ?? this.amountClaimed,
      amountApproved: amountApproved ?? this.amountApproved,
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
    if (itemId.present) {
      map['item_id'] = Variable<int>(itemId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (claimNumber.present) {
      map['claim_number'] = Variable<String>(claimNumber.value);
    }
    if (filedAt.present) {
      map['filed_at'] = Variable<DateTime>(filedAt.value);
    }
    if (resolvedAt.present) {
      map['resolved_at'] = Variable<DateTime>(resolvedAt.value);
    }
    if (amountClaimed.present) {
      map['amount_claimed'] = Variable<double>(amountClaimed.value);
    }
    if (amountApproved.present) {
      map['amount_approved'] = Variable<double>(amountApproved.value);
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
    return (StringBuffer('WarrantyClaimsCompanion(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('title: $title, ')
          ..write('status: $status, ')
          ..write('claimNumber: $claimNumber, ')
          ..write('filedAt: $filedAt, ')
          ..write('resolvedAt: $resolvedAt, ')
          ..write('amountClaimed: $amountClaimed, ')
          ..write('amountApproved: $amountApproved, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $SafetyChecksTable extends SafetyChecks
    with TableInfo<$SafetyChecksTable, SafetyCheck> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SafetyChecksTable(this.attachedDatabase, [this._alias]);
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
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 80,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _safetyTypeMeta = const VerificationMeta(
    'safetyType',
  );
  @override
  late final GeneratedColumn<String> safetyType = GeneratedColumn<String>(
    'safety_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('smoke'),
  );
  static const VerificationMeta _roomIdMeta = const VerificationMeta('roomId');
  @override
  late final GeneratedColumn<int> roomId = GeneratedColumn<int>(
    'room_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES rooms (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<int> itemId = GeneratedColumn<int>(
    'item_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES home_items (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _installedAtMeta = const VerificationMeta(
    'installedAt',
  );
  @override
  late final GeneratedColumn<DateTime> installedAt = GeneratedColumn<DateTime>(
    'installed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _expiresAtMeta = const VerificationMeta(
    'expiresAt',
  );
  @override
  late final GeneratedColumn<DateTime> expiresAt = GeneratedColumn<DateTime>(
    'expires_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastCheckedAtMeta = const VerificationMeta(
    'lastCheckedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastCheckedAt =
      GeneratedColumn<DateTime>(
        'last_checked_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _intervalDaysMeta = const VerificationMeta(
    'intervalDays',
  );
  @override
  late final GeneratedColumn<int> intervalDays = GeneratedColumn<int>(
    'interval_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(30),
  );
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
    requiredDuringInsert: true,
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
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    safetyType,
    roomId,
    itemId,
    installedAt,
    expiresAt,
    lastCheckedAt,
    intervalDays,
    notes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'safety_checks';
  @override
  VerificationContext validateIntegrity(
    Insertable<SafetyCheck> instance, {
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
    if (data.containsKey('safety_type')) {
      context.handle(
        _safetyTypeMeta,
        safetyType.isAcceptableOrUnknown(data['safety_type']!, _safetyTypeMeta),
      );
    }
    if (data.containsKey('room_id')) {
      context.handle(
        _roomIdMeta,
        roomId.isAcceptableOrUnknown(data['room_id']!, _roomIdMeta),
      );
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    }
    if (data.containsKey('installed_at')) {
      context.handle(
        _installedAtMeta,
        installedAt.isAcceptableOrUnknown(
          data['installed_at']!,
          _installedAtMeta,
        ),
      );
    }
    if (data.containsKey('expires_at')) {
      context.handle(
        _expiresAtMeta,
        expiresAt.isAcceptableOrUnknown(data['expires_at']!, _expiresAtMeta),
      );
    }
    if (data.containsKey('last_checked_at')) {
      context.handle(
        _lastCheckedAtMeta,
        lastCheckedAt.isAcceptableOrUnknown(
          data['last_checked_at']!,
          _lastCheckedAtMeta,
        ),
      );
    }
    if (data.containsKey('interval_days')) {
      context.handle(
        _intervalDaysMeta,
        intervalDays.isAcceptableOrUnknown(
          data['interval_days']!,
          _intervalDaysMeta,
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
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SafetyCheck map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SafetyCheck(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      safetyType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}safety_type'],
      )!,
      roomId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}room_id'],
      ),
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}item_id'],
      ),
      installedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}installed_at'],
      ),
      expiresAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}expires_at'],
      ),
      lastCheckedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_checked_at'],
      ),
      intervalDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}interval_days'],
      )!,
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
  $SafetyChecksTable createAlias(String alias) {
    return $SafetyChecksTable(attachedDatabase, alias);
  }
}

class SafetyCheck extends DataClass implements Insertable<SafetyCheck> {
  final int id;
  final String name;
  final String safetyType;
  final int? roomId;
  final int? itemId;
  final DateTime? installedAt;
  final DateTime? expiresAt;
  final DateTime? lastCheckedAt;
  final int intervalDays;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  const SafetyCheck({
    required this.id,
    required this.name,
    required this.safetyType,
    this.roomId,
    this.itemId,
    this.installedAt,
    this.expiresAt,
    this.lastCheckedAt,
    required this.intervalDays,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['safety_type'] = Variable<String>(safetyType);
    if (!nullToAbsent || roomId != null) {
      map['room_id'] = Variable<int>(roomId);
    }
    if (!nullToAbsent || itemId != null) {
      map['item_id'] = Variable<int>(itemId);
    }
    if (!nullToAbsent || installedAt != null) {
      map['installed_at'] = Variable<DateTime>(installedAt);
    }
    if (!nullToAbsent || expiresAt != null) {
      map['expires_at'] = Variable<DateTime>(expiresAt);
    }
    if (!nullToAbsent || lastCheckedAt != null) {
      map['last_checked_at'] = Variable<DateTime>(lastCheckedAt);
    }
    map['interval_days'] = Variable<int>(intervalDays);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  SafetyChecksCompanion toCompanion(bool nullToAbsent) {
    return SafetyChecksCompanion(
      id: Value(id),
      name: Value(name),
      safetyType: Value(safetyType),
      roomId: roomId == null && nullToAbsent
          ? const Value.absent()
          : Value(roomId),
      itemId: itemId == null && nullToAbsent
          ? const Value.absent()
          : Value(itemId),
      installedAt: installedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(installedAt),
      expiresAt: expiresAt == null && nullToAbsent
          ? const Value.absent()
          : Value(expiresAt),
      lastCheckedAt: lastCheckedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastCheckedAt),
      intervalDays: Value(intervalDays),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory SafetyCheck.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SafetyCheck(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      safetyType: serializer.fromJson<String>(json['safetyType']),
      roomId: serializer.fromJson<int?>(json['roomId']),
      itemId: serializer.fromJson<int?>(json['itemId']),
      installedAt: serializer.fromJson<DateTime?>(json['installedAt']),
      expiresAt: serializer.fromJson<DateTime?>(json['expiresAt']),
      lastCheckedAt: serializer.fromJson<DateTime?>(json['lastCheckedAt']),
      intervalDays: serializer.fromJson<int>(json['intervalDays']),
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
      'safetyType': serializer.toJson<String>(safetyType),
      'roomId': serializer.toJson<int?>(roomId),
      'itemId': serializer.toJson<int?>(itemId),
      'installedAt': serializer.toJson<DateTime?>(installedAt),
      'expiresAt': serializer.toJson<DateTime?>(expiresAt),
      'lastCheckedAt': serializer.toJson<DateTime?>(lastCheckedAt),
      'intervalDays': serializer.toJson<int>(intervalDays),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  SafetyCheck copyWith({
    int? id,
    String? name,
    String? safetyType,
    Value<int?> roomId = const Value.absent(),
    Value<int?> itemId = const Value.absent(),
    Value<DateTime?> installedAt = const Value.absent(),
    Value<DateTime?> expiresAt = const Value.absent(),
    Value<DateTime?> lastCheckedAt = const Value.absent(),
    int? intervalDays,
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => SafetyCheck(
    id: id ?? this.id,
    name: name ?? this.name,
    safetyType: safetyType ?? this.safetyType,
    roomId: roomId.present ? roomId.value : this.roomId,
    itemId: itemId.present ? itemId.value : this.itemId,
    installedAt: installedAt.present ? installedAt.value : this.installedAt,
    expiresAt: expiresAt.present ? expiresAt.value : this.expiresAt,
    lastCheckedAt: lastCheckedAt.present
        ? lastCheckedAt.value
        : this.lastCheckedAt,
    intervalDays: intervalDays ?? this.intervalDays,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  SafetyCheck copyWithCompanion(SafetyChecksCompanion data) {
    return SafetyCheck(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      safetyType: data.safetyType.present
          ? data.safetyType.value
          : this.safetyType,
      roomId: data.roomId.present ? data.roomId.value : this.roomId,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      installedAt: data.installedAt.present
          ? data.installedAt.value
          : this.installedAt,
      expiresAt: data.expiresAt.present ? data.expiresAt.value : this.expiresAt,
      lastCheckedAt: data.lastCheckedAt.present
          ? data.lastCheckedAt.value
          : this.lastCheckedAt,
      intervalDays: data.intervalDays.present
          ? data.intervalDays.value
          : this.intervalDays,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SafetyCheck(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('safetyType: $safetyType, ')
          ..write('roomId: $roomId, ')
          ..write('itemId: $itemId, ')
          ..write('installedAt: $installedAt, ')
          ..write('expiresAt: $expiresAt, ')
          ..write('lastCheckedAt: $lastCheckedAt, ')
          ..write('intervalDays: $intervalDays, ')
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
    safetyType,
    roomId,
    itemId,
    installedAt,
    expiresAt,
    lastCheckedAt,
    intervalDays,
    notes,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SafetyCheck &&
          other.id == this.id &&
          other.name == this.name &&
          other.safetyType == this.safetyType &&
          other.roomId == this.roomId &&
          other.itemId == this.itemId &&
          other.installedAt == this.installedAt &&
          other.expiresAt == this.expiresAt &&
          other.lastCheckedAt == this.lastCheckedAt &&
          other.intervalDays == this.intervalDays &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class SafetyChecksCompanion extends UpdateCompanion<SafetyCheck> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> safetyType;
  final Value<int?> roomId;
  final Value<int?> itemId;
  final Value<DateTime?> installedAt;
  final Value<DateTime?> expiresAt;
  final Value<DateTime?> lastCheckedAt;
  final Value<int> intervalDays;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const SafetyChecksCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.safetyType = const Value.absent(),
    this.roomId = const Value.absent(),
    this.itemId = const Value.absent(),
    this.installedAt = const Value.absent(),
    this.expiresAt = const Value.absent(),
    this.lastCheckedAt = const Value.absent(),
    this.intervalDays = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  SafetyChecksCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.safetyType = const Value.absent(),
    this.roomId = const Value.absent(),
    this.itemId = const Value.absent(),
    this.installedAt = const Value.absent(),
    this.expiresAt = const Value.absent(),
    this.lastCheckedAt = const Value.absent(),
    this.intervalDays = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<SafetyCheck> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? safetyType,
    Expression<int>? roomId,
    Expression<int>? itemId,
    Expression<DateTime>? installedAt,
    Expression<DateTime>? expiresAt,
    Expression<DateTime>? lastCheckedAt,
    Expression<int>? intervalDays,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (safetyType != null) 'safety_type': safetyType,
      if (roomId != null) 'room_id': roomId,
      if (itemId != null) 'item_id': itemId,
      if (installedAt != null) 'installed_at': installedAt,
      if (expiresAt != null) 'expires_at': expiresAt,
      if (lastCheckedAt != null) 'last_checked_at': lastCheckedAt,
      if (intervalDays != null) 'interval_days': intervalDays,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  SafetyChecksCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? safetyType,
    Value<int?>? roomId,
    Value<int?>? itemId,
    Value<DateTime?>? installedAt,
    Value<DateTime?>? expiresAt,
    Value<DateTime?>? lastCheckedAt,
    Value<int>? intervalDays,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return SafetyChecksCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      safetyType: safetyType ?? this.safetyType,
      roomId: roomId ?? this.roomId,
      itemId: itemId ?? this.itemId,
      installedAt: installedAt ?? this.installedAt,
      expiresAt: expiresAt ?? this.expiresAt,
      lastCheckedAt: lastCheckedAt ?? this.lastCheckedAt,
      intervalDays: intervalDays ?? this.intervalDays,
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
    if (safetyType.present) {
      map['safety_type'] = Variable<String>(safetyType.value);
    }
    if (roomId.present) {
      map['room_id'] = Variable<int>(roomId.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<int>(itemId.value);
    }
    if (installedAt.present) {
      map['installed_at'] = Variable<DateTime>(installedAt.value);
    }
    if (expiresAt.present) {
      map['expires_at'] = Variable<DateTime>(expiresAt.value);
    }
    if (lastCheckedAt.present) {
      map['last_checked_at'] = Variable<DateTime>(lastCheckedAt.value);
    }
    if (intervalDays.present) {
      map['interval_days'] = Variable<int>(intervalDays.value);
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
    return (StringBuffer('SafetyChecksCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('safetyType: $safetyType, ')
          ..write('roomId: $roomId, ')
          ..write('itemId: $itemId, ')
          ..write('installedAt: $installedAt, ')
          ..write('expiresAt: $expiresAt, ')
          ..write('lastCheckedAt: $lastCheckedAt, ')
          ..write('intervalDays: $intervalDays, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $ExpiringDocumentsTable extends ExpiringDocuments
    with TableInfo<$ExpiringDocumentsTable, ExpiringDocument> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExpiringDocumentsTable(this.attachedDatabase, [this._alias]);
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
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _docTypeMeta = const VerificationMeta(
    'docType',
  );
  @override
  late final GeneratedColumn<String> docType = GeneratedColumn<String>(
    'doc_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('other'),
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<int> itemId = GeneratedColumn<int>(
    'item_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES home_items (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _issuedAtMeta = const VerificationMeta(
    'issuedAt',
  );
  @override
  late final GeneratedColumn<DateTime> issuedAt = GeneratedColumn<DateTime>(
    'issued_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _expiresAtMeta = const VerificationMeta(
    'expiresAt',
  );
  @override
  late final GeneratedColumn<DateTime> expiresAt = GeneratedColumn<DateTime>(
    'expires_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reminderDaysMeta = const VerificationMeta(
    'reminderDays',
  );
  @override
  late final GeneratedColumn<int> reminderDays = GeneratedColumn<int>(
    'reminder_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(30),
  );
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
    requiredDuringInsert: true,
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
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    docType,
    itemId,
    issuedAt,
    expiresAt,
    reminderDays,
    notes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'expiring_documents';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExpiringDocument> instance, {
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
    if (data.containsKey('doc_type')) {
      context.handle(
        _docTypeMeta,
        docType.isAcceptableOrUnknown(data['doc_type']!, _docTypeMeta),
      );
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    }
    if (data.containsKey('issued_at')) {
      context.handle(
        _issuedAtMeta,
        issuedAt.isAcceptableOrUnknown(data['issued_at']!, _issuedAtMeta),
      );
    }
    if (data.containsKey('expires_at')) {
      context.handle(
        _expiresAtMeta,
        expiresAt.isAcceptableOrUnknown(data['expires_at']!, _expiresAtMeta),
      );
    } else if (isInserting) {
      context.missing(_expiresAtMeta);
    }
    if (data.containsKey('reminder_days')) {
      context.handle(
        _reminderDaysMeta,
        reminderDays.isAcceptableOrUnknown(
          data['reminder_days']!,
          _reminderDaysMeta,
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
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExpiringDocument map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExpiringDocument(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      docType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}doc_type'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}item_id'],
      ),
      issuedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}issued_at'],
      ),
      expiresAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}expires_at'],
      )!,
      reminderDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminder_days'],
      )!,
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
  $ExpiringDocumentsTable createAlias(String alias) {
    return $ExpiringDocumentsTable(attachedDatabase, alias);
  }
}

class ExpiringDocument extends DataClass
    implements Insertable<ExpiringDocument> {
  final int id;
  final String title;
  final String docType;
  final int? itemId;
  final DateTime? issuedAt;
  final DateTime expiresAt;
  final int reminderDays;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  const ExpiringDocument({
    required this.id,
    required this.title,
    required this.docType,
    this.itemId,
    this.issuedAt,
    required this.expiresAt,
    required this.reminderDays,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['doc_type'] = Variable<String>(docType);
    if (!nullToAbsent || itemId != null) {
      map['item_id'] = Variable<int>(itemId);
    }
    if (!nullToAbsent || issuedAt != null) {
      map['issued_at'] = Variable<DateTime>(issuedAt);
    }
    map['expires_at'] = Variable<DateTime>(expiresAt);
    map['reminder_days'] = Variable<int>(reminderDays);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ExpiringDocumentsCompanion toCompanion(bool nullToAbsent) {
    return ExpiringDocumentsCompanion(
      id: Value(id),
      title: Value(title),
      docType: Value(docType),
      itemId: itemId == null && nullToAbsent
          ? const Value.absent()
          : Value(itemId),
      issuedAt: issuedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(issuedAt),
      expiresAt: Value(expiresAt),
      reminderDays: Value(reminderDays),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ExpiringDocument.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExpiringDocument(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      docType: serializer.fromJson<String>(json['docType']),
      itemId: serializer.fromJson<int?>(json['itemId']),
      issuedAt: serializer.fromJson<DateTime?>(json['issuedAt']),
      expiresAt: serializer.fromJson<DateTime>(json['expiresAt']),
      reminderDays: serializer.fromJson<int>(json['reminderDays']),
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
      'title': serializer.toJson<String>(title),
      'docType': serializer.toJson<String>(docType),
      'itemId': serializer.toJson<int?>(itemId),
      'issuedAt': serializer.toJson<DateTime?>(issuedAt),
      'expiresAt': serializer.toJson<DateTime>(expiresAt),
      'reminderDays': serializer.toJson<int>(reminderDays),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ExpiringDocument copyWith({
    int? id,
    String? title,
    String? docType,
    Value<int?> itemId = const Value.absent(),
    Value<DateTime?> issuedAt = const Value.absent(),
    DateTime? expiresAt,
    int? reminderDays,
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => ExpiringDocument(
    id: id ?? this.id,
    title: title ?? this.title,
    docType: docType ?? this.docType,
    itemId: itemId.present ? itemId.value : this.itemId,
    issuedAt: issuedAt.present ? issuedAt.value : this.issuedAt,
    expiresAt: expiresAt ?? this.expiresAt,
    reminderDays: reminderDays ?? this.reminderDays,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ExpiringDocument copyWithCompanion(ExpiringDocumentsCompanion data) {
    return ExpiringDocument(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      docType: data.docType.present ? data.docType.value : this.docType,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      issuedAt: data.issuedAt.present ? data.issuedAt.value : this.issuedAt,
      expiresAt: data.expiresAt.present ? data.expiresAt.value : this.expiresAt,
      reminderDays: data.reminderDays.present
          ? data.reminderDays.value
          : this.reminderDays,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExpiringDocument(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('docType: $docType, ')
          ..write('itemId: $itemId, ')
          ..write('issuedAt: $issuedAt, ')
          ..write('expiresAt: $expiresAt, ')
          ..write('reminderDays: $reminderDays, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    docType,
    itemId,
    issuedAt,
    expiresAt,
    reminderDays,
    notes,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExpiringDocument &&
          other.id == this.id &&
          other.title == this.title &&
          other.docType == this.docType &&
          other.itemId == this.itemId &&
          other.issuedAt == this.issuedAt &&
          other.expiresAt == this.expiresAt &&
          other.reminderDays == this.reminderDays &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ExpiringDocumentsCompanion extends UpdateCompanion<ExpiringDocument> {
  final Value<int> id;
  final Value<String> title;
  final Value<String> docType;
  final Value<int?> itemId;
  final Value<DateTime?> issuedAt;
  final Value<DateTime> expiresAt;
  final Value<int> reminderDays;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const ExpiringDocumentsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.docType = const Value.absent(),
    this.itemId = const Value.absent(),
    this.issuedAt = const Value.absent(),
    this.expiresAt = const Value.absent(),
    this.reminderDays = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ExpiringDocumentsCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    this.docType = const Value.absent(),
    this.itemId = const Value.absent(),
    this.issuedAt = const Value.absent(),
    required DateTime expiresAt,
    this.reminderDays = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : title = Value(title),
       expiresAt = Value(expiresAt),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<ExpiringDocument> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? docType,
    Expression<int>? itemId,
    Expression<DateTime>? issuedAt,
    Expression<DateTime>? expiresAt,
    Expression<int>? reminderDays,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (docType != null) 'doc_type': docType,
      if (itemId != null) 'item_id': itemId,
      if (issuedAt != null) 'issued_at': issuedAt,
      if (expiresAt != null) 'expires_at': expiresAt,
      if (reminderDays != null) 'reminder_days': reminderDays,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ExpiringDocumentsCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<String>? docType,
    Value<int?>? itemId,
    Value<DateTime?>? issuedAt,
    Value<DateTime>? expiresAt,
    Value<int>? reminderDays,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return ExpiringDocumentsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      docType: docType ?? this.docType,
      itemId: itemId ?? this.itemId,
      issuedAt: issuedAt ?? this.issuedAt,
      expiresAt: expiresAt ?? this.expiresAt,
      reminderDays: reminderDays ?? this.reminderDays,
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
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (docType.present) {
      map['doc_type'] = Variable<String>(docType.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<int>(itemId.value);
    }
    if (issuedAt.present) {
      map['issued_at'] = Variable<DateTime>(issuedAt.value);
    }
    if (expiresAt.present) {
      map['expires_at'] = Variable<DateTime>(expiresAt.value);
    }
    if (reminderDays.present) {
      map['reminder_days'] = Variable<int>(reminderDays.value);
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
    return (StringBuffer('ExpiringDocumentsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('docType: $docType, ')
          ..write('itemId: $itemId, ')
          ..write('issuedAt: $issuedAt, ')
          ..write('expiresAt: $expiresAt, ')
          ..write('reminderDays: $reminderDays, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $ProjectsTable extends Projects with TableInfo<$ProjectsTable, Project> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProjectsTable(this.attachedDatabase, [this._alias]);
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
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roomIdMeta = const VerificationMeta('roomId');
  @override
  late final GeneratedColumn<int> roomId = GeneratedColumn<int>(
    'room_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES rooms (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('planned'),
  );
  static const VerificationMeta _budgetMeta = const VerificationMeta('budget');
  @override
  late final GeneratedColumn<double> budget = GeneratedColumn<double>(
    'budget',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
    'start_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _targetDateMeta = const VerificationMeta(
    'targetDate',
  );
  @override
  late final GeneratedColumn<DateTime> targetDate = GeneratedColumn<DateTime>(
    'target_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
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
    requiredDuringInsert: true,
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
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    roomId,
    status,
    budget,
    startDate,
    targetDate,
    notes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'projects';
  @override
  VerificationContext validateIntegrity(
    Insertable<Project> instance, {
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
    if (data.containsKey('room_id')) {
      context.handle(
        _roomIdMeta,
        roomId.isAcceptableOrUnknown(data['room_id']!, _roomIdMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('budget')) {
      context.handle(
        _budgetMeta,
        budget.isAcceptableOrUnknown(data['budget']!, _budgetMeta),
      );
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    }
    if (data.containsKey('target_date')) {
      context.handle(
        _targetDateMeta,
        targetDate.isAcceptableOrUnknown(data['target_date']!, _targetDateMeta),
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
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Project map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Project(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      roomId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}room_id'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      budget: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}budget'],
      ),
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      ),
      targetDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}target_date'],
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
  $ProjectsTable createAlias(String alias) {
    return $ProjectsTable(attachedDatabase, alias);
  }
}

class Project extends DataClass implements Insertable<Project> {
  final int id;
  final String name;
  final int? roomId;
  final String status;
  final double? budget;
  final DateTime? startDate;
  final DateTime? targetDate;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Project({
    required this.id,
    required this.name,
    this.roomId,
    required this.status,
    this.budget,
    this.startDate,
    this.targetDate,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || roomId != null) {
      map['room_id'] = Variable<int>(roomId);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || budget != null) {
      map['budget'] = Variable<double>(budget);
    }
    if (!nullToAbsent || startDate != null) {
      map['start_date'] = Variable<DateTime>(startDate);
    }
    if (!nullToAbsent || targetDate != null) {
      map['target_date'] = Variable<DateTime>(targetDate);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ProjectsCompanion toCompanion(bool nullToAbsent) {
    return ProjectsCompanion(
      id: Value(id),
      name: Value(name),
      roomId: roomId == null && nullToAbsent
          ? const Value.absent()
          : Value(roomId),
      status: Value(status),
      budget: budget == null && nullToAbsent
          ? const Value.absent()
          : Value(budget),
      startDate: startDate == null && nullToAbsent
          ? const Value.absent()
          : Value(startDate),
      targetDate: targetDate == null && nullToAbsent
          ? const Value.absent()
          : Value(targetDate),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Project.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Project(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      roomId: serializer.fromJson<int?>(json['roomId']),
      status: serializer.fromJson<String>(json['status']),
      budget: serializer.fromJson<double?>(json['budget']),
      startDate: serializer.fromJson<DateTime?>(json['startDate']),
      targetDate: serializer.fromJson<DateTime?>(json['targetDate']),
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
      'roomId': serializer.toJson<int?>(roomId),
      'status': serializer.toJson<String>(status),
      'budget': serializer.toJson<double?>(budget),
      'startDate': serializer.toJson<DateTime?>(startDate),
      'targetDate': serializer.toJson<DateTime?>(targetDate),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Project copyWith({
    int? id,
    String? name,
    Value<int?> roomId = const Value.absent(),
    String? status,
    Value<double?> budget = const Value.absent(),
    Value<DateTime?> startDate = const Value.absent(),
    Value<DateTime?> targetDate = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Project(
    id: id ?? this.id,
    name: name ?? this.name,
    roomId: roomId.present ? roomId.value : this.roomId,
    status: status ?? this.status,
    budget: budget.present ? budget.value : this.budget,
    startDate: startDate.present ? startDate.value : this.startDate,
    targetDate: targetDate.present ? targetDate.value : this.targetDate,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Project copyWithCompanion(ProjectsCompanion data) {
    return Project(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      roomId: data.roomId.present ? data.roomId.value : this.roomId,
      status: data.status.present ? data.status.value : this.status,
      budget: data.budget.present ? data.budget.value : this.budget,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      targetDate: data.targetDate.present
          ? data.targetDate.value
          : this.targetDate,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Project(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('roomId: $roomId, ')
          ..write('status: $status, ')
          ..write('budget: $budget, ')
          ..write('startDate: $startDate, ')
          ..write('targetDate: $targetDate, ')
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
    roomId,
    status,
    budget,
    startDate,
    targetDate,
    notes,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Project &&
          other.id == this.id &&
          other.name == this.name &&
          other.roomId == this.roomId &&
          other.status == this.status &&
          other.budget == this.budget &&
          other.startDate == this.startDate &&
          other.targetDate == this.targetDate &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ProjectsCompanion extends UpdateCompanion<Project> {
  final Value<int> id;
  final Value<String> name;
  final Value<int?> roomId;
  final Value<String> status;
  final Value<double?> budget;
  final Value<DateTime?> startDate;
  final Value<DateTime?> targetDate;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const ProjectsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.roomId = const Value.absent(),
    this.status = const Value.absent(),
    this.budget = const Value.absent(),
    this.startDate = const Value.absent(),
    this.targetDate = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ProjectsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.roomId = const Value.absent(),
    this.status = const Value.absent(),
    this.budget = const Value.absent(),
    this.startDate = const Value.absent(),
    this.targetDate = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Project> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? roomId,
    Expression<String>? status,
    Expression<double>? budget,
    Expression<DateTime>? startDate,
    Expression<DateTime>? targetDate,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (roomId != null) 'room_id': roomId,
      if (status != null) 'status': status,
      if (budget != null) 'budget': budget,
      if (startDate != null) 'start_date': startDate,
      if (targetDate != null) 'target_date': targetDate,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ProjectsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int?>? roomId,
    Value<String>? status,
    Value<double?>? budget,
    Value<DateTime?>? startDate,
    Value<DateTime?>? targetDate,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return ProjectsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      roomId: roomId ?? this.roomId,
      status: status ?? this.status,
      budget: budget ?? this.budget,
      startDate: startDate ?? this.startDate,
      targetDate: targetDate ?? this.targetDate,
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
    if (roomId.present) {
      map['room_id'] = Variable<int>(roomId.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (budget.present) {
      map['budget'] = Variable<double>(budget.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (targetDate.present) {
      map['target_date'] = Variable<DateTime>(targetDate.value);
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
    return (StringBuffer('ProjectsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('roomId: $roomId, ')
          ..write('status: $status, ')
          ..write('budget: $budget, ')
          ..write('startDate: $startDate, ')
          ..write('targetDate: $targetDate, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $ProjectTasksTable extends ProjectTasks
    with TableInfo<$ProjectTasksTable, ProjectTask> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProjectTasksTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _projectIdMeta = const VerificationMeta(
    'projectId',
  );
  @override
  late final GeneratedColumn<int> projectId = GeneratedColumn<int>(
    'project_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES projects (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDoneMeta = const VerificationMeta('isDone');
  @override
  late final GeneratedColumn<bool> isDone = GeneratedColumn<bool>(
    'is_done',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_done" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _estimatedCostMeta = const VerificationMeta(
    'estimatedCost',
  );
  @override
  late final GeneratedColumn<double> estimatedCost = GeneratedColumn<double>(
    'estimated_cost',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _actualCostMeta = const VerificationMeta(
    'actualCost',
  );
  @override
  late final GeneratedColumn<double> actualCost = GeneratedColumn<double>(
    'actual_cost',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dueDateMeta = const VerificationMeta(
    'dueDate',
  );
  @override
  late final GeneratedColumn<DateTime> dueDate = GeneratedColumn<DateTime>(
    'due_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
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
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    projectId,
    title,
    isDone,
    estimatedCost,
    actualCost,
    dueDate,
    sortOrder,
    notes,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'project_tasks';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProjectTask> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('project_id')) {
      context.handle(
        _projectIdMeta,
        projectId.isAcceptableOrUnknown(data['project_id']!, _projectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_projectIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('is_done')) {
      context.handle(
        _isDoneMeta,
        isDone.isAcceptableOrUnknown(data['is_done']!, _isDoneMeta),
      );
    }
    if (data.containsKey('estimated_cost')) {
      context.handle(
        _estimatedCostMeta,
        estimatedCost.isAcceptableOrUnknown(
          data['estimated_cost']!,
          _estimatedCostMeta,
        ),
      );
    }
    if (data.containsKey('actual_cost')) {
      context.handle(
        _actualCostMeta,
        actualCost.isAcceptableOrUnknown(data['actual_cost']!, _actualCostMeta),
      );
    }
    if (data.containsKey('due_date')) {
      context.handle(
        _dueDateMeta,
        dueDate.isAcceptableOrUnknown(data['due_date']!, _dueDateMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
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
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProjectTask map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProjectTask(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      projectId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}project_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      isDone: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_done'],
      )!,
      estimatedCost: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}estimated_cost'],
      ),
      actualCost: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}actual_cost'],
      ),
      dueDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}due_date'],
      ),
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ProjectTasksTable createAlias(String alias) {
    return $ProjectTasksTable(attachedDatabase, alias);
  }
}

class ProjectTask extends DataClass implements Insertable<ProjectTask> {
  final int id;
  final int projectId;
  final String title;
  final bool isDone;
  final double? estimatedCost;
  final double? actualCost;
  final DateTime? dueDate;
  final int sortOrder;
  final String? notes;
  final DateTime createdAt;
  const ProjectTask({
    required this.id,
    required this.projectId,
    required this.title,
    required this.isDone,
    this.estimatedCost,
    this.actualCost,
    this.dueDate,
    required this.sortOrder,
    this.notes,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['project_id'] = Variable<int>(projectId);
    map['title'] = Variable<String>(title);
    map['is_done'] = Variable<bool>(isDone);
    if (!nullToAbsent || estimatedCost != null) {
      map['estimated_cost'] = Variable<double>(estimatedCost);
    }
    if (!nullToAbsent || actualCost != null) {
      map['actual_cost'] = Variable<double>(actualCost);
    }
    if (!nullToAbsent || dueDate != null) {
      map['due_date'] = Variable<DateTime>(dueDate);
    }
    map['sort_order'] = Variable<int>(sortOrder);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ProjectTasksCompanion toCompanion(bool nullToAbsent) {
    return ProjectTasksCompanion(
      id: Value(id),
      projectId: Value(projectId),
      title: Value(title),
      isDone: Value(isDone),
      estimatedCost: estimatedCost == null && nullToAbsent
          ? const Value.absent()
          : Value(estimatedCost),
      actualCost: actualCost == null && nullToAbsent
          ? const Value.absent()
          : Value(actualCost),
      dueDate: dueDate == null && nullToAbsent
          ? const Value.absent()
          : Value(dueDate),
      sortOrder: Value(sortOrder),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory ProjectTask.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProjectTask(
      id: serializer.fromJson<int>(json['id']),
      projectId: serializer.fromJson<int>(json['projectId']),
      title: serializer.fromJson<String>(json['title']),
      isDone: serializer.fromJson<bool>(json['isDone']),
      estimatedCost: serializer.fromJson<double?>(json['estimatedCost']),
      actualCost: serializer.fromJson<double?>(json['actualCost']),
      dueDate: serializer.fromJson<DateTime?>(json['dueDate']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'projectId': serializer.toJson<int>(projectId),
      'title': serializer.toJson<String>(title),
      'isDone': serializer.toJson<bool>(isDone),
      'estimatedCost': serializer.toJson<double?>(estimatedCost),
      'actualCost': serializer.toJson<double?>(actualCost),
      'dueDate': serializer.toJson<DateTime?>(dueDate),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ProjectTask copyWith({
    int? id,
    int? projectId,
    String? title,
    bool? isDone,
    Value<double?> estimatedCost = const Value.absent(),
    Value<double?> actualCost = const Value.absent(),
    Value<DateTime?> dueDate = const Value.absent(),
    int? sortOrder,
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
  }) => ProjectTask(
    id: id ?? this.id,
    projectId: projectId ?? this.projectId,
    title: title ?? this.title,
    isDone: isDone ?? this.isDone,
    estimatedCost: estimatedCost.present
        ? estimatedCost.value
        : this.estimatedCost,
    actualCost: actualCost.present ? actualCost.value : this.actualCost,
    dueDate: dueDate.present ? dueDate.value : this.dueDate,
    sortOrder: sortOrder ?? this.sortOrder,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
  );
  ProjectTask copyWithCompanion(ProjectTasksCompanion data) {
    return ProjectTask(
      id: data.id.present ? data.id.value : this.id,
      projectId: data.projectId.present ? data.projectId.value : this.projectId,
      title: data.title.present ? data.title.value : this.title,
      isDone: data.isDone.present ? data.isDone.value : this.isDone,
      estimatedCost: data.estimatedCost.present
          ? data.estimatedCost.value
          : this.estimatedCost,
      actualCost: data.actualCost.present
          ? data.actualCost.value
          : this.actualCost,
      dueDate: data.dueDate.present ? data.dueDate.value : this.dueDate,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProjectTask(')
          ..write('id: $id, ')
          ..write('projectId: $projectId, ')
          ..write('title: $title, ')
          ..write('isDone: $isDone, ')
          ..write('estimatedCost: $estimatedCost, ')
          ..write('actualCost: $actualCost, ')
          ..write('dueDate: $dueDate, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    projectId,
    title,
    isDone,
    estimatedCost,
    actualCost,
    dueDate,
    sortOrder,
    notes,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProjectTask &&
          other.id == this.id &&
          other.projectId == this.projectId &&
          other.title == this.title &&
          other.isDone == this.isDone &&
          other.estimatedCost == this.estimatedCost &&
          other.actualCost == this.actualCost &&
          other.dueDate == this.dueDate &&
          other.sortOrder == this.sortOrder &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class ProjectTasksCompanion extends UpdateCompanion<ProjectTask> {
  final Value<int> id;
  final Value<int> projectId;
  final Value<String> title;
  final Value<bool> isDone;
  final Value<double?> estimatedCost;
  final Value<double?> actualCost;
  final Value<DateTime?> dueDate;
  final Value<int> sortOrder;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  const ProjectTasksCompanion({
    this.id = const Value.absent(),
    this.projectId = const Value.absent(),
    this.title = const Value.absent(),
    this.isDone = const Value.absent(),
    this.estimatedCost = const Value.absent(),
    this.actualCost = const Value.absent(),
    this.dueDate = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ProjectTasksCompanion.insert({
    this.id = const Value.absent(),
    required int projectId,
    required String title,
    this.isDone = const Value.absent(),
    this.estimatedCost = const Value.absent(),
    this.actualCost = const Value.absent(),
    this.dueDate = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime createdAt,
  }) : projectId = Value(projectId),
       title = Value(title),
       createdAt = Value(createdAt);
  static Insertable<ProjectTask> custom({
    Expression<int>? id,
    Expression<int>? projectId,
    Expression<String>? title,
    Expression<bool>? isDone,
    Expression<double>? estimatedCost,
    Expression<double>? actualCost,
    Expression<DateTime>? dueDate,
    Expression<int>? sortOrder,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (projectId != null) 'project_id': projectId,
      if (title != null) 'title': title,
      if (isDone != null) 'is_done': isDone,
      if (estimatedCost != null) 'estimated_cost': estimatedCost,
      if (actualCost != null) 'actual_cost': actualCost,
      if (dueDate != null) 'due_date': dueDate,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ProjectTasksCompanion copyWith({
    Value<int>? id,
    Value<int>? projectId,
    Value<String>? title,
    Value<bool>? isDone,
    Value<double?>? estimatedCost,
    Value<double?>? actualCost,
    Value<DateTime?>? dueDate,
    Value<int>? sortOrder,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
  }) {
    return ProjectTasksCompanion(
      id: id ?? this.id,
      projectId: projectId ?? this.projectId,
      title: title ?? this.title,
      isDone: isDone ?? this.isDone,
      estimatedCost: estimatedCost ?? this.estimatedCost,
      actualCost: actualCost ?? this.actualCost,
      dueDate: dueDate ?? this.dueDate,
      sortOrder: sortOrder ?? this.sortOrder,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (projectId.present) {
      map['project_id'] = Variable<int>(projectId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (isDone.present) {
      map['is_done'] = Variable<bool>(isDone.value);
    }
    if (estimatedCost.present) {
      map['estimated_cost'] = Variable<double>(estimatedCost.value);
    }
    if (actualCost.present) {
      map['actual_cost'] = Variable<double>(actualCost.value);
    }
    if (dueDate.present) {
      map['due_date'] = Variable<DateTime>(dueDate.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProjectTasksCompanion(')
          ..write('id: $id, ')
          ..write('projectId: $projectId, ')
          ..write('title: $title, ')
          ..write('isDone: $isDone, ')
          ..write('estimatedCost: $estimatedCost, ')
          ..write('actualCost: $actualCost, ')
          ..write('dueDate: $dueDate, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $InspectionsTable extends Inspections
    with TableInfo<$InspectionsTable, Inspection> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InspectionsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _roomIdMeta = const VerificationMeta('roomId');
  @override
  late final GeneratedColumn<int> roomId = GeneratedColumn<int>(
    'room_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES rooms (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _inspectedAtMeta = const VerificationMeta(
    'inspectedAt',
  );
  @override
  late final GeneratedColumn<DateTime> inspectedAt = GeneratedColumn<DateTime>(
    'inspected_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _structureScoreMeta = const VerificationMeta(
    'structureScore',
  );
  @override
  late final GeneratedColumn<int> structureScore = GeneratedColumn<int>(
    'structure_score',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(3),
  );
  static const VerificationMeta _cleanlinessScoreMeta = const VerificationMeta(
    'cleanlinessScore',
  );
  @override
  late final GeneratedColumn<int> cleanlinessScore = GeneratedColumn<int>(
    'cleanliness_score',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(3),
  );
  static const VerificationMeta _safetyScoreMeta = const VerificationMeta(
    'safetyScore',
  );
  @override
  late final GeneratedColumn<int> safetyScore = GeneratedColumn<int>(
    'safety_score',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(3),
  );
  static const VerificationMeta _systemsScoreMeta = const VerificationMeta(
    'systemsScore',
  );
  @override
  late final GeneratedColumn<int> systemsScore = GeneratedColumn<int>(
    'systems_score',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(3),
  );
  static const VerificationMeta _inspectorMeta = const VerificationMeta(
    'inspector',
  );
  @override
  late final GeneratedColumn<String> inspector = GeneratedColumn<String>(
    'inspector',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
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
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    roomId,
    inspectedAt,
    structureScore,
    cleanlinessScore,
    safetyScore,
    systemsScore,
    inspector,
    notes,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'inspections';
  @override
  VerificationContext validateIntegrity(
    Insertable<Inspection> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('room_id')) {
      context.handle(
        _roomIdMeta,
        roomId.isAcceptableOrUnknown(data['room_id']!, _roomIdMeta),
      );
    }
    if (data.containsKey('inspected_at')) {
      context.handle(
        _inspectedAtMeta,
        inspectedAt.isAcceptableOrUnknown(
          data['inspected_at']!,
          _inspectedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_inspectedAtMeta);
    }
    if (data.containsKey('structure_score')) {
      context.handle(
        _structureScoreMeta,
        structureScore.isAcceptableOrUnknown(
          data['structure_score']!,
          _structureScoreMeta,
        ),
      );
    }
    if (data.containsKey('cleanliness_score')) {
      context.handle(
        _cleanlinessScoreMeta,
        cleanlinessScore.isAcceptableOrUnknown(
          data['cleanliness_score']!,
          _cleanlinessScoreMeta,
        ),
      );
    }
    if (data.containsKey('safety_score')) {
      context.handle(
        _safetyScoreMeta,
        safetyScore.isAcceptableOrUnknown(
          data['safety_score']!,
          _safetyScoreMeta,
        ),
      );
    }
    if (data.containsKey('systems_score')) {
      context.handle(
        _systemsScoreMeta,
        systemsScore.isAcceptableOrUnknown(
          data['systems_score']!,
          _systemsScoreMeta,
        ),
      );
    }
    if (data.containsKey('inspector')) {
      context.handle(
        _inspectorMeta,
        inspector.isAcceptableOrUnknown(data['inspector']!, _inspectorMeta),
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
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Inspection map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Inspection(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      roomId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}room_id'],
      ),
      inspectedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}inspected_at'],
      )!,
      structureScore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}structure_score'],
      )!,
      cleanlinessScore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cleanliness_score'],
      )!,
      safetyScore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}safety_score'],
      )!,
      systemsScore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}systems_score'],
      )!,
      inspector: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}inspector'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $InspectionsTable createAlias(String alias) {
    return $InspectionsTable(attachedDatabase, alias);
  }
}

class Inspection extends DataClass implements Insertable<Inspection> {
  final int id;
  final int? roomId;
  final DateTime inspectedAt;
  final int structureScore;
  final int cleanlinessScore;
  final int safetyScore;
  final int systemsScore;
  final String? inspector;
  final String? notes;
  final DateTime createdAt;
  const Inspection({
    required this.id,
    this.roomId,
    required this.inspectedAt,
    required this.structureScore,
    required this.cleanlinessScore,
    required this.safetyScore,
    required this.systemsScore,
    this.inspector,
    this.notes,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || roomId != null) {
      map['room_id'] = Variable<int>(roomId);
    }
    map['inspected_at'] = Variable<DateTime>(inspectedAt);
    map['structure_score'] = Variable<int>(structureScore);
    map['cleanliness_score'] = Variable<int>(cleanlinessScore);
    map['safety_score'] = Variable<int>(safetyScore);
    map['systems_score'] = Variable<int>(systemsScore);
    if (!nullToAbsent || inspector != null) {
      map['inspector'] = Variable<String>(inspector);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  InspectionsCompanion toCompanion(bool nullToAbsent) {
    return InspectionsCompanion(
      id: Value(id),
      roomId: roomId == null && nullToAbsent
          ? const Value.absent()
          : Value(roomId),
      inspectedAt: Value(inspectedAt),
      structureScore: Value(structureScore),
      cleanlinessScore: Value(cleanlinessScore),
      safetyScore: Value(safetyScore),
      systemsScore: Value(systemsScore),
      inspector: inspector == null && nullToAbsent
          ? const Value.absent()
          : Value(inspector),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory Inspection.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Inspection(
      id: serializer.fromJson<int>(json['id']),
      roomId: serializer.fromJson<int?>(json['roomId']),
      inspectedAt: serializer.fromJson<DateTime>(json['inspectedAt']),
      structureScore: serializer.fromJson<int>(json['structureScore']),
      cleanlinessScore: serializer.fromJson<int>(json['cleanlinessScore']),
      safetyScore: serializer.fromJson<int>(json['safetyScore']),
      systemsScore: serializer.fromJson<int>(json['systemsScore']),
      inspector: serializer.fromJson<String?>(json['inspector']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'roomId': serializer.toJson<int?>(roomId),
      'inspectedAt': serializer.toJson<DateTime>(inspectedAt),
      'structureScore': serializer.toJson<int>(structureScore),
      'cleanlinessScore': serializer.toJson<int>(cleanlinessScore),
      'safetyScore': serializer.toJson<int>(safetyScore),
      'systemsScore': serializer.toJson<int>(systemsScore),
      'inspector': serializer.toJson<String?>(inspector),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Inspection copyWith({
    int? id,
    Value<int?> roomId = const Value.absent(),
    DateTime? inspectedAt,
    int? structureScore,
    int? cleanlinessScore,
    int? safetyScore,
    int? systemsScore,
    Value<String?> inspector = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
  }) => Inspection(
    id: id ?? this.id,
    roomId: roomId.present ? roomId.value : this.roomId,
    inspectedAt: inspectedAt ?? this.inspectedAt,
    structureScore: structureScore ?? this.structureScore,
    cleanlinessScore: cleanlinessScore ?? this.cleanlinessScore,
    safetyScore: safetyScore ?? this.safetyScore,
    systemsScore: systemsScore ?? this.systemsScore,
    inspector: inspector.present ? inspector.value : this.inspector,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
  );
  Inspection copyWithCompanion(InspectionsCompanion data) {
    return Inspection(
      id: data.id.present ? data.id.value : this.id,
      roomId: data.roomId.present ? data.roomId.value : this.roomId,
      inspectedAt: data.inspectedAt.present
          ? data.inspectedAt.value
          : this.inspectedAt,
      structureScore: data.structureScore.present
          ? data.structureScore.value
          : this.structureScore,
      cleanlinessScore: data.cleanlinessScore.present
          ? data.cleanlinessScore.value
          : this.cleanlinessScore,
      safetyScore: data.safetyScore.present
          ? data.safetyScore.value
          : this.safetyScore,
      systemsScore: data.systemsScore.present
          ? data.systemsScore.value
          : this.systemsScore,
      inspector: data.inspector.present ? data.inspector.value : this.inspector,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Inspection(')
          ..write('id: $id, ')
          ..write('roomId: $roomId, ')
          ..write('inspectedAt: $inspectedAt, ')
          ..write('structureScore: $structureScore, ')
          ..write('cleanlinessScore: $cleanlinessScore, ')
          ..write('safetyScore: $safetyScore, ')
          ..write('systemsScore: $systemsScore, ')
          ..write('inspector: $inspector, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    roomId,
    inspectedAt,
    structureScore,
    cleanlinessScore,
    safetyScore,
    systemsScore,
    inspector,
    notes,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Inspection &&
          other.id == this.id &&
          other.roomId == this.roomId &&
          other.inspectedAt == this.inspectedAt &&
          other.structureScore == this.structureScore &&
          other.cleanlinessScore == this.cleanlinessScore &&
          other.safetyScore == this.safetyScore &&
          other.systemsScore == this.systemsScore &&
          other.inspector == this.inspector &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class InspectionsCompanion extends UpdateCompanion<Inspection> {
  final Value<int> id;
  final Value<int?> roomId;
  final Value<DateTime> inspectedAt;
  final Value<int> structureScore;
  final Value<int> cleanlinessScore;
  final Value<int> safetyScore;
  final Value<int> systemsScore;
  final Value<String?> inspector;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  const InspectionsCompanion({
    this.id = const Value.absent(),
    this.roomId = const Value.absent(),
    this.inspectedAt = const Value.absent(),
    this.structureScore = const Value.absent(),
    this.cleanlinessScore = const Value.absent(),
    this.safetyScore = const Value.absent(),
    this.systemsScore = const Value.absent(),
    this.inspector = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  InspectionsCompanion.insert({
    this.id = const Value.absent(),
    this.roomId = const Value.absent(),
    required DateTime inspectedAt,
    this.structureScore = const Value.absent(),
    this.cleanlinessScore = const Value.absent(),
    this.safetyScore = const Value.absent(),
    this.systemsScore = const Value.absent(),
    this.inspector = const Value.absent(),
    this.notes = const Value.absent(),
    required DateTime createdAt,
  }) : inspectedAt = Value(inspectedAt),
       createdAt = Value(createdAt);
  static Insertable<Inspection> custom({
    Expression<int>? id,
    Expression<int>? roomId,
    Expression<DateTime>? inspectedAt,
    Expression<int>? structureScore,
    Expression<int>? cleanlinessScore,
    Expression<int>? safetyScore,
    Expression<int>? systemsScore,
    Expression<String>? inspector,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (roomId != null) 'room_id': roomId,
      if (inspectedAt != null) 'inspected_at': inspectedAt,
      if (structureScore != null) 'structure_score': structureScore,
      if (cleanlinessScore != null) 'cleanliness_score': cleanlinessScore,
      if (safetyScore != null) 'safety_score': safetyScore,
      if (systemsScore != null) 'systems_score': systemsScore,
      if (inspector != null) 'inspector': inspector,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  InspectionsCompanion copyWith({
    Value<int>? id,
    Value<int?>? roomId,
    Value<DateTime>? inspectedAt,
    Value<int>? structureScore,
    Value<int>? cleanlinessScore,
    Value<int>? safetyScore,
    Value<int>? systemsScore,
    Value<String?>? inspector,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
  }) {
    return InspectionsCompanion(
      id: id ?? this.id,
      roomId: roomId ?? this.roomId,
      inspectedAt: inspectedAt ?? this.inspectedAt,
      structureScore: structureScore ?? this.structureScore,
      cleanlinessScore: cleanlinessScore ?? this.cleanlinessScore,
      safetyScore: safetyScore ?? this.safetyScore,
      systemsScore: systemsScore ?? this.systemsScore,
      inspector: inspector ?? this.inspector,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (roomId.present) {
      map['room_id'] = Variable<int>(roomId.value);
    }
    if (inspectedAt.present) {
      map['inspected_at'] = Variable<DateTime>(inspectedAt.value);
    }
    if (structureScore.present) {
      map['structure_score'] = Variable<int>(structureScore.value);
    }
    if (cleanlinessScore.present) {
      map['cleanliness_score'] = Variable<int>(cleanlinessScore.value);
    }
    if (safetyScore.present) {
      map['safety_score'] = Variable<int>(safetyScore.value);
    }
    if (systemsScore.present) {
      map['systems_score'] = Variable<int>(systemsScore.value);
    }
    if (inspector.present) {
      map['inspector'] = Variable<String>(inspector.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InspectionsCompanion(')
          ..write('id: $id, ')
          ..write('roomId: $roomId, ')
          ..write('inspectedAt: $inspectedAt, ')
          ..write('structureScore: $structureScore, ')
          ..write('cleanlinessScore: $cleanlinessScore, ')
          ..write('safetyScore: $safetyScore, ')
          ..write('systemsScore: $systemsScore, ')
          ..write('inspector: $inspector, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $SeasonalPlansTable extends SeasonalPlans
    with TableInfo<$SeasonalPlansTable, SeasonalPlan> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SeasonalPlansTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _seasonMeta = const VerificationMeta('season');
  @override
  late final GeneratedColumn<String> season = GeneratedColumn<String>(
    'season',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _yearMeta = const VerificationMeta('year');
  @override
  late final GeneratedColumn<int> year = GeneratedColumn<int>(
    'year',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _confirmedCountMeta = const VerificationMeta(
    'confirmedCount',
  );
  @override
  late final GeneratedColumn<int> confirmedCount = GeneratedColumn<int>(
    'confirmed_count',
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
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    season,
    year,
    confirmedCount,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'seasonal_plans';
  @override
  VerificationContext validateIntegrity(
    Insertable<SeasonalPlan> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('season')) {
      context.handle(
        _seasonMeta,
        season.isAcceptableOrUnknown(data['season']!, _seasonMeta),
      );
    } else if (isInserting) {
      context.missing(_seasonMeta);
    }
    if (data.containsKey('year')) {
      context.handle(
        _yearMeta,
        year.isAcceptableOrUnknown(data['year']!, _yearMeta),
      );
    } else if (isInserting) {
      context.missing(_yearMeta);
    }
    if (data.containsKey('confirmed_count')) {
      context.handle(
        _confirmedCountMeta,
        confirmedCount.isAcceptableOrUnknown(
          data['confirmed_count']!,
          _confirmedCountMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SeasonalPlan map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SeasonalPlan(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      season: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}season'],
      )!,
      year: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}year'],
      )!,
      confirmedCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}confirmed_count'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $SeasonalPlansTable createAlias(String alias) {
    return $SeasonalPlansTable(attachedDatabase, alias);
  }
}

class SeasonalPlan extends DataClass implements Insertable<SeasonalPlan> {
  final int id;
  final String season;
  final int year;
  final int confirmedCount;
  final DateTime createdAt;
  const SeasonalPlan({
    required this.id,
    required this.season,
    required this.year,
    required this.confirmedCount,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['season'] = Variable<String>(season);
    map['year'] = Variable<int>(year);
    map['confirmed_count'] = Variable<int>(confirmedCount);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  SeasonalPlansCompanion toCompanion(bool nullToAbsent) {
    return SeasonalPlansCompanion(
      id: Value(id),
      season: Value(season),
      year: Value(year),
      confirmedCount: Value(confirmedCount),
      createdAt: Value(createdAt),
    );
  }

  factory SeasonalPlan.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SeasonalPlan(
      id: serializer.fromJson<int>(json['id']),
      season: serializer.fromJson<String>(json['season']),
      year: serializer.fromJson<int>(json['year']),
      confirmedCount: serializer.fromJson<int>(json['confirmedCount']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'season': serializer.toJson<String>(season),
      'year': serializer.toJson<int>(year),
      'confirmedCount': serializer.toJson<int>(confirmedCount),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  SeasonalPlan copyWith({
    int? id,
    String? season,
    int? year,
    int? confirmedCount,
    DateTime? createdAt,
  }) => SeasonalPlan(
    id: id ?? this.id,
    season: season ?? this.season,
    year: year ?? this.year,
    confirmedCount: confirmedCount ?? this.confirmedCount,
    createdAt: createdAt ?? this.createdAt,
  );
  SeasonalPlan copyWithCompanion(SeasonalPlansCompanion data) {
    return SeasonalPlan(
      id: data.id.present ? data.id.value : this.id,
      season: data.season.present ? data.season.value : this.season,
      year: data.year.present ? data.year.value : this.year,
      confirmedCount: data.confirmedCount.present
          ? data.confirmedCount.value
          : this.confirmedCount,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SeasonalPlan(')
          ..write('id: $id, ')
          ..write('season: $season, ')
          ..write('year: $year, ')
          ..write('confirmedCount: $confirmedCount, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, season, year, confirmedCount, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SeasonalPlan &&
          other.id == this.id &&
          other.season == this.season &&
          other.year == this.year &&
          other.confirmedCount == this.confirmedCount &&
          other.createdAt == this.createdAt);
}

class SeasonalPlansCompanion extends UpdateCompanion<SeasonalPlan> {
  final Value<int> id;
  final Value<String> season;
  final Value<int> year;
  final Value<int> confirmedCount;
  final Value<DateTime> createdAt;
  const SeasonalPlansCompanion({
    this.id = const Value.absent(),
    this.season = const Value.absent(),
    this.year = const Value.absent(),
    this.confirmedCount = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  SeasonalPlansCompanion.insert({
    this.id = const Value.absent(),
    required String season,
    required int year,
    this.confirmedCount = const Value.absent(),
    required DateTime createdAt,
  }) : season = Value(season),
       year = Value(year),
       createdAt = Value(createdAt);
  static Insertable<SeasonalPlan> custom({
    Expression<int>? id,
    Expression<String>? season,
    Expression<int>? year,
    Expression<int>? confirmedCount,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (season != null) 'season': season,
      if (year != null) 'year': year,
      if (confirmedCount != null) 'confirmed_count': confirmedCount,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  SeasonalPlansCompanion copyWith({
    Value<int>? id,
    Value<String>? season,
    Value<int>? year,
    Value<int>? confirmedCount,
    Value<DateTime>? createdAt,
  }) {
    return SeasonalPlansCompanion(
      id: id ?? this.id,
      season: season ?? this.season,
      year: year ?? this.year,
      confirmedCount: confirmedCount ?? this.confirmedCount,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (season.present) {
      map['season'] = Variable<String>(season.value);
    }
    if (year.present) {
      map['year'] = Variable<int>(year.value);
    }
    if (confirmedCount.present) {
      map['confirmed_count'] = Variable<int>(confirmedCount.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SeasonalPlansCompanion(')
          ..write('id: $id, ')
          ..write('season: $season, ')
          ..write('year: $year, ')
          ..write('confirmedCount: $confirmedCount, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $SavedFiltersTable extends SavedFilters
    with TableInfo<$SavedFiltersTable, SavedFilter> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SavedFiltersTable(this.attachedDatabase, [this._alias]);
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
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 80,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _queryMeta = const VerificationMeta('query');
  @override
  late final GeneratedColumn<String> query = GeneratedColumn<String>(
    'query',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _roomIdMeta = const VerificationMeta('roomId');
  @override
  late final GeneratedColumn<int> roomId = GeneratedColumn<int>(
    'room_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES rooms (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sortKeyMeta = const VerificationMeta(
    'sortKey',
  );
  @override
  late final GeneratedColumn<String> sortKey = GeneratedColumn<String>(
    'sort_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('name'),
  );
  static const VerificationMeta _includeArchivedMeta = const VerificationMeta(
    'includeArchived',
  );
  @override
  late final GeneratedColumn<bool> includeArchived = GeneratedColumn<bool>(
    'include_archived',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("include_archived" IN (0, 1))',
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
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    query,
    roomId,
    category,
    sortKey,
    includeArchived,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'saved_filters';
  @override
  VerificationContext validateIntegrity(
    Insertable<SavedFilter> instance, {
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
    if (data.containsKey('query')) {
      context.handle(
        _queryMeta,
        query.isAcceptableOrUnknown(data['query']!, _queryMeta),
      );
    }
    if (data.containsKey('room_id')) {
      context.handle(
        _roomIdMeta,
        roomId.isAcceptableOrUnknown(data['room_id']!, _roomIdMeta),
      );
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    }
    if (data.containsKey('sort_key')) {
      context.handle(
        _sortKeyMeta,
        sortKey.isAcceptableOrUnknown(data['sort_key']!, _sortKeyMeta),
      );
    }
    if (data.containsKey('include_archived')) {
      context.handle(
        _includeArchivedMeta,
        includeArchived.isAcceptableOrUnknown(
          data['include_archived']!,
          _includeArchivedMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SavedFilter map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SavedFilter(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      query: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}query'],
      )!,
      roomId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}room_id'],
      ),
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      ),
      sortKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sort_key'],
      )!,
      includeArchived: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}include_archived'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $SavedFiltersTable createAlias(String alias) {
    return $SavedFiltersTable(attachedDatabase, alias);
  }
}

class SavedFilter extends DataClass implements Insertable<SavedFilter> {
  final int id;
  final String name;
  final String query;
  final int? roomId;
  final String? category;
  final String sortKey;
  final bool includeArchived;
  final DateTime createdAt;
  const SavedFilter({
    required this.id,
    required this.name,
    required this.query,
    this.roomId,
    this.category,
    required this.sortKey,
    required this.includeArchived,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['query'] = Variable<String>(query);
    if (!nullToAbsent || roomId != null) {
      map['room_id'] = Variable<int>(roomId);
    }
    if (!nullToAbsent || category != null) {
      map['category'] = Variable<String>(category);
    }
    map['sort_key'] = Variable<String>(sortKey);
    map['include_archived'] = Variable<bool>(includeArchived);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  SavedFiltersCompanion toCompanion(bool nullToAbsent) {
    return SavedFiltersCompanion(
      id: Value(id),
      name: Value(name),
      query: Value(query),
      roomId: roomId == null && nullToAbsent
          ? const Value.absent()
          : Value(roomId),
      category: category == null && nullToAbsent
          ? const Value.absent()
          : Value(category),
      sortKey: Value(sortKey),
      includeArchived: Value(includeArchived),
      createdAt: Value(createdAt),
    );
  }

  factory SavedFilter.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SavedFilter(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      query: serializer.fromJson<String>(json['query']),
      roomId: serializer.fromJson<int?>(json['roomId']),
      category: serializer.fromJson<String?>(json['category']),
      sortKey: serializer.fromJson<String>(json['sortKey']),
      includeArchived: serializer.fromJson<bool>(json['includeArchived']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'query': serializer.toJson<String>(query),
      'roomId': serializer.toJson<int?>(roomId),
      'category': serializer.toJson<String?>(category),
      'sortKey': serializer.toJson<String>(sortKey),
      'includeArchived': serializer.toJson<bool>(includeArchived),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  SavedFilter copyWith({
    int? id,
    String? name,
    String? query,
    Value<int?> roomId = const Value.absent(),
    Value<String?> category = const Value.absent(),
    String? sortKey,
    bool? includeArchived,
    DateTime? createdAt,
  }) => SavedFilter(
    id: id ?? this.id,
    name: name ?? this.name,
    query: query ?? this.query,
    roomId: roomId.present ? roomId.value : this.roomId,
    category: category.present ? category.value : this.category,
    sortKey: sortKey ?? this.sortKey,
    includeArchived: includeArchived ?? this.includeArchived,
    createdAt: createdAt ?? this.createdAt,
  );
  SavedFilter copyWithCompanion(SavedFiltersCompanion data) {
    return SavedFilter(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      query: data.query.present ? data.query.value : this.query,
      roomId: data.roomId.present ? data.roomId.value : this.roomId,
      category: data.category.present ? data.category.value : this.category,
      sortKey: data.sortKey.present ? data.sortKey.value : this.sortKey,
      includeArchived: data.includeArchived.present
          ? data.includeArchived.value
          : this.includeArchived,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SavedFilter(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('query: $query, ')
          ..write('roomId: $roomId, ')
          ..write('category: $category, ')
          ..write('sortKey: $sortKey, ')
          ..write('includeArchived: $includeArchived, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    query,
    roomId,
    category,
    sortKey,
    includeArchived,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SavedFilter &&
          other.id == this.id &&
          other.name == this.name &&
          other.query == this.query &&
          other.roomId == this.roomId &&
          other.category == this.category &&
          other.sortKey == this.sortKey &&
          other.includeArchived == this.includeArchived &&
          other.createdAt == this.createdAt);
}

class SavedFiltersCompanion extends UpdateCompanion<SavedFilter> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> query;
  final Value<int?> roomId;
  final Value<String?> category;
  final Value<String> sortKey;
  final Value<bool> includeArchived;
  final Value<DateTime> createdAt;
  const SavedFiltersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.query = const Value.absent(),
    this.roomId = const Value.absent(),
    this.category = const Value.absent(),
    this.sortKey = const Value.absent(),
    this.includeArchived = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  SavedFiltersCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.query = const Value.absent(),
    this.roomId = const Value.absent(),
    this.category = const Value.absent(),
    this.sortKey = const Value.absent(),
    this.includeArchived = const Value.absent(),
    required DateTime createdAt,
  }) : name = Value(name),
       createdAt = Value(createdAt);
  static Insertable<SavedFilter> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? query,
    Expression<int>? roomId,
    Expression<String>? category,
    Expression<String>? sortKey,
    Expression<bool>? includeArchived,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (query != null) 'query': query,
      if (roomId != null) 'room_id': roomId,
      if (category != null) 'category': category,
      if (sortKey != null) 'sort_key': sortKey,
      if (includeArchived != null) 'include_archived': includeArchived,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  SavedFiltersCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? query,
    Value<int?>? roomId,
    Value<String?>? category,
    Value<String>? sortKey,
    Value<bool>? includeArchived,
    Value<DateTime>? createdAt,
  }) {
    return SavedFiltersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      query: query ?? this.query,
      roomId: roomId ?? this.roomId,
      category: category ?? this.category,
      sortKey: sortKey ?? this.sortKey,
      includeArchived: includeArchived ?? this.includeArchived,
      createdAt: createdAt ?? this.createdAt,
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
    if (query.present) {
      map['query'] = Variable<String>(query.value);
    }
    if (roomId.present) {
      map['room_id'] = Variable<int>(roomId.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (sortKey.present) {
      map['sort_key'] = Variable<String>(sortKey.value);
    }
    if (includeArchived.present) {
      map['include_archived'] = Variable<bool>(includeArchived.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SavedFiltersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('query: $query, ')
          ..write('roomId: $roomId, ')
          ..write('category: $category, ')
          ..write('sortKey: $sortKey, ')
          ..write('includeArchived: $includeArchived, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $ItemPhotosTable extends ItemPhotos
    with TableInfo<$ItemPhotosTable, ItemPhoto> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ItemPhotosTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<int> itemId = GeneratedColumn<int>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES home_items (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _photoPathMeta = const VerificationMeta(
    'photoPath',
  );
  @override
  late final GeneratedColumn<String> photoPath = GeneratedColumn<String>(
    'photo_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _captionMeta = const VerificationMeta(
    'caption',
  );
  @override
  late final GeneratedColumn<String> caption = GeneratedColumn<String>(
    'caption',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _takenAtMeta = const VerificationMeta(
    'takenAt',
  );
  @override
  late final GeneratedColumn<DateTime> takenAt = GeneratedColumn<DateTime>(
    'taken_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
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
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    itemId,
    photoPath,
    caption,
    takenAt,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'item_photos';
  @override
  VerificationContext validateIntegrity(
    Insertable<ItemPhoto> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('photo_path')) {
      context.handle(
        _photoPathMeta,
        photoPath.isAcceptableOrUnknown(data['photo_path']!, _photoPathMeta),
      );
    } else if (isInserting) {
      context.missing(_photoPathMeta);
    }
    if (data.containsKey('caption')) {
      context.handle(
        _captionMeta,
        caption.isAcceptableOrUnknown(data['caption']!, _captionMeta),
      );
    }
    if (data.containsKey('taken_at')) {
      context.handle(
        _takenAtMeta,
        takenAt.isAcceptableOrUnknown(data['taken_at']!, _takenAtMeta),
      );
    } else if (isInserting) {
      context.missing(_takenAtMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ItemPhoto map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ItemPhoto(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}item_id'],
      )!,
      photoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_path'],
      )!,
      caption: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}caption'],
      ),
      takenAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}taken_at'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ItemPhotosTable createAlias(String alias) {
    return $ItemPhotosTable(attachedDatabase, alias);
  }
}

class ItemPhoto extends DataClass implements Insertable<ItemPhoto> {
  final int id;
  final int itemId;
  final String photoPath;
  final String? caption;
  final DateTime takenAt;
  final DateTime createdAt;
  const ItemPhoto({
    required this.id,
    required this.itemId,
    required this.photoPath,
    this.caption,
    required this.takenAt,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['item_id'] = Variable<int>(itemId);
    map['photo_path'] = Variable<String>(photoPath);
    if (!nullToAbsent || caption != null) {
      map['caption'] = Variable<String>(caption);
    }
    map['taken_at'] = Variable<DateTime>(takenAt);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ItemPhotosCompanion toCompanion(bool nullToAbsent) {
    return ItemPhotosCompanion(
      id: Value(id),
      itemId: Value(itemId),
      photoPath: Value(photoPath),
      caption: caption == null && nullToAbsent
          ? const Value.absent()
          : Value(caption),
      takenAt: Value(takenAt),
      createdAt: Value(createdAt),
    );
  }

  factory ItemPhoto.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ItemPhoto(
      id: serializer.fromJson<int>(json['id']),
      itemId: serializer.fromJson<int>(json['itemId']),
      photoPath: serializer.fromJson<String>(json['photoPath']),
      caption: serializer.fromJson<String?>(json['caption']),
      takenAt: serializer.fromJson<DateTime>(json['takenAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'itemId': serializer.toJson<int>(itemId),
      'photoPath': serializer.toJson<String>(photoPath),
      'caption': serializer.toJson<String?>(caption),
      'takenAt': serializer.toJson<DateTime>(takenAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ItemPhoto copyWith({
    int? id,
    int? itemId,
    String? photoPath,
    Value<String?> caption = const Value.absent(),
    DateTime? takenAt,
    DateTime? createdAt,
  }) => ItemPhoto(
    id: id ?? this.id,
    itemId: itemId ?? this.itemId,
    photoPath: photoPath ?? this.photoPath,
    caption: caption.present ? caption.value : this.caption,
    takenAt: takenAt ?? this.takenAt,
    createdAt: createdAt ?? this.createdAt,
  );
  ItemPhoto copyWithCompanion(ItemPhotosCompanion data) {
    return ItemPhoto(
      id: data.id.present ? data.id.value : this.id,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      photoPath: data.photoPath.present ? data.photoPath.value : this.photoPath,
      caption: data.caption.present ? data.caption.value : this.caption,
      takenAt: data.takenAt.present ? data.takenAt.value : this.takenAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ItemPhoto(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('photoPath: $photoPath, ')
          ..write('caption: $caption, ')
          ..write('takenAt: $takenAt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, itemId, photoPath, caption, takenAt, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ItemPhoto &&
          other.id == this.id &&
          other.itemId == this.itemId &&
          other.photoPath == this.photoPath &&
          other.caption == this.caption &&
          other.takenAt == this.takenAt &&
          other.createdAt == this.createdAt);
}

class ItemPhotosCompanion extends UpdateCompanion<ItemPhoto> {
  final Value<int> id;
  final Value<int> itemId;
  final Value<String> photoPath;
  final Value<String?> caption;
  final Value<DateTime> takenAt;
  final Value<DateTime> createdAt;
  const ItemPhotosCompanion({
    this.id = const Value.absent(),
    this.itemId = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.caption = const Value.absent(),
    this.takenAt = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ItemPhotosCompanion.insert({
    this.id = const Value.absent(),
    required int itemId,
    required String photoPath,
    this.caption = const Value.absent(),
    required DateTime takenAt,
    required DateTime createdAt,
  }) : itemId = Value(itemId),
       photoPath = Value(photoPath),
       takenAt = Value(takenAt),
       createdAt = Value(createdAt);
  static Insertable<ItemPhoto> custom({
    Expression<int>? id,
    Expression<int>? itemId,
    Expression<String>? photoPath,
    Expression<String>? caption,
    Expression<DateTime>? takenAt,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (itemId != null) 'item_id': itemId,
      if (photoPath != null) 'photo_path': photoPath,
      if (caption != null) 'caption': caption,
      if (takenAt != null) 'taken_at': takenAt,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ItemPhotosCompanion copyWith({
    Value<int>? id,
    Value<int>? itemId,
    Value<String>? photoPath,
    Value<String?>? caption,
    Value<DateTime>? takenAt,
    Value<DateTime>? createdAt,
  }) {
    return ItemPhotosCompanion(
      id: id ?? this.id,
      itemId: itemId ?? this.itemId,
      photoPath: photoPath ?? this.photoPath,
      caption: caption ?? this.caption,
      takenAt: takenAt ?? this.takenAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<int>(itemId.value);
    }
    if (photoPath.present) {
      map['photo_path'] = Variable<String>(photoPath.value);
    }
    if (caption.present) {
      map['caption'] = Variable<String>(caption.value);
    }
    if (takenAt.present) {
      map['taken_at'] = Variable<DateTime>(takenAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ItemPhotosCompanion(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('photoPath: $photoPath, ')
          ..write('caption: $caption, ')
          ..write('takenAt: $takenAt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $BackupSnapshotsTable extends BackupSnapshots
    with TableInfo<$BackupSnapshotsTable, BackupSnapshot> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BackupSnapshotsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _schemaVersionMeta = const VerificationMeta(
    'schemaVersion',
  );
  @override
  late final GeneratedColumn<int> schemaVersion = GeneratedColumn<int>(
    'schema_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recordCountMeta = const VerificationMeta(
    'recordCount',
  );
  @override
  late final GeneratedColumn<int> recordCount = GeneratedColumn<int>(
    'record_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _payloadMeta = const VerificationMeta(
    'payload',
  );
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
    'payload',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    label,
    schemaVersion,
    recordCount,
    payload,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'backup_snapshots';
  @override
  VerificationContext validateIntegrity(
    Insertable<BackupSnapshot> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('schema_version')) {
      context.handle(
        _schemaVersionMeta,
        schemaVersion.isAcceptableOrUnknown(
          data['schema_version']!,
          _schemaVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_schemaVersionMeta);
    }
    if (data.containsKey('record_count')) {
      context.handle(
        _recordCountMeta,
        recordCount.isAcceptableOrUnknown(
          data['record_count']!,
          _recordCountMeta,
        ),
      );
    }
    if (data.containsKey('payload')) {
      context.handle(
        _payloadMeta,
        payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta),
      );
    } else if (isInserting) {
      context.missing(_payloadMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BackupSnapshot map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BackupSnapshot(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      schemaVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}schema_version'],
      )!,
      recordCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}record_count'],
      )!,
      payload: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $BackupSnapshotsTable createAlias(String alias) {
    return $BackupSnapshotsTable(attachedDatabase, alias);
  }
}

class BackupSnapshot extends DataClass implements Insertable<BackupSnapshot> {
  final int id;
  final String label;
  final int schemaVersion;
  final int recordCount;
  final String payload;
  final DateTime createdAt;
  const BackupSnapshot({
    required this.id,
    required this.label,
    required this.schemaVersion,
    required this.recordCount,
    required this.payload,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['label'] = Variable<String>(label);
    map['schema_version'] = Variable<int>(schemaVersion);
    map['record_count'] = Variable<int>(recordCount);
    map['payload'] = Variable<String>(payload);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  BackupSnapshotsCompanion toCompanion(bool nullToAbsent) {
    return BackupSnapshotsCompanion(
      id: Value(id),
      label: Value(label),
      schemaVersion: Value(schemaVersion),
      recordCount: Value(recordCount),
      payload: Value(payload),
      createdAt: Value(createdAt),
    );
  }

  factory BackupSnapshot.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BackupSnapshot(
      id: serializer.fromJson<int>(json['id']),
      label: serializer.fromJson<String>(json['label']),
      schemaVersion: serializer.fromJson<int>(json['schemaVersion']),
      recordCount: serializer.fromJson<int>(json['recordCount']),
      payload: serializer.fromJson<String>(json['payload']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'label': serializer.toJson<String>(label),
      'schemaVersion': serializer.toJson<int>(schemaVersion),
      'recordCount': serializer.toJson<int>(recordCount),
      'payload': serializer.toJson<String>(payload),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  BackupSnapshot copyWith({
    int? id,
    String? label,
    int? schemaVersion,
    int? recordCount,
    String? payload,
    DateTime? createdAt,
  }) => BackupSnapshot(
    id: id ?? this.id,
    label: label ?? this.label,
    schemaVersion: schemaVersion ?? this.schemaVersion,
    recordCount: recordCount ?? this.recordCount,
    payload: payload ?? this.payload,
    createdAt: createdAt ?? this.createdAt,
  );
  BackupSnapshot copyWithCompanion(BackupSnapshotsCompanion data) {
    return BackupSnapshot(
      id: data.id.present ? data.id.value : this.id,
      label: data.label.present ? data.label.value : this.label,
      schemaVersion: data.schemaVersion.present
          ? data.schemaVersion.value
          : this.schemaVersion,
      recordCount: data.recordCount.present
          ? data.recordCount.value
          : this.recordCount,
      payload: data.payload.present ? data.payload.value : this.payload,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BackupSnapshot(')
          ..write('id: $id, ')
          ..write('label: $label, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('recordCount: $recordCount, ')
          ..write('payload: $payload, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, label, schemaVersion, recordCount, payload, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BackupSnapshot &&
          other.id == this.id &&
          other.label == this.label &&
          other.schemaVersion == this.schemaVersion &&
          other.recordCount == this.recordCount &&
          other.payload == this.payload &&
          other.createdAt == this.createdAt);
}

class BackupSnapshotsCompanion extends UpdateCompanion<BackupSnapshot> {
  final Value<int> id;
  final Value<String> label;
  final Value<int> schemaVersion;
  final Value<int> recordCount;
  final Value<String> payload;
  final Value<DateTime> createdAt;
  const BackupSnapshotsCompanion({
    this.id = const Value.absent(),
    this.label = const Value.absent(),
    this.schemaVersion = const Value.absent(),
    this.recordCount = const Value.absent(),
    this.payload = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  BackupSnapshotsCompanion.insert({
    this.id = const Value.absent(),
    required String label,
    required int schemaVersion,
    this.recordCount = const Value.absent(),
    required String payload,
    required DateTime createdAt,
  }) : label = Value(label),
       schemaVersion = Value(schemaVersion),
       payload = Value(payload),
       createdAt = Value(createdAt);
  static Insertable<BackupSnapshot> custom({
    Expression<int>? id,
    Expression<String>? label,
    Expression<int>? schemaVersion,
    Expression<int>? recordCount,
    Expression<String>? payload,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (label != null) 'label': label,
      if (schemaVersion != null) 'schema_version': schemaVersion,
      if (recordCount != null) 'record_count': recordCount,
      if (payload != null) 'payload': payload,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  BackupSnapshotsCompanion copyWith({
    Value<int>? id,
    Value<String>? label,
    Value<int>? schemaVersion,
    Value<int>? recordCount,
    Value<String>? payload,
    Value<DateTime>? createdAt,
  }) {
    return BackupSnapshotsCompanion(
      id: id ?? this.id,
      label: label ?? this.label,
      schemaVersion: schemaVersion ?? this.schemaVersion,
      recordCount: recordCount ?? this.recordCount,
      payload: payload ?? this.payload,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (schemaVersion.present) {
      map['schema_version'] = Variable<int>(schemaVersion.value);
    }
    if (recordCount.present) {
      map['record_count'] = Variable<int>(recordCount.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BackupSnapshotsCompanion(')
          ..write('id: $id, ')
          ..write('label: $label, ')
          ..write('schemaVersion: $schemaVersion, ')
          ..write('recordCount: $recordCount, ')
          ..write('payload: $payload, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$HomeKeepDatabase extends GeneratedDatabase {
  _$HomeKeepDatabase(QueryExecutor e) : super(e);
  $HomeKeepDatabaseManager get managers => $HomeKeepDatabaseManager(this);
  late final $RoomsTable rooms = $RoomsTable(this);
  late final $HomeItemsTable homeItems = $HomeItemsTable(this);
  late final $MaintenanceTasksTable maintenanceTasks = $MaintenanceTasksTable(
    this,
  );
  late final $ServiceLogsTable serviceLogs = $ServiceLogsTable(this);
  late final $ItemDocumentsTable itemDocuments = $ItemDocumentsTable(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  late final $BudgetsTable budgets = $BudgetsTable(this);
  late final $MeterReadingsTable meterReadings = $MeterReadingsTable(this);
  late final $ConsumablesTable consumables = $ConsumablesTable(this);
  late final $ContractorsTable contractors = $ContractorsTable(this);
  late final $ContractorVisitsTable contractorVisits = $ContractorVisitsTable(
    this,
  );
  late final $WarrantyClaimsTable warrantyClaims = $WarrantyClaimsTable(this);
  late final $SafetyChecksTable safetyChecks = $SafetyChecksTable(this);
  late final $ExpiringDocumentsTable expiringDocuments =
      $ExpiringDocumentsTable(this);
  late final $ProjectsTable projects = $ProjectsTable(this);
  late final $ProjectTasksTable projectTasks = $ProjectTasksTable(this);
  late final $InspectionsTable inspections = $InspectionsTable(this);
  late final $SeasonalPlansTable seasonalPlans = $SeasonalPlansTable(this);
  late final $SavedFiltersTable savedFilters = $SavedFiltersTable(this);
  late final $ItemPhotosTable itemPhotos = $ItemPhotosTable(this);
  late final $BackupSnapshotsTable backupSnapshots = $BackupSnapshotsTable(
    this,
  );
  late final Index idxRoomsName = Index(
    'idx_rooms_name',
    'CREATE INDEX idx_rooms_name ON rooms (name)',
  );
  late final Index idxItemsRoomId = Index(
    'idx_items_room_id',
    'CREATE INDEX idx_items_room_id ON home_items (room_id)',
  );
  late final Index idxItemsCategory = Index(
    'idx_items_category',
    'CREATE INDEX idx_items_category ON home_items (category)',
  );
  late final Index idxItemsArchived = Index(
    'idx_items_archived',
    'CREATE INDEX idx_items_archived ON home_items (is_archived)',
  );
  late final Index idxItemsName = Index(
    'idx_items_name',
    'CREATE INDEX idx_items_name ON home_items (name)',
  );
  late final Index idxItemsWarrantyExpiry = Index(
    'idx_items_warranty_expiry',
    'CREATE INDEX idx_items_warranty_expiry ON home_items (warranty_expiry_date)',
  );
  late final Index idxTasksItemId = Index(
    'idx_tasks_item_id',
    'CREATE INDEX idx_tasks_item_id ON maintenance_tasks (item_id)',
  );
  late final Index idxTasksRoomId = Index(
    'idx_tasks_room_id',
    'CREATE INDEX idx_tasks_room_id ON maintenance_tasks (room_id)',
  );
  late final Index idxTasksNextDue = Index(
    'idx_tasks_next_due',
    'CREATE INDEX idx_tasks_next_due ON maintenance_tasks (next_due_at)',
  );
  late final Index idxServiceLogsItemId = Index(
    'idx_service_logs_item_id',
    'CREATE INDEX idx_service_logs_item_id ON service_logs (item_id)',
  );
  late final Index idxServiceLogsTaskId = Index(
    'idx_service_logs_task_id',
    'CREATE INDEX idx_service_logs_task_id ON service_logs (task_id)',
  );
  late final Index idxServiceLogsRoomId = Index(
    'idx_service_logs_room_id',
    'CREATE INDEX idx_service_logs_room_id ON service_logs (room_id)',
  );
  late final Index idxServiceLogsPerformedAt = Index(
    'idx_service_logs_performed_at',
    'CREATE INDEX idx_service_logs_performed_at ON service_logs (performed_at)',
  );
  late final Index idxServiceLogsType = Index(
    'idx_service_logs_type',
    'CREATE INDEX idx_service_logs_type ON service_logs (service_type)',
  );
  late final Index idxDocumentsItemId = Index(
    'idx_documents_item_id',
    'CREATE INDEX idx_documents_item_id ON item_documents (item_id)',
  );
  late final Index idxDocumentsType = Index(
    'idx_documents_type',
    'CREATE INDEX idx_documents_type ON item_documents (doc_type)',
  );
  late final Index idxDocumentsDate = Index(
    'idx_documents_date',
    'CREATE INDEX idx_documents_date ON item_documents (date)',
  );
  late final Index idxBudgetsRoomId = Index(
    'idx_budgets_room_id',
    'CREATE INDEX idx_budgets_room_id ON budgets (room_id)',
  );
  late final Index idxBudgetsScope = Index(
    'idx_budgets_scope',
    'CREATE INDEX idx_budgets_scope ON budgets (scope)',
  );
  late final Index idxMeterReadingsType = Index(
    'idx_meter_readings_type',
    'CREATE INDEX idx_meter_readings_type ON meter_readings (meter_type)',
  );
  late final Index idxMeterReadingsReadAt = Index(
    'idx_meter_readings_read_at',
    'CREATE INDEX idx_meter_readings_read_at ON meter_readings (read_at)',
  );
  late final Index idxConsumablesRoomId = Index(
    'idx_consumables_room_id',
    'CREATE INDEX idx_consumables_room_id ON consumables (room_id)',
  );
  late final Index idxConsumablesName = Index(
    'idx_consumables_name',
    'CREATE INDEX idx_consumables_name ON consumables (name)',
  );
  late final Index idxContractorsName = Index(
    'idx_contractors_name',
    'CREATE INDEX idx_contractors_name ON contractors (name)',
  );
  late final Index idxContractorsTrade = Index(
    'idx_contractors_trade',
    'CREATE INDEX idx_contractors_trade ON contractors (trade)',
  );
  late final Index idxContractorVisitsContractor = Index(
    'idx_contractor_visits_contractor',
    'CREATE INDEX idx_contractor_visits_contractor ON contractor_visits (contractor_id)',
  );
  late final Index idxContractorVisitsVisitedAt = Index(
    'idx_contractor_visits_visited_at',
    'CREATE INDEX idx_contractor_visits_visited_at ON contractor_visits (visited_at)',
  );
  late final Index idxWarrantyClaimsItem = Index(
    'idx_warranty_claims_item',
    'CREATE INDEX idx_warranty_claims_item ON warranty_claims (item_id)',
  );
  late final Index idxWarrantyClaimsStatus = Index(
    'idx_warranty_claims_status',
    'CREATE INDEX idx_warranty_claims_status ON warranty_claims (status)',
  );
  late final Index idxSafetyChecksRoom = Index(
    'idx_safety_checks_room',
    'CREATE INDEX idx_safety_checks_room ON safety_checks (room_id)',
  );
  late final Index idxSafetyChecksType = Index(
    'idx_safety_checks_type',
    'CREATE INDEX idx_safety_checks_type ON safety_checks (safety_type)',
  );
  late final Index idxExpiringDocumentsExpires = Index(
    'idx_expiring_documents_expires',
    'CREATE INDEX idx_expiring_documents_expires ON expiring_documents (expires_at)',
  );
  late final Index idxProjectsStatus = Index(
    'idx_projects_status',
    'CREATE INDEX idx_projects_status ON projects (status)',
  );
  late final Index idxProjectsRoom = Index(
    'idx_projects_room',
    'CREATE INDEX idx_projects_room ON projects (room_id)',
  );
  late final Index idxProjectTasksProject = Index(
    'idx_project_tasks_project',
    'CREATE INDEX idx_project_tasks_project ON project_tasks (project_id)',
  );
  late final Index idxInspectionsRoom = Index(
    'idx_inspections_room',
    'CREATE INDEX idx_inspections_room ON inspections (room_id)',
  );
  late final Index idxInspectionsAt = Index(
    'idx_inspections_at',
    'CREATE INDEX idx_inspections_at ON inspections (inspected_at)',
  );
  late final Index idxItemPhotosItem = Index(
    'idx_item_photos_item',
    'CREATE INDEX idx_item_photos_item ON item_photos (item_id)',
  );
  late final Index idxItemPhotosTakenAt = Index(
    'idx_item_photos_taken_at',
    'CREATE INDEX idx_item_photos_taken_at ON item_photos (taken_at)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    rooms,
    homeItems,
    maintenanceTasks,
    serviceLogs,
    itemDocuments,
    appSettings,
    budgets,
    meterReadings,
    consumables,
    contractors,
    contractorVisits,
    warrantyClaims,
    safetyChecks,
    expiringDocuments,
    projects,
    projectTasks,
    inspections,
    seasonalPlans,
    savedFilters,
    itemPhotos,
    backupSnapshots,
    idxRoomsName,
    idxItemsRoomId,
    idxItemsCategory,
    idxItemsArchived,
    idxItemsName,
    idxItemsWarrantyExpiry,
    idxTasksItemId,
    idxTasksRoomId,
    idxTasksNextDue,
    idxServiceLogsItemId,
    idxServiceLogsTaskId,
    idxServiceLogsRoomId,
    idxServiceLogsPerformedAt,
    idxServiceLogsType,
    idxDocumentsItemId,
    idxDocumentsType,
    idxDocumentsDate,
    idxBudgetsRoomId,
    idxBudgetsScope,
    idxMeterReadingsType,
    idxMeterReadingsReadAt,
    idxConsumablesRoomId,
    idxConsumablesName,
    idxContractorsName,
    idxContractorsTrade,
    idxContractorVisitsContractor,
    idxContractorVisitsVisitedAt,
    idxWarrantyClaimsItem,
    idxWarrantyClaimsStatus,
    idxSafetyChecksRoom,
    idxSafetyChecksType,
    idxExpiringDocumentsExpires,
    idxProjectsStatus,
    idxProjectsRoom,
    idxProjectTasksProject,
    idxInspectionsRoom,
    idxInspectionsAt,
    idxItemPhotosItem,
    idxItemPhotosTakenAt,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'rooms',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('home_items', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'home_items',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('maintenance_tasks', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'rooms',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('maintenance_tasks', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'home_items',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('service_logs', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'maintenance_tasks',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('service_logs', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'rooms',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('service_logs', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'home_items',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('item_documents', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'rooms',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('budgets', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'rooms',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('consumables', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'contractors',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('contractor_visits', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'home_items',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('contractor_visits', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'rooms',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('contractor_visits', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'home_items',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('warranty_claims', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'rooms',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('safety_checks', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'home_items',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('safety_checks', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'home_items',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('expiring_documents', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'rooms',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('projects', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'projects',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('project_tasks', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'rooms',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('inspections', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'rooms',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('saved_filters', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'home_items',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('item_photos', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$RoomsTableCreateCompanionBuilder = RoomsCompanion Function({
  Value<int> id,
  required String name,
  Value<String> iconKey,
  Value<String?> notes,
  required DateTime createdAt,
  required DateTime updatedAt,
});
typedef $$RoomsTableUpdateCompanionBuilder = RoomsCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String> iconKey,
  Value<String?> notes,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});

final class $$RoomsTableReferences
    extends BaseReferences<_$HomeKeepDatabase, $RoomsTable, Room> {
  $$RoomsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$HomeItemsTable, List<HomeItem>>
  _homeItemsRefsTable(_$HomeKeepDatabase db) => MultiTypedResultKey.fromTable(
    db.homeItems,
    aliasName: 'rooms__id__home_items__room_id',
  );

  $$HomeItemsTableProcessedTableManager get homeItemsRefs {
    final manager = $$HomeItemsTableTableManager(
      $_db,
      $_db.homeItems,
    ).filter((f) => f.roomId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_homeItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MaintenanceTasksTable, List<MaintenanceTask>>
  _maintenanceTasksRefsTable(_$HomeKeepDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.maintenanceTasks,
        aliasName: 'rooms__id__maintenance_tasks__room_id',
      );

  $$MaintenanceTasksTableProcessedTableManager get maintenanceTasksRefs {
    final manager = $$MaintenanceTasksTableTableManager(
      $_db,
      $_db.maintenanceTasks,
    ).filter((f) => f.roomId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _maintenanceTasksRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ServiceLogsTable, List<ServiceLog>>
  _serviceLogsRefsTable(_$HomeKeepDatabase db) => MultiTypedResultKey.fromTable(
    db.serviceLogs,
    aliasName: 'rooms__id__service_logs__room_id',
  );

  $$ServiceLogsTableProcessedTableManager get serviceLogsRefs {
    final manager = $$ServiceLogsTableTableManager(
      $_db,
      $_db.serviceLogs,
    ).filter((f) => f.roomId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_serviceLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$BudgetsTable, List<Budget>> _budgetsRefsTable(
    _$HomeKeepDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.budgets,
    aliasName: 'rooms__id__budgets__room_id',
  );

  $$BudgetsTableProcessedTableManager get budgetsRefs {
    final manager = $$BudgetsTableTableManager(
      $_db,
      $_db.budgets,
    ).filter((f) => f.roomId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_budgetsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ConsumablesTable, List<Consumable>>
  _consumablesRefsTable(_$HomeKeepDatabase db) => MultiTypedResultKey.fromTable(
    db.consumables,
    aliasName: 'rooms__id__consumables__room_id',
  );

  $$ConsumablesTableProcessedTableManager get consumablesRefs {
    final manager = $$ConsumablesTableTableManager(
      $_db,
      $_db.consumables,
    ).filter((f) => f.roomId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_consumablesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ContractorVisitsTable, List<ContractorVisit>>
  _contractorVisitsRefsTable(_$HomeKeepDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.contractorVisits,
        aliasName: 'rooms__id__contractor_visits__room_id',
      );

  $$ContractorVisitsTableProcessedTableManager get contractorVisitsRefs {
    final manager = $$ContractorVisitsTableTableManager(
      $_db,
      $_db.contractorVisits,
    ).filter((f) => f.roomId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _contractorVisitsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SafetyChecksTable, List<SafetyCheck>>
  _safetyChecksRefsTable(_$HomeKeepDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.safetyChecks,
        aliasName: 'rooms__id__safety_checks__room_id',
      );

  $$SafetyChecksTableProcessedTableManager get safetyChecksRefs {
    final manager = $$SafetyChecksTableTableManager(
      $_db,
      $_db.safetyChecks,
    ).filter((f) => f.roomId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_safetyChecksRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ProjectsTable, List<Project>> _projectsRefsTable(
    _$HomeKeepDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.projects,
    aliasName: 'rooms__id__projects__room_id',
  );

  $$ProjectsTableProcessedTableManager get projectsRefs {
    final manager = $$ProjectsTableTableManager(
      $_db,
      $_db.projects,
    ).filter((f) => f.roomId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_projectsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$InspectionsTable, List<Inspection>>
  _inspectionsRefsTable(_$HomeKeepDatabase db) => MultiTypedResultKey.fromTable(
    db.inspections,
    aliasName: 'rooms__id__inspections__room_id',
  );

  $$InspectionsTableProcessedTableManager get inspectionsRefs {
    final manager = $$InspectionsTableTableManager(
      $_db,
      $_db.inspections,
    ).filter((f) => f.roomId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_inspectionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SavedFiltersTable, List<SavedFilter>>
  _savedFiltersRefsTable(_$HomeKeepDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.savedFilters,
        aliasName: 'rooms__id__saved_filters__room_id',
      );

  $$SavedFiltersTableProcessedTableManager get savedFiltersRefs {
    final manager = $$SavedFiltersTableTableManager(
      $_db,
      $_db.savedFilters,
    ).filter((f) => f.roomId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_savedFiltersRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$RoomsTableFilterComposer
    extends Composer<_$HomeKeepDatabase, $RoomsTable> {
  $$RoomsTableFilterComposer({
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

  ColumnFilters<String> get iconKey => $composableBuilder(
    column: $table.iconKey,
    builder: (column) => ColumnFilters(column),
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

  Expression<bool> homeItemsRefs(
    Expression<bool> Function($$HomeItemsTableFilterComposer f) f,
  ) {
    final $$HomeItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.homeItems,
      getReferencedColumn: (t) => t.roomId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HomeItemsTableFilterComposer(
            $db: $db,
            $table: $db.homeItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> maintenanceTasksRefs(
    Expression<bool> Function($$MaintenanceTasksTableFilterComposer f) f,
  ) {
    final $$MaintenanceTasksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.maintenanceTasks,
      getReferencedColumn: (t) => t.roomId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaintenanceTasksTableFilterComposer(
            $db: $db,
            $table: $db.maintenanceTasks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> serviceLogsRefs(
    Expression<bool> Function($$ServiceLogsTableFilterComposer f) f,
  ) {
    final $$ServiceLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.serviceLogs,
      getReferencedColumn: (t) => t.roomId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiceLogsTableFilterComposer(
            $db: $db,
            $table: $db.serviceLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> budgetsRefs(
    Expression<bool> Function($$BudgetsTableFilterComposer f) f,
  ) {
    final $$BudgetsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.budgets,
      getReferencedColumn: (t) => t.roomId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BudgetsTableFilterComposer(
            $db: $db,
            $table: $db.budgets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> consumablesRefs(
    Expression<bool> Function($$ConsumablesTableFilterComposer f) f,
  ) {
    final $$ConsumablesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.consumables,
      getReferencedColumn: (t) => t.roomId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ConsumablesTableFilterComposer(
            $db: $db,
            $table: $db.consumables,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> contractorVisitsRefs(
    Expression<bool> Function($$ContractorVisitsTableFilterComposer f) f,
  ) {
    final $$ContractorVisitsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.contractorVisits,
      getReferencedColumn: (t) => t.roomId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ContractorVisitsTableFilterComposer(
            $db: $db,
            $table: $db.contractorVisits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> safetyChecksRefs(
    Expression<bool> Function($$SafetyChecksTableFilterComposer f) f,
  ) {
    final $$SafetyChecksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.safetyChecks,
      getReferencedColumn: (t) => t.roomId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SafetyChecksTableFilterComposer(
            $db: $db,
            $table: $db.safetyChecks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> projectsRefs(
    Expression<bool> Function($$ProjectsTableFilterComposer f) f,
  ) {
    final $$ProjectsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.roomId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableFilterComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> inspectionsRefs(
    Expression<bool> Function($$InspectionsTableFilterComposer f) f,
  ) {
    final $$InspectionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.inspections,
      getReferencedColumn: (t) => t.roomId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionsTableFilterComposer(
            $db: $db,
            $table: $db.inspections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> savedFiltersRefs(
    Expression<bool> Function($$SavedFiltersTableFilterComposer f) f,
  ) {
    final $$SavedFiltersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.savedFilters,
      getReferencedColumn: (t) => t.roomId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SavedFiltersTableFilterComposer(
            $db: $db,
            $table: $db.savedFilters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RoomsTableOrderingComposer
    extends Composer<_$HomeKeepDatabase, $RoomsTable> {
  $$RoomsTableOrderingComposer({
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

  ColumnOrderings<String> get iconKey => $composableBuilder(
    column: $table.iconKey,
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

class $$RoomsTableAnnotationComposer
    extends Composer<_$HomeKeepDatabase, $RoomsTable> {
  $$RoomsTableAnnotationComposer({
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

  GeneratedColumn<String> get iconKey =>
      $composableBuilder(column: $table.iconKey, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> homeItemsRefs<T extends Object>(
    Expression<T> Function($$HomeItemsTableAnnotationComposer a) f,
  ) {
    final $$HomeItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.homeItems,
      getReferencedColumn: (t) => t.roomId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HomeItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.homeItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> maintenanceTasksRefs<T extends Object>(
    Expression<T> Function($$MaintenanceTasksTableAnnotationComposer a) f,
  ) {
    final $$MaintenanceTasksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.maintenanceTasks,
      getReferencedColumn: (t) => t.roomId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaintenanceTasksTableAnnotationComposer(
            $db: $db,
            $table: $db.maintenanceTasks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> serviceLogsRefs<T extends Object>(
    Expression<T> Function($$ServiceLogsTableAnnotationComposer a) f,
  ) {
    final $$ServiceLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.serviceLogs,
      getReferencedColumn: (t) => t.roomId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiceLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.serviceLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> budgetsRefs<T extends Object>(
    Expression<T> Function($$BudgetsTableAnnotationComposer a) f,
  ) {
    final $$BudgetsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.budgets,
      getReferencedColumn: (t) => t.roomId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BudgetsTableAnnotationComposer(
            $db: $db,
            $table: $db.budgets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> consumablesRefs<T extends Object>(
    Expression<T> Function($$ConsumablesTableAnnotationComposer a) f,
  ) {
    final $$ConsumablesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.consumables,
      getReferencedColumn: (t) => t.roomId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ConsumablesTableAnnotationComposer(
            $db: $db,
            $table: $db.consumables,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> contractorVisitsRefs<T extends Object>(
    Expression<T> Function($$ContractorVisitsTableAnnotationComposer a) f,
  ) {
    final $$ContractorVisitsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.contractorVisits,
      getReferencedColumn: (t) => t.roomId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ContractorVisitsTableAnnotationComposer(
            $db: $db,
            $table: $db.contractorVisits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> safetyChecksRefs<T extends Object>(
    Expression<T> Function($$SafetyChecksTableAnnotationComposer a) f,
  ) {
    final $$SafetyChecksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.safetyChecks,
      getReferencedColumn: (t) => t.roomId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SafetyChecksTableAnnotationComposer(
            $db: $db,
            $table: $db.safetyChecks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> projectsRefs<T extends Object>(
    Expression<T> Function($$ProjectsTableAnnotationComposer a) f,
  ) {
    final $$ProjectsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.roomId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableAnnotationComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> inspectionsRefs<T extends Object>(
    Expression<T> Function($$InspectionsTableAnnotationComposer a) f,
  ) {
    final $$InspectionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.inspections,
      getReferencedColumn: (t) => t.roomId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InspectionsTableAnnotationComposer(
            $db: $db,
            $table: $db.inspections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> savedFiltersRefs<T extends Object>(
    Expression<T> Function($$SavedFiltersTableAnnotationComposer a) f,
  ) {
    final $$SavedFiltersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.savedFilters,
      getReferencedColumn: (t) => t.roomId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SavedFiltersTableAnnotationComposer(
            $db: $db,
            $table: $db.savedFilters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RoomsTableTableManager
    extends
        RootTableManager<
          _$HomeKeepDatabase,
          $RoomsTable,
          Room,
          $$RoomsTableFilterComposer,
          $$RoomsTableOrderingComposer,
          $$RoomsTableAnnotationComposer,
          $$RoomsTableCreateCompanionBuilder,
          $$RoomsTableUpdateCompanionBuilder,
          (Room, $$RoomsTableReferences),
          Room,
          PrefetchHooks Function({
            bool homeItemsRefs,
            bool maintenanceTasksRefs,
            bool serviceLogsRefs,
            bool budgetsRefs,
            bool consumablesRefs,
            bool contractorVisitsRefs,
            bool safetyChecksRefs,
            bool projectsRefs,
            bool inspectionsRefs,
            bool savedFiltersRefs,
          })
        > {
  $$RoomsTableTableManager(_$HomeKeepDatabase db, $RoomsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RoomsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RoomsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RoomsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> iconKey = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => RoomsCompanion(
                id: id,
                name: name,
                iconKey: iconKey,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String> iconKey = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => RoomsCompanion.insert(
                id: id,
                name: name,
                iconKey: iconKey,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RoomsTable, Room>(table),
                  $$RoomsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                homeItemsRefs = false,
                maintenanceTasksRefs = false,
                serviceLogsRefs = false,
                budgetsRefs = false,
                consumablesRefs = false,
                contractorVisitsRefs = false,
                safetyChecksRefs = false,
                projectsRefs = false,
                inspectionsRefs = false,
                savedFiltersRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (homeItemsRefs) db.homeItems,
                    if (maintenanceTasksRefs) db.maintenanceTasks,
                    if (serviceLogsRefs) db.serviceLogs,
                    if (budgetsRefs) db.budgets,
                    if (consumablesRefs) db.consumables,
                    if (contractorVisitsRefs) db.contractorVisits,
                    if (safetyChecksRefs) db.safetyChecks,
                    if (projectsRefs) db.projects,
                    if (inspectionsRefs) db.inspections,
                    if (savedFiltersRefs) db.savedFilters,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (homeItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          Room,
                          $RoomsTable,
                          HomeItem,
                          $HomeItemsTable
                        >(
                          currentTable: table,
                          referencedTable: $$RoomsTableReferences
                              ._homeItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RoomsTableReferences(
                                db,
                                table,
                                p0,
                              ).homeItemsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'room_id',
                          typedResults: items,
                        ),
                      if (maintenanceTasksRefs)
                        await $_getPrefetchedDataByColumns<
                          Room,
                          $RoomsTable,
                          MaintenanceTask,
                          $MaintenanceTasksTable
                        >(
                          currentTable: table,
                          referencedTable: $$RoomsTableReferences
                              ._maintenanceTasksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RoomsTableReferences(
                                db,
                                table,
                                p0,
                              ).maintenanceTasksRefs,
                          currentColumn: 'id',
                          referencedColumn: 'room_id',
                          typedResults: items,
                        ),
                      if (serviceLogsRefs)
                        await $_getPrefetchedDataByColumns<
                          Room,
                          $RoomsTable,
                          ServiceLog,
                          $ServiceLogsTable
                        >(
                          currentTable: table,
                          referencedTable: $$RoomsTableReferences
                              ._serviceLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RoomsTableReferences(
                                db,
                                table,
                                p0,
                              ).serviceLogsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'room_id',
                          typedResults: items,
                        ),
                      if (budgetsRefs)
                        await $_getPrefetchedDataByColumns<
                          Room,
                          $RoomsTable,
                          Budget,
                          $BudgetsTable
                        >(
                          currentTable: table,
                          referencedTable: $$RoomsTableReferences
                              ._budgetsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RoomsTableReferences(db, table, p0).budgetsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'room_id',
                          typedResults: items,
                        ),
                      if (consumablesRefs)
                        await $_getPrefetchedDataByColumns<
                          Room,
                          $RoomsTable,
                          Consumable,
                          $ConsumablesTable
                        >(
                          currentTable: table,
                          referencedTable: $$RoomsTableReferences
                              ._consumablesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RoomsTableReferences(
                                db,
                                table,
                                p0,
                              ).consumablesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'room_id',
                          typedResults: items,
                        ),
                      if (contractorVisitsRefs)
                        await $_getPrefetchedDataByColumns<
                          Room,
                          $RoomsTable,
                          ContractorVisit,
                          $ContractorVisitsTable
                        >(
                          currentTable: table,
                          referencedTable: $$RoomsTableReferences
                              ._contractorVisitsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RoomsTableReferences(
                                db,
                                table,
                                p0,
                              ).contractorVisitsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'room_id',
                          typedResults: items,
                        ),
                      if (safetyChecksRefs)
                        await $_getPrefetchedDataByColumns<
                          Room,
                          $RoomsTable,
                          SafetyCheck,
                          $SafetyChecksTable
                        >(
                          currentTable: table,
                          referencedTable: $$RoomsTableReferences
                              ._safetyChecksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RoomsTableReferences(
                                db,
                                table,
                                p0,
                              ).safetyChecksRefs,
                          currentColumn: 'id',
                          referencedColumn: 'room_id',
                          typedResults: items,
                        ),
                      if (projectsRefs)
                        await $_getPrefetchedDataByColumns<
                          Room,
                          $RoomsTable,
                          Project,
                          $ProjectsTable
                        >(
                          currentTable: table,
                          referencedTable: $$RoomsTableReferences
                              ._projectsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RoomsTableReferences(
                                db,
                                table,
                                p0,
                              ).projectsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'room_id',
                          typedResults: items,
                        ),
                      if (inspectionsRefs)
                        await $_getPrefetchedDataByColumns<
                          Room,
                          $RoomsTable,
                          Inspection,
                          $InspectionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$RoomsTableReferences
                              ._inspectionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RoomsTableReferences(
                                db,
                                table,
                                p0,
                              ).inspectionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'room_id',
                          typedResults: items,
                        ),
                      if (savedFiltersRefs)
                        await $_getPrefetchedDataByColumns<
                          Room,
                          $RoomsTable,
                          SavedFilter,
                          $SavedFiltersTable
                        >(
                          currentTable: table,
                          referencedTable: $$RoomsTableReferences
                              ._savedFiltersRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RoomsTableReferences(
                                db,
                                table,
                                p0,
                              ).savedFiltersRefs,
                          currentColumn: 'id',
                          referencedColumn: 'room_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$RoomsTableProcessedTableManager =
    ProcessedTableManager<
      _$HomeKeepDatabase,
      $RoomsTable,
      Room,
      $$RoomsTableFilterComposer,
      $$RoomsTableOrderingComposer,
      $$RoomsTableAnnotationComposer,
      $$RoomsTableCreateCompanionBuilder,
      $$RoomsTableUpdateCompanionBuilder,
      (Room, $$RoomsTableReferences),
      Room,
      PrefetchHooks Function({
        bool homeItemsRefs,
        bool maintenanceTasksRefs,
        bool serviceLogsRefs,
        bool budgetsRefs,
        bool consumablesRefs,
        bool contractorVisitsRefs,
        bool safetyChecksRefs,
        bool projectsRefs,
        bool inspectionsRefs,
        bool savedFiltersRefs,
      })
    >;
typedef $$HomeItemsTableCreateCompanionBuilder = HomeItemsCompanion Function({
  Value<int> id,
  required String name,
  Value<int?> roomId,
  required String category,
  Value<String?> brand,
  Value<String?> model,
  Value<String?> serialNumber,
  Value<DateTime?> purchaseDate,
  Value<double?> purchasePrice,
  Value<DateTime?> warrantyExpiryDate,
  Value<String?> photoPath,
  Value<String?> notes,
  Value<bool> isArchived,
  required DateTime createdAt,
  required DateTime updatedAt,
});
typedef $$HomeItemsTableUpdateCompanionBuilder = HomeItemsCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<int?> roomId,
  Value<String> category,
  Value<String?> brand,
  Value<String?> model,
  Value<String?> serialNumber,
  Value<DateTime?> purchaseDate,
  Value<double?> purchasePrice,
  Value<DateTime?> warrantyExpiryDate,
  Value<String?> photoPath,
  Value<String?> notes,
  Value<bool> isArchived,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});

final class $$HomeItemsTableReferences
    extends BaseReferences<_$HomeKeepDatabase, $HomeItemsTable, HomeItem> {
  $$HomeItemsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $RoomsTable _roomIdTable(_$HomeKeepDatabase db) =>
      db.rooms.createAlias('home_items__room_id__rooms__id');

  $$RoomsTableProcessedTableManager? get roomId {
    final $_column = $_itemColumn<int>('room_id');
    if ($_column == null) return null;
    final manager = $$RoomsTableTableManager(
      $_db,
      $_db.rooms,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_roomIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$MaintenanceTasksTable, List<MaintenanceTask>>
  _maintenanceTasksRefsTable(_$HomeKeepDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.maintenanceTasks,
        aliasName: 'home_items__id__maintenance_tasks__item_id',
      );

  $$MaintenanceTasksTableProcessedTableManager get maintenanceTasksRefs {
    final manager = $$MaintenanceTasksTableTableManager(
      $_db,
      $_db.maintenanceTasks,
    ).filter((f) => f.itemId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _maintenanceTasksRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ServiceLogsTable, List<ServiceLog>>
  _serviceLogsRefsTable(_$HomeKeepDatabase db) => MultiTypedResultKey.fromTable(
    db.serviceLogs,
    aliasName: 'home_items__id__service_logs__item_id',
  );

  $$ServiceLogsTableProcessedTableManager get serviceLogsRefs {
    final manager = $$ServiceLogsTableTableManager(
      $_db,
      $_db.serviceLogs,
    ).filter((f) => f.itemId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_serviceLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ItemDocumentsTable, List<ItemDocument>>
  _itemDocumentsRefsTable(_$HomeKeepDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.itemDocuments,
        aliasName: 'home_items__id__item_documents__item_id',
      );

  $$ItemDocumentsTableProcessedTableManager get itemDocumentsRefs {
    final manager = $$ItemDocumentsTableTableManager(
      $_db,
      $_db.itemDocuments,
    ).filter((f) => f.itemId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_itemDocumentsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ContractorVisitsTable, List<ContractorVisit>>
  _contractorVisitsRefsTable(_$HomeKeepDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.contractorVisits,
        aliasName: 'home_items__id__contractor_visits__item_id',
      );

  $$ContractorVisitsTableProcessedTableManager get contractorVisitsRefs {
    final manager = $$ContractorVisitsTableTableManager(
      $_db,
      $_db.contractorVisits,
    ).filter((f) => f.itemId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _contractorVisitsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$WarrantyClaimsTable, List<WarrantyClaim>>
  _warrantyClaimsRefsTable(_$HomeKeepDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.warrantyClaims,
        aliasName: 'home_items__id__warranty_claims__item_id',
      );

  $$WarrantyClaimsTableProcessedTableManager get warrantyClaimsRefs {
    final manager = $$WarrantyClaimsTableTableManager(
      $_db,
      $_db.warrantyClaims,
    ).filter((f) => f.itemId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_warrantyClaimsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SafetyChecksTable, List<SafetyCheck>>
  _safetyChecksRefsTable(_$HomeKeepDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.safetyChecks,
        aliasName: 'home_items__id__safety_checks__item_id',
      );

  $$SafetyChecksTableProcessedTableManager get safetyChecksRefs {
    final manager = $$SafetyChecksTableTableManager(
      $_db,
      $_db.safetyChecks,
    ).filter((f) => f.itemId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_safetyChecksRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ExpiringDocumentsTable, List<ExpiringDocument>>
  _expiringDocumentsRefsTable(_$HomeKeepDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.expiringDocuments,
        aliasName: 'home_items__id__expiring_documents__item_id',
      );

  $$ExpiringDocumentsTableProcessedTableManager get expiringDocumentsRefs {
    final manager = $$ExpiringDocumentsTableTableManager(
      $_db,
      $_db.expiringDocuments,
    ).filter((f) => f.itemId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _expiringDocumentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ItemPhotosTable, List<ItemPhoto>>
  _itemPhotosRefsTable(_$HomeKeepDatabase db) => MultiTypedResultKey.fromTable(
    db.itemPhotos,
    aliasName: 'home_items__id__item_photos__item_id',
  );

  $$ItemPhotosTableProcessedTableManager get itemPhotosRefs {
    final manager = $$ItemPhotosTableTableManager(
      $_db,
      $_db.itemPhotos,
    ).filter((f) => f.itemId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_itemPhotosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$HomeItemsTableFilterComposer
    extends Composer<_$HomeKeepDatabase, $HomeItemsTable> {
  $$HomeItemsTableFilterComposer({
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

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get brand => $composableBuilder(
    column: $table.brand,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get model => $composableBuilder(
    column: $table.model,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get serialNumber => $composableBuilder(
    column: $table.serialNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get purchasePrice => $composableBuilder(
    column: $table.purchasePrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get warrantyExpiryDate => $composableBuilder(
    column: $table.warrantyExpiryDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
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

  $$RoomsTableFilterComposer get roomId {
    final $$RoomsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableFilterComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> maintenanceTasksRefs(
    Expression<bool> Function($$MaintenanceTasksTableFilterComposer f) f,
  ) {
    final $$MaintenanceTasksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.maintenanceTasks,
      getReferencedColumn: (t) => t.itemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaintenanceTasksTableFilterComposer(
            $db: $db,
            $table: $db.maintenanceTasks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> serviceLogsRefs(
    Expression<bool> Function($$ServiceLogsTableFilterComposer f) f,
  ) {
    final $$ServiceLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.serviceLogs,
      getReferencedColumn: (t) => t.itemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiceLogsTableFilterComposer(
            $db: $db,
            $table: $db.serviceLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> itemDocumentsRefs(
    Expression<bool> Function($$ItemDocumentsTableFilterComposer f) f,
  ) {
    final $$ItemDocumentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.itemDocuments,
      getReferencedColumn: (t) => t.itemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ItemDocumentsTableFilterComposer(
            $db: $db,
            $table: $db.itemDocuments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> contractorVisitsRefs(
    Expression<bool> Function($$ContractorVisitsTableFilterComposer f) f,
  ) {
    final $$ContractorVisitsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.contractorVisits,
      getReferencedColumn: (t) => t.itemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ContractorVisitsTableFilterComposer(
            $db: $db,
            $table: $db.contractorVisits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> warrantyClaimsRefs(
    Expression<bool> Function($$WarrantyClaimsTableFilterComposer f) f,
  ) {
    final $$WarrantyClaimsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.warrantyClaims,
      getReferencedColumn: (t) => t.itemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WarrantyClaimsTableFilterComposer(
            $db: $db,
            $table: $db.warrantyClaims,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> safetyChecksRefs(
    Expression<bool> Function($$SafetyChecksTableFilterComposer f) f,
  ) {
    final $$SafetyChecksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.safetyChecks,
      getReferencedColumn: (t) => t.itemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SafetyChecksTableFilterComposer(
            $db: $db,
            $table: $db.safetyChecks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> expiringDocumentsRefs(
    Expression<bool> Function($$ExpiringDocumentsTableFilterComposer f) f,
  ) {
    final $$ExpiringDocumentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.expiringDocuments,
      getReferencedColumn: (t) => t.itemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExpiringDocumentsTableFilterComposer(
            $db: $db,
            $table: $db.expiringDocuments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> itemPhotosRefs(
    Expression<bool> Function($$ItemPhotosTableFilterComposer f) f,
  ) {
    final $$ItemPhotosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.itemPhotos,
      getReferencedColumn: (t) => t.itemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ItemPhotosTableFilterComposer(
            $db: $db,
            $table: $db.itemPhotos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$HomeItemsTableOrderingComposer
    extends Composer<_$HomeKeepDatabase, $HomeItemsTable> {
  $$HomeItemsTableOrderingComposer({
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

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get brand => $composableBuilder(
    column: $table.brand,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get model => $composableBuilder(
    column: $table.model,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get serialNumber => $composableBuilder(
    column: $table.serialNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get purchasePrice => $composableBuilder(
    column: $table.purchasePrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get warrantyExpiryDate => $composableBuilder(
    column: $table.warrantyExpiryDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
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

  $$RoomsTableOrderingComposer get roomId {
    final $$RoomsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableOrderingComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HomeItemsTableAnnotationComposer
    extends Composer<_$HomeKeepDatabase, $HomeItemsTable> {
  $$HomeItemsTableAnnotationComposer({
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

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get brand =>
      $composableBuilder(column: $table.brand, builder: (column) => column);

  GeneratedColumn<String> get model =>
      $composableBuilder(column: $table.model, builder: (column) => column);

  GeneratedColumn<String> get serialNumber => $composableBuilder(
    column: $table.serialNumber,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => column,
  );

  GeneratedColumn<double> get purchasePrice => $composableBuilder(
    column: $table.purchasePrice,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get warrantyExpiryDate => $composableBuilder(
    column: $table.warrantyExpiryDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get photoPath =>
      $composableBuilder(column: $table.photoPath, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$RoomsTableAnnotationComposer get roomId {
    final $$RoomsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableAnnotationComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> maintenanceTasksRefs<T extends Object>(
    Expression<T> Function($$MaintenanceTasksTableAnnotationComposer a) f,
  ) {
    final $$MaintenanceTasksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.maintenanceTasks,
      getReferencedColumn: (t) => t.itemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaintenanceTasksTableAnnotationComposer(
            $db: $db,
            $table: $db.maintenanceTasks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> serviceLogsRefs<T extends Object>(
    Expression<T> Function($$ServiceLogsTableAnnotationComposer a) f,
  ) {
    final $$ServiceLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.serviceLogs,
      getReferencedColumn: (t) => t.itemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiceLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.serviceLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> itemDocumentsRefs<T extends Object>(
    Expression<T> Function($$ItemDocumentsTableAnnotationComposer a) f,
  ) {
    final $$ItemDocumentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.itemDocuments,
      getReferencedColumn: (t) => t.itemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ItemDocumentsTableAnnotationComposer(
            $db: $db,
            $table: $db.itemDocuments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> contractorVisitsRefs<T extends Object>(
    Expression<T> Function($$ContractorVisitsTableAnnotationComposer a) f,
  ) {
    final $$ContractorVisitsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.contractorVisits,
      getReferencedColumn: (t) => t.itemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ContractorVisitsTableAnnotationComposer(
            $db: $db,
            $table: $db.contractorVisits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> warrantyClaimsRefs<T extends Object>(
    Expression<T> Function($$WarrantyClaimsTableAnnotationComposer a) f,
  ) {
    final $$WarrantyClaimsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.warrantyClaims,
      getReferencedColumn: (t) => t.itemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WarrantyClaimsTableAnnotationComposer(
            $db: $db,
            $table: $db.warrantyClaims,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> safetyChecksRefs<T extends Object>(
    Expression<T> Function($$SafetyChecksTableAnnotationComposer a) f,
  ) {
    final $$SafetyChecksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.safetyChecks,
      getReferencedColumn: (t) => t.itemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SafetyChecksTableAnnotationComposer(
            $db: $db,
            $table: $db.safetyChecks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> expiringDocumentsRefs<T extends Object>(
    Expression<T> Function($$ExpiringDocumentsTableAnnotationComposer a) f,
  ) {
    final $$ExpiringDocumentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.expiringDocuments,
          getReferencedColumn: (t) => t.itemId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ExpiringDocumentsTableAnnotationComposer(
                $db: $db,
                $table: $db.expiringDocuments,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> itemPhotosRefs<T extends Object>(
    Expression<T> Function($$ItemPhotosTableAnnotationComposer a) f,
  ) {
    final $$ItemPhotosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.itemPhotos,
      getReferencedColumn: (t) => t.itemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ItemPhotosTableAnnotationComposer(
            $db: $db,
            $table: $db.itemPhotos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$HomeItemsTableTableManager
    extends
        RootTableManager<
          _$HomeKeepDatabase,
          $HomeItemsTable,
          HomeItem,
          $$HomeItemsTableFilterComposer,
          $$HomeItemsTableOrderingComposer,
          $$HomeItemsTableAnnotationComposer,
          $$HomeItemsTableCreateCompanionBuilder,
          $$HomeItemsTableUpdateCompanionBuilder,
          (HomeItem, $$HomeItemsTableReferences),
          HomeItem,
          PrefetchHooks Function({
            bool roomId,
            bool maintenanceTasksRefs,
            bool serviceLogsRefs,
            bool itemDocumentsRefs,
            bool contractorVisitsRefs,
            bool warrantyClaimsRefs,
            bool safetyChecksRefs,
            bool expiringDocumentsRefs,
            bool itemPhotosRefs,
          })
        > {
  $$HomeItemsTableTableManager(_$HomeKeepDatabase db, $HomeItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HomeItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HomeItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HomeItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int?> roomId = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String?> brand = const Value.absent(),
                Value<String?> model = const Value.absent(),
                Value<String?> serialNumber = const Value.absent(),
                Value<DateTime?> purchaseDate = const Value.absent(),
                Value<double?> purchasePrice = const Value.absent(),
                Value<DateTime?> warrantyExpiryDate = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isArchived = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => HomeItemsCompanion(
                id: id,
                name: name,
                roomId: roomId,
                category: category,
                brand: brand,
                model: model,
                serialNumber: serialNumber,
                purchaseDate: purchaseDate,
                purchasePrice: purchasePrice,
                warrantyExpiryDate: warrantyExpiryDate,
                photoPath: photoPath,
                notes: notes,
                isArchived: isArchived,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<int?> roomId = const Value.absent(),
                required String category,
                Value<String?> brand = const Value.absent(),
                Value<String?> model = const Value.absent(),
                Value<String?> serialNumber = const Value.absent(),
                Value<DateTime?> purchaseDate = const Value.absent(),
                Value<double?> purchasePrice = const Value.absent(),
                Value<DateTime?> warrantyExpiryDate = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isArchived = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => HomeItemsCompanion.insert(
                id: id,
                name: name,
                roomId: roomId,
                category: category,
                brand: brand,
                model: model,
                serialNumber: serialNumber,
                purchaseDate: purchaseDate,
                purchasePrice: purchasePrice,
                warrantyExpiryDate: warrantyExpiryDate,
                photoPath: photoPath,
                notes: notes,
                isArchived: isArchived,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$HomeItemsTable, HomeItem>(table),
                  $$HomeItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                roomId = false,
                maintenanceTasksRefs = false,
                serviceLogsRefs = false,
                itemDocumentsRefs = false,
                contractorVisitsRefs = false,
                warrantyClaimsRefs = false,
                safetyChecksRefs = false,
                expiringDocumentsRefs = false,
                itemPhotosRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (maintenanceTasksRefs) db.maintenanceTasks,
                    if (serviceLogsRefs) db.serviceLogs,
                    if (itemDocumentsRefs) db.itemDocuments,
                    if (contractorVisitsRefs) db.contractorVisits,
                    if (warrantyClaimsRefs) db.warrantyClaims,
                    if (safetyChecksRefs) db.safetyChecks,
                    if (expiringDocumentsRefs) db.expiringDocuments,
                    if (itemPhotosRefs) db.itemPhotos,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (roomId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.roomId,
                            referencedTable: $$HomeItemsTableReferences
                                ._roomIdTable(db),
                            referencedColumn: $$HomeItemsTableReferences
                                ._roomIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (maintenanceTasksRefs)
                        await $_getPrefetchedDataByColumns<
                          HomeItem,
                          $HomeItemsTable,
                          MaintenanceTask,
                          $MaintenanceTasksTable
                        >(
                          currentTable: table,
                          referencedTable: $$HomeItemsTableReferences
                              ._maintenanceTasksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$HomeItemsTableReferences(
                                db,
                                table,
                                p0,
                              ).maintenanceTasksRefs,
                          currentColumn: 'id',
                          referencedColumn: 'item_id',
                          typedResults: items,
                        ),
                      if (serviceLogsRefs)
                        await $_getPrefetchedDataByColumns<
                          HomeItem,
                          $HomeItemsTable,
                          ServiceLog,
                          $ServiceLogsTable
                        >(
                          currentTable: table,
                          referencedTable: $$HomeItemsTableReferences
                              ._serviceLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$HomeItemsTableReferences(
                                db,
                                table,
                                p0,
                              ).serviceLogsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'item_id',
                          typedResults: items,
                        ),
                      if (itemDocumentsRefs)
                        await $_getPrefetchedDataByColumns<
                          HomeItem,
                          $HomeItemsTable,
                          ItemDocument,
                          $ItemDocumentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$HomeItemsTableReferences
                              ._itemDocumentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$HomeItemsTableReferences(
                                db,
                                table,
                                p0,
                              ).itemDocumentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'item_id',
                          typedResults: items,
                        ),
                      if (contractorVisitsRefs)
                        await $_getPrefetchedDataByColumns<
                          HomeItem,
                          $HomeItemsTable,
                          ContractorVisit,
                          $ContractorVisitsTable
                        >(
                          currentTable: table,
                          referencedTable: $$HomeItemsTableReferences
                              ._contractorVisitsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$HomeItemsTableReferences(
                                db,
                                table,
                                p0,
                              ).contractorVisitsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'item_id',
                          typedResults: items,
                        ),
                      if (warrantyClaimsRefs)
                        await $_getPrefetchedDataByColumns<
                          HomeItem,
                          $HomeItemsTable,
                          WarrantyClaim,
                          $WarrantyClaimsTable
                        >(
                          currentTable: table,
                          referencedTable: $$HomeItemsTableReferences
                              ._warrantyClaimsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$HomeItemsTableReferences(
                                db,
                                table,
                                p0,
                              ).warrantyClaimsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'item_id',
                          typedResults: items,
                        ),
                      if (safetyChecksRefs)
                        await $_getPrefetchedDataByColumns<
                          HomeItem,
                          $HomeItemsTable,
                          SafetyCheck,
                          $SafetyChecksTable
                        >(
                          currentTable: table,
                          referencedTable: $$HomeItemsTableReferences
                              ._safetyChecksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$HomeItemsTableReferences(
                                db,
                                table,
                                p0,
                              ).safetyChecksRefs,
                          currentColumn: 'id',
                          referencedColumn: 'item_id',
                          typedResults: items,
                        ),
                      if (expiringDocumentsRefs)
                        await $_getPrefetchedDataByColumns<
                          HomeItem,
                          $HomeItemsTable,
                          ExpiringDocument,
                          $ExpiringDocumentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$HomeItemsTableReferences
                              ._expiringDocumentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$HomeItemsTableReferences(
                                db,
                                table,
                                p0,
                              ).expiringDocumentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'item_id',
                          typedResults: items,
                        ),
                      if (itemPhotosRefs)
                        await $_getPrefetchedDataByColumns<
                          HomeItem,
                          $HomeItemsTable,
                          ItemPhoto,
                          $ItemPhotosTable
                        >(
                          currentTable: table,
                          referencedTable: $$HomeItemsTableReferences
                              ._itemPhotosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$HomeItemsTableReferences(
                                db,
                                table,
                                p0,
                              ).itemPhotosRefs,
                          currentColumn: 'id',
                          referencedColumn: 'item_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$HomeItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$HomeKeepDatabase,
      $HomeItemsTable,
      HomeItem,
      $$HomeItemsTableFilterComposer,
      $$HomeItemsTableOrderingComposer,
      $$HomeItemsTableAnnotationComposer,
      $$HomeItemsTableCreateCompanionBuilder,
      $$HomeItemsTableUpdateCompanionBuilder,
      (HomeItem, $$HomeItemsTableReferences),
      HomeItem,
      PrefetchHooks Function({
        bool roomId,
        bool maintenanceTasksRefs,
        bool serviceLogsRefs,
        bool itemDocumentsRefs,
        bool contractorVisitsRefs,
        bool warrantyClaimsRefs,
        bool safetyChecksRefs,
        bool expiringDocumentsRefs,
        bool itemPhotosRefs,
      })
    >;
typedef $$MaintenanceTasksTableCreateCompanionBuilder =
    MaintenanceTasksCompanion Function({
      Value<int> id,
      Value<int?> itemId,
      Value<int?> roomId,
      required String title,
      required int intervalDays,
      required DateTime startDate,
      Value<DateTime?> lastCompletedAt,
      required DateTime nextDueAt,
      Value<DateTime?> snoozedUntil,
      Value<String?> notes,
      Value<bool> isEnabled,
    });
typedef $$MaintenanceTasksTableUpdateCompanionBuilder =
    MaintenanceTasksCompanion Function({
      Value<int> id,
      Value<int?> itemId,
      Value<int?> roomId,
      Value<String> title,
      Value<int> intervalDays,
      Value<DateTime> startDate,
      Value<DateTime?> lastCompletedAt,
      Value<DateTime> nextDueAt,
      Value<DateTime?> snoozedUntil,
      Value<String?> notes,
      Value<bool> isEnabled,
    });

final class $$MaintenanceTasksTableReferences
    extends
        BaseReferences<
          _$HomeKeepDatabase,
          $MaintenanceTasksTable,
          MaintenanceTask
        > {
  $$MaintenanceTasksTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $HomeItemsTable _itemIdTable(_$HomeKeepDatabase db) =>
      db.homeItems.createAlias('maintenance_tasks__item_id__home_items__id');

  $$HomeItemsTableProcessedTableManager? get itemId {
    final $_column = $_itemColumn<int>('item_id');
    if ($_column == null) return null;
    final manager = $$HomeItemsTableTableManager(
      $_db,
      $_db.homeItems,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_itemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $RoomsTable _roomIdTable(_$HomeKeepDatabase db) =>
      db.rooms.createAlias('maintenance_tasks__room_id__rooms__id');

  $$RoomsTableProcessedTableManager? get roomId {
    final $_column = $_itemColumn<int>('room_id');
    if ($_column == null) return null;
    final manager = $$RoomsTableTableManager(
      $_db,
      $_db.rooms,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_roomIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ServiceLogsTable, List<ServiceLog>>
  _serviceLogsRefsTable(_$HomeKeepDatabase db) => MultiTypedResultKey.fromTable(
    db.serviceLogs,
    aliasName: 'maintenance_tasks__id__service_logs__task_id',
  );

  $$ServiceLogsTableProcessedTableManager get serviceLogsRefs {
    final manager = $$ServiceLogsTableTableManager(
      $_db,
      $_db.serviceLogs,
    ).filter((f) => f.taskId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_serviceLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MaintenanceTasksTableFilterComposer
    extends Composer<_$HomeKeepDatabase, $MaintenanceTasksTable> {
  $$MaintenanceTasksTableFilterComposer({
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

  ColumnFilters<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastCompletedAt => $composableBuilder(
    column: $table.lastCompletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextDueAt => $composableBuilder(
    column: $table.nextDueAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get snoozedUntil => $composableBuilder(
    column: $table.snoozedUntil,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isEnabled => $composableBuilder(
    column: $table.isEnabled,
    builder: (column) => ColumnFilters(column),
  );

  $$HomeItemsTableFilterComposer get itemId {
    final $$HomeItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.homeItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HomeItemsTableFilterComposer(
            $db: $db,
            $table: $db.homeItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RoomsTableFilterComposer get roomId {
    final $$RoomsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableFilterComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> serviceLogsRefs(
    Expression<bool> Function($$ServiceLogsTableFilterComposer f) f,
  ) {
    final $$ServiceLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.serviceLogs,
      getReferencedColumn: (t) => t.taskId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiceLogsTableFilterComposer(
            $db: $db,
            $table: $db.serviceLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MaintenanceTasksTableOrderingComposer
    extends Composer<_$HomeKeepDatabase, $MaintenanceTasksTable> {
  $$MaintenanceTasksTableOrderingComposer({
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

  ColumnOrderings<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastCompletedAt => $composableBuilder(
    column: $table.lastCompletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextDueAt => $composableBuilder(
    column: $table.nextDueAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get snoozedUntil => $composableBuilder(
    column: $table.snoozedUntil,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isEnabled => $composableBuilder(
    column: $table.isEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  $$HomeItemsTableOrderingComposer get itemId {
    final $$HomeItemsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.homeItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HomeItemsTableOrderingComposer(
            $db: $db,
            $table: $db.homeItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RoomsTableOrderingComposer get roomId {
    final $$RoomsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableOrderingComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MaintenanceTasksTableAnnotationComposer
    extends Composer<_$HomeKeepDatabase, $MaintenanceTasksTable> {
  $$MaintenanceTasksTableAnnotationComposer({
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

  GeneratedColumn<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get lastCompletedAt => $composableBuilder(
    column: $table.lastCompletedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get nextDueAt =>
      $composableBuilder(column: $table.nextDueAt, builder: (column) => column);

  GeneratedColumn<DateTime> get snoozedUntil => $composableBuilder(
    column: $table.snoozedUntil,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get isEnabled =>
      $composableBuilder(column: $table.isEnabled, builder: (column) => column);

  $$HomeItemsTableAnnotationComposer get itemId {
    final $$HomeItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.homeItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HomeItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.homeItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RoomsTableAnnotationComposer get roomId {
    final $$RoomsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableAnnotationComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> serviceLogsRefs<T extends Object>(
    Expression<T> Function($$ServiceLogsTableAnnotationComposer a) f,
  ) {
    final $$ServiceLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.serviceLogs,
      getReferencedColumn: (t) => t.taskId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiceLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.serviceLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MaintenanceTasksTableTableManager
    extends
        RootTableManager<
          _$HomeKeepDatabase,
          $MaintenanceTasksTable,
          MaintenanceTask,
          $$MaintenanceTasksTableFilterComposer,
          $$MaintenanceTasksTableOrderingComposer,
          $$MaintenanceTasksTableAnnotationComposer,
          $$MaintenanceTasksTableCreateCompanionBuilder,
          $$MaintenanceTasksTableUpdateCompanionBuilder,
          (MaintenanceTask, $$MaintenanceTasksTableReferences),
          MaintenanceTask,
          PrefetchHooks Function({
            bool itemId,
            bool roomId,
            bool serviceLogsRefs,
          })
        > {
  $$MaintenanceTasksTableTableManager(
    _$HomeKeepDatabase db,
    $MaintenanceTasksTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MaintenanceTasksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MaintenanceTasksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MaintenanceTasksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> itemId = const Value.absent(),
                Value<int?> roomId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int> intervalDays = const Value.absent(),
                Value<DateTime> startDate = const Value.absent(),
                Value<DateTime?> lastCompletedAt = const Value.absent(),
                Value<DateTime> nextDueAt = const Value.absent(),
                Value<DateTime?> snoozedUntil = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isEnabled = const Value.absent(),
              }) => MaintenanceTasksCompanion(
                id: id,
                itemId: itemId,
                roomId: roomId,
                title: title,
                intervalDays: intervalDays,
                startDate: startDate,
                lastCompletedAt: lastCompletedAt,
                nextDueAt: nextDueAt,
                snoozedUntil: snoozedUntil,
                notes: notes,
                isEnabled: isEnabled,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> itemId = const Value.absent(),
                Value<int?> roomId = const Value.absent(),
                required String title,
                required int intervalDays,
                required DateTime startDate,
                Value<DateTime?> lastCompletedAt = const Value.absent(),
                required DateTime nextDueAt,
                Value<DateTime?> snoozedUntil = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isEnabled = const Value.absent(),
              }) => MaintenanceTasksCompanion.insert(
                id: id,
                itemId: itemId,
                roomId: roomId,
                title: title,
                intervalDays: intervalDays,
                startDate: startDate,
                lastCompletedAt: lastCompletedAt,
                nextDueAt: nextDueAt,
                snoozedUntil: snoozedUntil,
                notes: notes,
                isEnabled: isEnabled,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MaintenanceTasksTable, MaintenanceTask>(table),
                  $$MaintenanceTasksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({itemId = false, roomId = false, serviceLogsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (serviceLogsRefs) db.serviceLogs,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (itemId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.itemId,
                            referencedTable: $$MaintenanceTasksTableReferences
                                ._itemIdTable(db),
                            referencedColumn: $$MaintenanceTasksTableReferences
                                ._itemIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (roomId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.roomId,
                            referencedTable: $$MaintenanceTasksTableReferences
                                ._roomIdTable(db),
                            referencedColumn: $$MaintenanceTasksTableReferences
                                ._roomIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (serviceLogsRefs)
                        await $_getPrefetchedDataByColumns<
                          MaintenanceTask,
                          $MaintenanceTasksTable,
                          ServiceLog,
                          $ServiceLogsTable
                        >(
                          currentTable: table,
                          referencedTable: $$MaintenanceTasksTableReferences
                              ._serviceLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MaintenanceTasksTableReferences(
                                db,
                                table,
                                p0,
                              ).serviceLogsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'task_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$MaintenanceTasksTableProcessedTableManager =
    ProcessedTableManager<
      _$HomeKeepDatabase,
      $MaintenanceTasksTable,
      MaintenanceTask,
      $$MaintenanceTasksTableFilterComposer,
      $$MaintenanceTasksTableOrderingComposer,
      $$MaintenanceTasksTableAnnotationComposer,
      $$MaintenanceTasksTableCreateCompanionBuilder,
      $$MaintenanceTasksTableUpdateCompanionBuilder,
      (MaintenanceTask, $$MaintenanceTasksTableReferences),
      MaintenanceTask,
      PrefetchHooks Function({bool itemId, bool roomId, bool serviceLogsRefs})
    >;
typedef $$ServiceLogsTableCreateCompanionBuilder =
    ServiceLogsCompanion Function({
      Value<int> id,
      Value<int?> itemId,
      Value<int?> taskId,
      Value<int?> roomId,
      required String title,
      required String serviceType,
      required DateTime performedAt,
      Value<double?> cost,
      Value<String?> provider,
      Value<String?> notes,
      Value<bool> wasSkipped,
      Value<DateTime?> previousDueAt,
      Value<DateTime?> previousLastCompletedAt,
      Value<DateTime?> previousSnoozedUntil,
    });
typedef $$ServiceLogsTableUpdateCompanionBuilder =
    ServiceLogsCompanion Function({
      Value<int> id,
      Value<int?> itemId,
      Value<int?> taskId,
      Value<int?> roomId,
      Value<String> title,
      Value<String> serviceType,
      Value<DateTime> performedAt,
      Value<double?> cost,
      Value<String?> provider,
      Value<String?> notes,
      Value<bool> wasSkipped,
      Value<DateTime?> previousDueAt,
      Value<DateTime?> previousLastCompletedAt,
      Value<DateTime?> previousSnoozedUntil,
    });

final class $$ServiceLogsTableReferences
    extends BaseReferences<_$HomeKeepDatabase, $ServiceLogsTable, ServiceLog> {
  $$ServiceLogsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $HomeItemsTable _itemIdTable(_$HomeKeepDatabase db) =>
      db.homeItems.createAlias('service_logs__item_id__home_items__id');

  $$HomeItemsTableProcessedTableManager? get itemId {
    final $_column = $_itemColumn<int>('item_id');
    if ($_column == null) return null;
    final manager = $$HomeItemsTableTableManager(
      $_db,
      $_db.homeItems,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_itemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MaintenanceTasksTable _taskIdTable(_$HomeKeepDatabase db) => db
      .maintenanceTasks
      .createAlias('service_logs__task_id__maintenance_tasks__id');

  $$MaintenanceTasksTableProcessedTableManager? get taskId {
    final $_column = $_itemColumn<int>('task_id');
    if ($_column == null) return null;
    final manager = $$MaintenanceTasksTableTableManager(
      $_db,
      $_db.maintenanceTasks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_taskIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $RoomsTable _roomIdTable(_$HomeKeepDatabase db) =>
      db.rooms.createAlias('service_logs__room_id__rooms__id');

  $$RoomsTableProcessedTableManager? get roomId {
    final $_column = $_itemColumn<int>('room_id');
    if ($_column == null) return null;
    final manager = $$RoomsTableTableManager(
      $_db,
      $_db.rooms,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_roomIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ServiceLogsTableFilterComposer
    extends Composer<_$HomeKeepDatabase, $ServiceLogsTable> {
  $$ServiceLogsTableFilterComposer({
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

  ColumnFilters<String> get serviceType => $composableBuilder(
    column: $table.serviceType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get performedAt => $composableBuilder(
    column: $table.performedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get cost => $composableBuilder(
    column: $table.cost,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get provider => $composableBuilder(
    column: $table.provider,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get wasSkipped => $composableBuilder(
    column: $table.wasSkipped,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get previousDueAt => $composableBuilder(
    column: $table.previousDueAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get previousLastCompletedAt => $composableBuilder(
    column: $table.previousLastCompletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get previousSnoozedUntil => $composableBuilder(
    column: $table.previousSnoozedUntil,
    builder: (column) => ColumnFilters(column),
  );

  $$HomeItemsTableFilterComposer get itemId {
    final $$HomeItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.homeItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HomeItemsTableFilterComposer(
            $db: $db,
            $table: $db.homeItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MaintenanceTasksTableFilterComposer get taskId {
    final $$MaintenanceTasksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.taskId,
      referencedTable: $db.maintenanceTasks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaintenanceTasksTableFilterComposer(
            $db: $db,
            $table: $db.maintenanceTasks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RoomsTableFilterComposer get roomId {
    final $$RoomsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableFilterComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ServiceLogsTableOrderingComposer
    extends Composer<_$HomeKeepDatabase, $ServiceLogsTable> {
  $$ServiceLogsTableOrderingComposer({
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

  ColumnOrderings<String> get serviceType => $composableBuilder(
    column: $table.serviceType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get performedAt => $composableBuilder(
    column: $table.performedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get cost => $composableBuilder(
    column: $table.cost,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get provider => $composableBuilder(
    column: $table.provider,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get wasSkipped => $composableBuilder(
    column: $table.wasSkipped,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get previousDueAt => $composableBuilder(
    column: $table.previousDueAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get previousLastCompletedAt => $composableBuilder(
    column: $table.previousLastCompletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get previousSnoozedUntil => $composableBuilder(
    column: $table.previousSnoozedUntil,
    builder: (column) => ColumnOrderings(column),
  );

  $$HomeItemsTableOrderingComposer get itemId {
    final $$HomeItemsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.homeItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HomeItemsTableOrderingComposer(
            $db: $db,
            $table: $db.homeItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MaintenanceTasksTableOrderingComposer get taskId {
    final $$MaintenanceTasksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.taskId,
      referencedTable: $db.maintenanceTasks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaintenanceTasksTableOrderingComposer(
            $db: $db,
            $table: $db.maintenanceTasks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RoomsTableOrderingComposer get roomId {
    final $$RoomsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableOrderingComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ServiceLogsTableAnnotationComposer
    extends Composer<_$HomeKeepDatabase, $ServiceLogsTable> {
  $$ServiceLogsTableAnnotationComposer({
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

  GeneratedColumn<String> get serviceType => $composableBuilder(
    column: $table.serviceType,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get performedAt => $composableBuilder(
    column: $table.performedAt,
    builder: (column) => column,
  );

  GeneratedColumn<double> get cost =>
      $composableBuilder(column: $table.cost, builder: (column) => column);

  GeneratedColumn<String> get provider =>
      $composableBuilder(column: $table.provider, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get wasSkipped => $composableBuilder(
    column: $table.wasSkipped,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get previousDueAt => $composableBuilder(
    column: $table.previousDueAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get previousLastCompletedAt => $composableBuilder(
    column: $table.previousLastCompletedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get previousSnoozedUntil => $composableBuilder(
    column: $table.previousSnoozedUntil,
    builder: (column) => column,
  );

  $$HomeItemsTableAnnotationComposer get itemId {
    final $$HomeItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.homeItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HomeItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.homeItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MaintenanceTasksTableAnnotationComposer get taskId {
    final $$MaintenanceTasksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.taskId,
      referencedTable: $db.maintenanceTasks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MaintenanceTasksTableAnnotationComposer(
            $db: $db,
            $table: $db.maintenanceTasks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RoomsTableAnnotationComposer get roomId {
    final $$RoomsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableAnnotationComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ServiceLogsTableTableManager
    extends
        RootTableManager<
          _$HomeKeepDatabase,
          $ServiceLogsTable,
          ServiceLog,
          $$ServiceLogsTableFilterComposer,
          $$ServiceLogsTableOrderingComposer,
          $$ServiceLogsTableAnnotationComposer,
          $$ServiceLogsTableCreateCompanionBuilder,
          $$ServiceLogsTableUpdateCompanionBuilder,
          (ServiceLog, $$ServiceLogsTableReferences),
          ServiceLog,
          PrefetchHooks Function({bool itemId, bool taskId, bool roomId})
        > {
  $$ServiceLogsTableTableManager(_$HomeKeepDatabase db, $ServiceLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ServiceLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ServiceLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ServiceLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> itemId = const Value.absent(),
                Value<int?> taskId = const Value.absent(),
                Value<int?> roomId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> serviceType = const Value.absent(),
                Value<DateTime> performedAt = const Value.absent(),
                Value<double?> cost = const Value.absent(),
                Value<String?> provider = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> wasSkipped = const Value.absent(),
                Value<DateTime?> previousDueAt = const Value.absent(),
                Value<DateTime?> previousLastCompletedAt = const Value.absent(),
                Value<DateTime?> previousSnoozedUntil = const Value.absent(),
              }) => ServiceLogsCompanion(
                id: id,
                itemId: itemId,
                taskId: taskId,
                roomId: roomId,
                title: title,
                serviceType: serviceType,
                performedAt: performedAt,
                cost: cost,
                provider: provider,
                notes: notes,
                wasSkipped: wasSkipped,
                previousDueAt: previousDueAt,
                previousLastCompletedAt: previousLastCompletedAt,
                previousSnoozedUntil: previousSnoozedUntil,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> itemId = const Value.absent(),
                Value<int?> taskId = const Value.absent(),
                Value<int?> roomId = const Value.absent(),
                required String title,
                required String serviceType,
                required DateTime performedAt,
                Value<double?> cost = const Value.absent(),
                Value<String?> provider = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> wasSkipped = const Value.absent(),
                Value<DateTime?> previousDueAt = const Value.absent(),
                Value<DateTime?> previousLastCompletedAt = const Value.absent(),
                Value<DateTime?> previousSnoozedUntil = const Value.absent(),
              }) => ServiceLogsCompanion.insert(
                id: id,
                itemId: itemId,
                taskId: taskId,
                roomId: roomId,
                title: title,
                serviceType: serviceType,
                performedAt: performedAt,
                cost: cost,
                provider: provider,
                notes: notes,
                wasSkipped: wasSkipped,
                previousDueAt: previousDueAt,
                previousLastCompletedAt: previousLastCompletedAt,
                previousSnoozedUntil: previousSnoozedUntil,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ServiceLogsTable, ServiceLog>(table),
                  $$ServiceLogsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({itemId = false, taskId = false, roomId = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (itemId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.itemId,
                            referencedTable: $$ServiceLogsTableReferences
                                ._itemIdTable(db),
                            referencedColumn: $$ServiceLogsTableReferences
                                ._itemIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (taskId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.taskId,
                            referencedTable: $$ServiceLogsTableReferences
                                ._taskIdTable(db),
                            referencedColumn: $$ServiceLogsTableReferences
                                ._taskIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (roomId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.roomId,
                            referencedTable: $$ServiceLogsTableReferences
                                ._roomIdTable(db),
                            referencedColumn: $$ServiceLogsTableReferences
                                ._roomIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [];
                  },
                );
              },
        ),
      );
}

typedef $$ServiceLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$HomeKeepDatabase,
      $ServiceLogsTable,
      ServiceLog,
      $$ServiceLogsTableFilterComposer,
      $$ServiceLogsTableOrderingComposer,
      $$ServiceLogsTableAnnotationComposer,
      $$ServiceLogsTableCreateCompanionBuilder,
      $$ServiceLogsTableUpdateCompanionBuilder,
      (ServiceLog, $$ServiceLogsTableReferences),
      ServiceLog,
      PrefetchHooks Function({bool itemId, bool taskId, bool roomId})
    >;
typedef $$ItemDocumentsTableCreateCompanionBuilder =
    ItemDocumentsCompanion Function({
      Value<int> id,
      required int itemId,
      required String title,
      required String docType,
      required DateTime date,
      Value<String?> filePath,
      Value<String?> notes,
      required DateTime createdAt,
    });
typedef $$ItemDocumentsTableUpdateCompanionBuilder =
    ItemDocumentsCompanion Function({
      Value<int> id,
      Value<int> itemId,
      Value<String> title,
      Value<String> docType,
      Value<DateTime> date,
      Value<String?> filePath,
      Value<String?> notes,
      Value<DateTime> createdAt,
    });

final class $$ItemDocumentsTableReferences
    extends
        BaseReferences<_$HomeKeepDatabase, $ItemDocumentsTable, ItemDocument> {
  $$ItemDocumentsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $HomeItemsTable _itemIdTable(_$HomeKeepDatabase db) =>
      db.homeItems.createAlias('item_documents__item_id__home_items__id');

  $$HomeItemsTableProcessedTableManager get itemId {
    final $_column = $_itemColumn<int>('item_id')!;

    final manager = $$HomeItemsTableTableManager(
      $_db,
      $_db.homeItems,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_itemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ItemDocumentsTableFilterComposer
    extends Composer<_$HomeKeepDatabase, $ItemDocumentsTable> {
  $$ItemDocumentsTableFilterComposer({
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

  ColumnFilters<String> get docType => $composableBuilder(
    column: $table.docType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$HomeItemsTableFilterComposer get itemId {
    final $$HomeItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.homeItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HomeItemsTableFilterComposer(
            $db: $db,
            $table: $db.homeItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ItemDocumentsTableOrderingComposer
    extends Composer<_$HomeKeepDatabase, $ItemDocumentsTable> {
  $$ItemDocumentsTableOrderingComposer({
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

  ColumnOrderings<String> get docType => $composableBuilder(
    column: $table.docType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get filePath => $composableBuilder(
    column: $table.filePath,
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

  $$HomeItemsTableOrderingComposer get itemId {
    final $$HomeItemsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.homeItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HomeItemsTableOrderingComposer(
            $db: $db,
            $table: $db.homeItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ItemDocumentsTableAnnotationComposer
    extends Composer<_$HomeKeepDatabase, $ItemDocumentsTable> {
  $$ItemDocumentsTableAnnotationComposer({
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

  GeneratedColumn<String> get docType =>
      $composableBuilder(column: $table.docType, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get filePath =>
      $composableBuilder(column: $table.filePath, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$HomeItemsTableAnnotationComposer get itemId {
    final $$HomeItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.homeItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HomeItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.homeItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ItemDocumentsTableTableManager
    extends
        RootTableManager<
          _$HomeKeepDatabase,
          $ItemDocumentsTable,
          ItemDocument,
          $$ItemDocumentsTableFilterComposer,
          $$ItemDocumentsTableOrderingComposer,
          $$ItemDocumentsTableAnnotationComposer,
          $$ItemDocumentsTableCreateCompanionBuilder,
          $$ItemDocumentsTableUpdateCompanionBuilder,
          (ItemDocument, $$ItemDocumentsTableReferences),
          ItemDocument,
          PrefetchHooks Function({bool itemId})
        > {
  $$ItemDocumentsTableTableManager(
    _$HomeKeepDatabase db,
    $ItemDocumentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ItemDocumentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ItemDocumentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ItemDocumentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> itemId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> docType = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<String?> filePath = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ItemDocumentsCompanion(
                id: id,
                itemId: itemId,
                title: title,
                docType: docType,
                date: date,
                filePath: filePath,
                notes: notes,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int itemId,
                required String title,
                required String docType,
                required DateTime date,
                Value<String?> filePath = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required DateTime createdAt,
              }) => ItemDocumentsCompanion.insert(
                id: id,
                itemId: itemId,
                title: title,
                docType: docType,
                date: date,
                filePath: filePath,
                notes: notes,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ItemDocumentsTable, ItemDocument>(table),
                  $$ItemDocumentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({itemId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (itemId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.itemId,
                        referencedTable: $$ItemDocumentsTableReferences
                            ._itemIdTable(db),
                        referencedColumn: $$ItemDocumentsTableReferences
                            ._itemIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ItemDocumentsTableProcessedTableManager =
    ProcessedTableManager<
      _$HomeKeepDatabase,
      $ItemDocumentsTable,
      ItemDocument,
      $$ItemDocumentsTableFilterComposer,
      $$ItemDocumentsTableOrderingComposer,
      $$ItemDocumentsTableAnnotationComposer,
      $$ItemDocumentsTableCreateCompanionBuilder,
      $$ItemDocumentsTableUpdateCompanionBuilder,
      (ItemDocument, $$ItemDocumentsTableReferences),
      ItemDocument,
      PrefetchHooks Function({bool itemId})
    >;
typedef $$AppSettingsTableCreateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<int> id,
      Value<String> themeMode,
      Value<String> currency,
      Value<bool> notificationsEnabled,
      Value<bool> onboardingCompleted,
      Value<bool> digestEnabled,
      Value<int> digestHour,
      Value<int> quietStartHour,
      Value<int> quietEndHour,
      Value<bool> reduceMotion,
      Value<bool> largeText,
    });
typedef $$AppSettingsTableUpdateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<int> id,
      Value<String> themeMode,
      Value<String> currency,
      Value<bool> notificationsEnabled,
      Value<bool> onboardingCompleted,
      Value<bool> digestEnabled,
      Value<int> digestHour,
      Value<int> quietStartHour,
      Value<int> quietEndHour,
      Value<bool> reduceMotion,
      Value<bool> largeText,
    });

class $$AppSettingsTableFilterComposer
    extends Composer<_$HomeKeepDatabase, $AppSettingsTable> {
  $$AppSettingsTableFilterComposer({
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

  ColumnFilters<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get onboardingCompleted => $composableBuilder(
    column: $table.onboardingCompleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get digestEnabled => $composableBuilder(
    column: $table.digestEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get digestHour => $composableBuilder(
    column: $table.digestHour,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quietStartHour => $composableBuilder(
    column: $table.quietStartHour,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quietEndHour => $composableBuilder(
    column: $table.quietEndHour,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get reduceMotion => $composableBuilder(
    column: $table.reduceMotion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get largeText => $composableBuilder(
    column: $table.largeText,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppSettingsTableOrderingComposer
    extends Composer<_$HomeKeepDatabase, $AppSettingsTable> {
  $$AppSettingsTableOrderingComposer({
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

  ColumnOrderings<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currency => $composableBuilder(
    column: $table.currency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get onboardingCompleted => $composableBuilder(
    column: $table.onboardingCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get digestEnabled => $composableBuilder(
    column: $table.digestEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get digestHour => $composableBuilder(
    column: $table.digestHour,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quietStartHour => $composableBuilder(
    column: $table.quietStartHour,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quietEndHour => $composableBuilder(
    column: $table.quietEndHour,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get reduceMotion => $composableBuilder(
    column: $table.reduceMotion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get largeText => $composableBuilder(
    column: $table.largeText,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppSettingsTableAnnotationComposer
    extends Composer<_$HomeKeepDatabase, $AppSettingsTable> {
  $$AppSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get themeMode =>
      $composableBuilder(column: $table.themeMode, builder: (column) => column);

  GeneratedColumn<String> get currency =>
      $composableBuilder(column: $table.currency, builder: (column) => column);

  GeneratedColumn<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get onboardingCompleted => $composableBuilder(
    column: $table.onboardingCompleted,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get digestEnabled => $composableBuilder(
    column: $table.digestEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<int> get digestHour => $composableBuilder(
    column: $table.digestHour,
    builder: (column) => column,
  );

  GeneratedColumn<int> get quietStartHour => $composableBuilder(
    column: $table.quietStartHour,
    builder: (column) => column,
  );

  GeneratedColumn<int> get quietEndHour => $composableBuilder(
    column: $table.quietEndHour,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get reduceMotion => $composableBuilder(
    column: $table.reduceMotion,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get largeText =>
      $composableBuilder(column: $table.largeText, builder: (column) => column);
}

class $$AppSettingsTableTableManager
    extends
        RootTableManager<
          _$HomeKeepDatabase,
          $AppSettingsTable,
          AppSetting,
          $$AppSettingsTableFilterComposer,
          $$AppSettingsTableOrderingComposer,
          $$AppSettingsTableAnnotationComposer,
          $$AppSettingsTableCreateCompanionBuilder,
          $$AppSettingsTableUpdateCompanionBuilder,
          (
            AppSetting,
            BaseReferences<_$HomeKeepDatabase, $AppSettingsTable, AppSetting>,
          ),
          AppSetting,
          PrefetchHooks Function()
        > {
  $$AppSettingsTableTableManager(_$HomeKeepDatabase db, $AppSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<String> currency = const Value.absent(),
                Value<bool> notificationsEnabled = const Value.absent(),
                Value<bool> onboardingCompleted = const Value.absent(),
                Value<bool> digestEnabled = const Value.absent(),
                Value<int> digestHour = const Value.absent(),
                Value<int> quietStartHour = const Value.absent(),
                Value<int> quietEndHour = const Value.absent(),
                Value<bool> reduceMotion = const Value.absent(),
                Value<bool> largeText = const Value.absent(),
              }) => AppSettingsCompanion(
                id: id,
                themeMode: themeMode,
                currency: currency,
                notificationsEnabled: notificationsEnabled,
                onboardingCompleted: onboardingCompleted,
                digestEnabled: digestEnabled,
                digestHour: digestHour,
                quietStartHour: quietStartHour,
                quietEndHour: quietEndHour,
                reduceMotion: reduceMotion,
                largeText: largeText,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<String> currency = const Value.absent(),
                Value<bool> notificationsEnabled = const Value.absent(),
                Value<bool> onboardingCompleted = const Value.absent(),
                Value<bool> digestEnabled = const Value.absent(),
                Value<int> digestHour = const Value.absent(),
                Value<int> quietStartHour = const Value.absent(),
                Value<int> quietEndHour = const Value.absent(),
                Value<bool> reduceMotion = const Value.absent(),
                Value<bool> largeText = const Value.absent(),
              }) => AppSettingsCompanion.insert(
                id: id,
                themeMode: themeMode,
                currency: currency,
                notificationsEnabled: notificationsEnabled,
                onboardingCompleted: onboardingCompleted,
                digestEnabled: digestEnabled,
                digestHour: digestHour,
                quietStartHour: quietStartHour,
                quietEndHour: quietEndHour,
                reduceMotion: reduceMotion,
                largeText: largeText,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppSettingsTable, AppSetting>(table),
                  BaseReferences<
                    _$HomeKeepDatabase,
                    $AppSettingsTable,
                    AppSetting
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$HomeKeepDatabase,
      $AppSettingsTable,
      AppSetting,
      $$AppSettingsTableFilterComposer,
      $$AppSettingsTableOrderingComposer,
      $$AppSettingsTableAnnotationComposer,
      $$AppSettingsTableCreateCompanionBuilder,
      $$AppSettingsTableUpdateCompanionBuilder,
      (
        AppSetting,
        BaseReferences<_$HomeKeepDatabase, $AppSettingsTable, AppSetting>,
      ),
      AppSetting,
      PrefetchHooks Function()
    >;
typedef $$BudgetsTableCreateCompanionBuilder = BudgetsCompanion Function({
  Value<int> id,
  required String name,
  Value<String> scope,
  Value<int?> roomId,
  Value<String?> category,
  required double monthlyLimit,
  Value<String?> notes,
  required DateTime createdAt,
  required DateTime updatedAt,
});
typedef $$BudgetsTableUpdateCompanionBuilder = BudgetsCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String> scope,
  Value<int?> roomId,
  Value<String?> category,
  Value<double> monthlyLimit,
  Value<String?> notes,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});

final class $$BudgetsTableReferences
    extends BaseReferences<_$HomeKeepDatabase, $BudgetsTable, Budget> {
  $$BudgetsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $RoomsTable _roomIdTable(_$HomeKeepDatabase db) =>
      db.rooms.createAlias('budgets__room_id__rooms__id');

  $$RoomsTableProcessedTableManager? get roomId {
    final $_column = $_itemColumn<int>('room_id');
    if ($_column == null) return null;
    final manager = $$RoomsTableTableManager(
      $_db,
      $_db.rooms,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_roomIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$BudgetsTableFilterComposer
    extends Composer<_$HomeKeepDatabase, $BudgetsTable> {
  $$BudgetsTableFilterComposer({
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

  ColumnFilters<String> get scope => $composableBuilder(
    column: $table.scope,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get monthlyLimit => $composableBuilder(
    column: $table.monthlyLimit,
    builder: (column) => ColumnFilters(column),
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

  $$RoomsTableFilterComposer get roomId {
    final $$RoomsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableFilterComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BudgetsTableOrderingComposer
    extends Composer<_$HomeKeepDatabase, $BudgetsTable> {
  $$BudgetsTableOrderingComposer({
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

  ColumnOrderings<String> get scope => $composableBuilder(
    column: $table.scope,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get monthlyLimit => $composableBuilder(
    column: $table.monthlyLimit,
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

  $$RoomsTableOrderingComposer get roomId {
    final $$RoomsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableOrderingComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BudgetsTableAnnotationComposer
    extends Composer<_$HomeKeepDatabase, $BudgetsTable> {
  $$BudgetsTableAnnotationComposer({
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

  GeneratedColumn<String> get scope =>
      $composableBuilder(column: $table.scope, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<double> get monthlyLimit => $composableBuilder(
    column: $table.monthlyLimit,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$RoomsTableAnnotationComposer get roomId {
    final $$RoomsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableAnnotationComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BudgetsTableTableManager
    extends
        RootTableManager<
          _$HomeKeepDatabase,
          $BudgetsTable,
          Budget,
          $$BudgetsTableFilterComposer,
          $$BudgetsTableOrderingComposer,
          $$BudgetsTableAnnotationComposer,
          $$BudgetsTableCreateCompanionBuilder,
          $$BudgetsTableUpdateCompanionBuilder,
          (Budget, $$BudgetsTableReferences),
          Budget,
          PrefetchHooks Function({bool roomId})
        > {
  $$BudgetsTableTableManager(_$HomeKeepDatabase db, $BudgetsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BudgetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BudgetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BudgetsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> scope = const Value.absent(),
                Value<int?> roomId = const Value.absent(),
                Value<String?> category = const Value.absent(),
                Value<double> monthlyLimit = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => BudgetsCompanion(
                id: id,
                name: name,
                scope: scope,
                roomId: roomId,
                category: category,
                monthlyLimit: monthlyLimit,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String> scope = const Value.absent(),
                Value<int?> roomId = const Value.absent(),
                Value<String?> category = const Value.absent(),
                required double monthlyLimit,
                Value<String?> notes = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => BudgetsCompanion.insert(
                id: id,
                name: name,
                scope: scope,
                roomId: roomId,
                category: category,
                monthlyLimit: monthlyLimit,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BudgetsTable, Budget>(table),
                  $$BudgetsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({roomId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (roomId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.roomId,
                        referencedTable: $$BudgetsTableReferences._roomIdTable(
                          db,
                        ),
                        referencedColumn: $$BudgetsTableReferences
                            ._roomIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$BudgetsTableProcessedTableManager =
    ProcessedTableManager<
      _$HomeKeepDatabase,
      $BudgetsTable,
      Budget,
      $$BudgetsTableFilterComposer,
      $$BudgetsTableOrderingComposer,
      $$BudgetsTableAnnotationComposer,
      $$BudgetsTableCreateCompanionBuilder,
      $$BudgetsTableUpdateCompanionBuilder,
      (Budget, $$BudgetsTableReferences),
      Budget,
      PrefetchHooks Function({bool roomId})
    >;
typedef $$MeterReadingsTableCreateCompanionBuilder =
    MeterReadingsCompanion Function({
      Value<int> id,
      required String meterType,
      required double reading,
      Value<String> unit,
      required DateTime readAt,
      Value<double?> costPerUnit,
      Value<String?> notes,
      required DateTime createdAt,
    });
typedef $$MeterReadingsTableUpdateCompanionBuilder =
    MeterReadingsCompanion Function({
      Value<int> id,
      Value<String> meterType,
      Value<double> reading,
      Value<String> unit,
      Value<DateTime> readAt,
      Value<double?> costPerUnit,
      Value<String?> notes,
      Value<DateTime> createdAt,
    });

class $$MeterReadingsTableFilterComposer
    extends Composer<_$HomeKeepDatabase, $MeterReadingsTable> {
  $$MeterReadingsTableFilterComposer({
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

  ColumnFilters<String> get meterType => $composableBuilder(
    column: $table.meterType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get reading => $composableBuilder(
    column: $table.reading,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get readAt => $composableBuilder(
    column: $table.readAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get costPerUnit => $composableBuilder(
    column: $table.costPerUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MeterReadingsTableOrderingComposer
    extends Composer<_$HomeKeepDatabase, $MeterReadingsTable> {
  $$MeterReadingsTableOrderingComposer({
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

  ColumnOrderings<String> get meterType => $composableBuilder(
    column: $table.meterType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get reading => $composableBuilder(
    column: $table.reading,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get readAt => $composableBuilder(
    column: $table.readAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get costPerUnit => $composableBuilder(
    column: $table.costPerUnit,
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
}

class $$MeterReadingsTableAnnotationComposer
    extends Composer<_$HomeKeepDatabase, $MeterReadingsTable> {
  $$MeterReadingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get meterType =>
      $composableBuilder(column: $table.meterType, builder: (column) => column);

  GeneratedColumn<double> get reading =>
      $composableBuilder(column: $table.reading, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<DateTime> get readAt =>
      $composableBuilder(column: $table.readAt, builder: (column) => column);

  GeneratedColumn<double> get costPerUnit => $composableBuilder(
    column: $table.costPerUnit,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$MeterReadingsTableTableManager
    extends
        RootTableManager<
          _$HomeKeepDatabase,
          $MeterReadingsTable,
          MeterReading,
          $$MeterReadingsTableFilterComposer,
          $$MeterReadingsTableOrderingComposer,
          $$MeterReadingsTableAnnotationComposer,
          $$MeterReadingsTableCreateCompanionBuilder,
          $$MeterReadingsTableUpdateCompanionBuilder,
          (
            MeterReading,
            BaseReferences<
              _$HomeKeepDatabase,
              $MeterReadingsTable,
              MeterReading
            >,
          ),
          MeterReading,
          PrefetchHooks Function()
        > {
  $$MeterReadingsTableTableManager(
    _$HomeKeepDatabase db,
    $MeterReadingsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MeterReadingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MeterReadingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MeterReadingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> meterType = const Value.absent(),
                Value<double> reading = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<DateTime> readAt = const Value.absent(),
                Value<double?> costPerUnit = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => MeterReadingsCompanion(
                id: id,
                meterType: meterType,
                reading: reading,
                unit: unit,
                readAt: readAt,
                costPerUnit: costPerUnit,
                notes: notes,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String meterType,
                required double reading,
                Value<String> unit = const Value.absent(),
                required DateTime readAt,
                Value<double?> costPerUnit = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required DateTime createdAt,
              }) => MeterReadingsCompanion.insert(
                id: id,
                meterType: meterType,
                reading: reading,
                unit: unit,
                readAt: readAt,
                costPerUnit: costPerUnit,
                notes: notes,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MeterReadingsTable, MeterReading>(table),
                  BaseReferences<
                    _$HomeKeepDatabase,
                    $MeterReadingsTable,
                    MeterReading
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MeterReadingsTableProcessedTableManager =
    ProcessedTableManager<
      _$HomeKeepDatabase,
      $MeterReadingsTable,
      MeterReading,
      $$MeterReadingsTableFilterComposer,
      $$MeterReadingsTableOrderingComposer,
      $$MeterReadingsTableAnnotationComposer,
      $$MeterReadingsTableCreateCompanionBuilder,
      $$MeterReadingsTableUpdateCompanionBuilder,
      (
        MeterReading,
        BaseReferences<_$HomeKeepDatabase, $MeterReadingsTable, MeterReading>,
      ),
      MeterReading,
      PrefetchHooks Function()
    >;
typedef $$ConsumablesTableCreateCompanionBuilder =
    ConsumablesCompanion Function({
      Value<int> id,
      required String name,
      Value<String> category,
      Value<int?> roomId,
      Value<double> quantity,
      Value<String> unit,
      Value<double> reorderThreshold,
      Value<double?> unitCost,
      Value<DateTime?> expiryDate,
      Value<String?> notes,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$ConsumablesTableUpdateCompanionBuilder =
    ConsumablesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> category,
      Value<int?> roomId,
      Value<double> quantity,
      Value<String> unit,
      Value<double> reorderThreshold,
      Value<double?> unitCost,
      Value<DateTime?> expiryDate,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$ConsumablesTableReferences
    extends BaseReferences<_$HomeKeepDatabase, $ConsumablesTable, Consumable> {
  $$ConsumablesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $RoomsTable _roomIdTable(_$HomeKeepDatabase db) =>
      db.rooms.createAlias('consumables__room_id__rooms__id');

  $$RoomsTableProcessedTableManager? get roomId {
    final $_column = $_itemColumn<int>('room_id');
    if ($_column == null) return null;
    final manager = $$RoomsTableTableManager(
      $_db,
      $_db.rooms,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_roomIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ConsumablesTableFilterComposer
    extends Composer<_$HomeKeepDatabase, $ConsumablesTable> {
  $$ConsumablesTableFilterComposer({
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

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get reorderThreshold => $composableBuilder(
    column: $table.reorderThreshold,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get unitCost => $composableBuilder(
    column: $table.unitCost,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get expiryDate => $composableBuilder(
    column: $table.expiryDate,
    builder: (column) => ColumnFilters(column),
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

  $$RoomsTableFilterComposer get roomId {
    final $$RoomsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableFilterComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ConsumablesTableOrderingComposer
    extends Composer<_$HomeKeepDatabase, $ConsumablesTable> {
  $$ConsumablesTableOrderingComposer({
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

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get reorderThreshold => $composableBuilder(
    column: $table.reorderThreshold,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get unitCost => $composableBuilder(
    column: $table.unitCost,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get expiryDate => $composableBuilder(
    column: $table.expiryDate,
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

  $$RoomsTableOrderingComposer get roomId {
    final $$RoomsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableOrderingComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ConsumablesTableAnnotationComposer
    extends Composer<_$HomeKeepDatabase, $ConsumablesTable> {
  $$ConsumablesTableAnnotationComposer({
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

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<double> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<double> get reorderThreshold => $composableBuilder(
    column: $table.reorderThreshold,
    builder: (column) => column,
  );

  GeneratedColumn<double> get unitCost =>
      $composableBuilder(column: $table.unitCost, builder: (column) => column);

  GeneratedColumn<DateTime> get expiryDate => $composableBuilder(
    column: $table.expiryDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$RoomsTableAnnotationComposer get roomId {
    final $$RoomsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableAnnotationComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ConsumablesTableTableManager
    extends
        RootTableManager<
          _$HomeKeepDatabase,
          $ConsumablesTable,
          Consumable,
          $$ConsumablesTableFilterComposer,
          $$ConsumablesTableOrderingComposer,
          $$ConsumablesTableAnnotationComposer,
          $$ConsumablesTableCreateCompanionBuilder,
          $$ConsumablesTableUpdateCompanionBuilder,
          (Consumable, $$ConsumablesTableReferences),
          Consumable,
          PrefetchHooks Function({bool roomId})
        > {
  $$ConsumablesTableTableManager(_$HomeKeepDatabase db, $ConsumablesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ConsumablesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ConsumablesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ConsumablesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<int?> roomId = const Value.absent(),
                Value<double> quantity = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<double> reorderThreshold = const Value.absent(),
                Value<double?> unitCost = const Value.absent(),
                Value<DateTime?> expiryDate = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => ConsumablesCompanion(
                id: id,
                name: name,
                category: category,
                roomId: roomId,
                quantity: quantity,
                unit: unit,
                reorderThreshold: reorderThreshold,
                unitCost: unitCost,
                expiryDate: expiryDate,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String> category = const Value.absent(),
                Value<int?> roomId = const Value.absent(),
                Value<double> quantity = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<double> reorderThreshold = const Value.absent(),
                Value<double?> unitCost = const Value.absent(),
                Value<DateTime?> expiryDate = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => ConsumablesCompanion.insert(
                id: id,
                name: name,
                category: category,
                roomId: roomId,
                quantity: quantity,
                unit: unit,
                reorderThreshold: reorderThreshold,
                unitCost: unitCost,
                expiryDate: expiryDate,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ConsumablesTable, Consumable>(table),
                  $$ConsumablesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({roomId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (roomId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.roomId,
                        referencedTable: $$ConsumablesTableReferences
                            ._roomIdTable(db),
                        referencedColumn: $$ConsumablesTableReferences
                            ._roomIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ConsumablesTableProcessedTableManager =
    ProcessedTableManager<
      _$HomeKeepDatabase,
      $ConsumablesTable,
      Consumable,
      $$ConsumablesTableFilterComposer,
      $$ConsumablesTableOrderingComposer,
      $$ConsumablesTableAnnotationComposer,
      $$ConsumablesTableCreateCompanionBuilder,
      $$ConsumablesTableUpdateCompanionBuilder,
      (Consumable, $$ConsumablesTableReferences),
      Consumable,
      PrefetchHooks Function({bool roomId})
    >;
typedef $$ContractorsTableCreateCompanionBuilder =
    ContractorsCompanion Function({
      Value<int> id,
      required String name,
      Value<String> trade,
      Value<String?> phone,
      Value<String?> email,
      Value<int> rating,
      Value<bool> isFavorite,
      Value<String?> notes,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$ContractorsTableUpdateCompanionBuilder =
    ContractorsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> trade,
      Value<String?> phone,
      Value<String?> email,
      Value<int> rating,
      Value<bool> isFavorite,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$ContractorsTableReferences
    extends BaseReferences<_$HomeKeepDatabase, $ContractorsTable, Contractor> {
  $$ContractorsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ContractorVisitsTable, List<ContractorVisit>>
  _contractorVisitsRefsTable(_$HomeKeepDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.contractorVisits,
        aliasName: 'contractors__id__contractor_visits__contractor_id',
      );

  $$ContractorVisitsTableProcessedTableManager get contractorVisitsRefs {
    final manager = $$ContractorVisitsTableTableManager(
      $_db,
      $_db.contractorVisits,
    ).filter((f) => f.contractorId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _contractorVisitsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ContractorsTableFilterComposer
    extends Composer<_$HomeKeepDatabase, $ContractorsTable> {
  $$ContractorsTableFilterComposer({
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

  ColumnFilters<String> get trade => $composableBuilder(
    column: $table.trade,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnFilters(column),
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

  Expression<bool> contractorVisitsRefs(
    Expression<bool> Function($$ContractorVisitsTableFilterComposer f) f,
  ) {
    final $$ContractorVisitsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.contractorVisits,
      getReferencedColumn: (t) => t.contractorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ContractorVisitsTableFilterComposer(
            $db: $db,
            $table: $db.contractorVisits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ContractorsTableOrderingComposer
    extends Composer<_$HomeKeepDatabase, $ContractorsTable> {
  $$ContractorsTableOrderingComposer({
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

  ColumnOrderings<String> get trade => $composableBuilder(
    column: $table.trade,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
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

class $$ContractorsTableAnnotationComposer
    extends Composer<_$HomeKeepDatabase, $ContractorsTable> {
  $$ContractorsTableAnnotationComposer({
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

  GeneratedColumn<String> get trade =>
      $composableBuilder(column: $table.trade, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<int> get rating =>
      $composableBuilder(column: $table.rating, builder: (column) => column);

  GeneratedColumn<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> contractorVisitsRefs<T extends Object>(
    Expression<T> Function($$ContractorVisitsTableAnnotationComposer a) f,
  ) {
    final $$ContractorVisitsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.contractorVisits,
      getReferencedColumn: (t) => t.contractorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ContractorVisitsTableAnnotationComposer(
            $db: $db,
            $table: $db.contractorVisits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ContractorsTableTableManager
    extends
        RootTableManager<
          _$HomeKeepDatabase,
          $ContractorsTable,
          Contractor,
          $$ContractorsTableFilterComposer,
          $$ContractorsTableOrderingComposer,
          $$ContractorsTableAnnotationComposer,
          $$ContractorsTableCreateCompanionBuilder,
          $$ContractorsTableUpdateCompanionBuilder,
          (Contractor, $$ContractorsTableReferences),
          Contractor,
          PrefetchHooks Function({bool contractorVisitsRefs})
        > {
  $$ContractorsTableTableManager(_$HomeKeepDatabase db, $ContractorsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ContractorsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ContractorsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ContractorsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> trade = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<int> rating = const Value.absent(),
                Value<bool> isFavorite = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => ContractorsCompanion(
                id: id,
                name: name,
                trade: trade,
                phone: phone,
                email: email,
                rating: rating,
                isFavorite: isFavorite,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String> trade = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<int> rating = const Value.absent(),
                Value<bool> isFavorite = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => ContractorsCompanion.insert(
                id: id,
                name: name,
                trade: trade,
                phone: phone,
                email: email,
                rating: rating,
                isFavorite: isFavorite,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ContractorsTable, Contractor>(table),
                  $$ContractorsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({contractorVisitsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (contractorVisitsRefs) db.contractorVisits,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (contractorVisitsRefs)
                    await $_getPrefetchedDataByColumns<
                      Contractor,
                      $ContractorsTable,
                      ContractorVisit,
                      $ContractorVisitsTable
                    >(
                      currentTable: table,
                      referencedTable: $$ContractorsTableReferences
                          ._contractorVisitsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ContractorsTableReferences(
                            db,
                            table,
                            p0,
                          ).contractorVisitsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'contractor_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ContractorsTableProcessedTableManager =
    ProcessedTableManager<
      _$HomeKeepDatabase,
      $ContractorsTable,
      Contractor,
      $$ContractorsTableFilterComposer,
      $$ContractorsTableOrderingComposer,
      $$ContractorsTableAnnotationComposer,
      $$ContractorsTableCreateCompanionBuilder,
      $$ContractorsTableUpdateCompanionBuilder,
      (Contractor, $$ContractorsTableReferences),
      Contractor,
      PrefetchHooks Function({bool contractorVisitsRefs})
    >;
typedef $$ContractorVisitsTableCreateCompanionBuilder =
    ContractorVisitsCompanion Function({
      Value<int> id,
      required int contractorId,
      Value<int?> itemId,
      Value<int?> roomId,
      required String title,
      required DateTime visitedAt,
      Value<double?> cost,
      Value<int?> rating,
      Value<String?> notes,
    });
typedef $$ContractorVisitsTableUpdateCompanionBuilder =
    ContractorVisitsCompanion Function({
      Value<int> id,
      Value<int> contractorId,
      Value<int?> itemId,
      Value<int?> roomId,
      Value<String> title,
      Value<DateTime> visitedAt,
      Value<double?> cost,
      Value<int?> rating,
      Value<String?> notes,
    });

final class $$ContractorVisitsTableReferences
    extends
        BaseReferences<
          _$HomeKeepDatabase,
          $ContractorVisitsTable,
          ContractorVisit
        > {
  $$ContractorVisitsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ContractorsTable _contractorIdTable(_$HomeKeepDatabase db) => db
      .contractors
      .createAlias('contractor_visits__contractor_id__contractors__id');

  $$ContractorsTableProcessedTableManager get contractorId {
    final $_column = $_itemColumn<int>('contractor_id')!;

    final manager = $$ContractorsTableTableManager(
      $_db,
      $_db.contractors,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_contractorIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $HomeItemsTable _itemIdTable(_$HomeKeepDatabase db) =>
      db.homeItems.createAlias('contractor_visits__item_id__home_items__id');

  $$HomeItemsTableProcessedTableManager? get itemId {
    final $_column = $_itemColumn<int>('item_id');
    if ($_column == null) return null;
    final manager = $$HomeItemsTableTableManager(
      $_db,
      $_db.homeItems,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_itemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $RoomsTable _roomIdTable(_$HomeKeepDatabase db) =>
      db.rooms.createAlias('contractor_visits__room_id__rooms__id');

  $$RoomsTableProcessedTableManager? get roomId {
    final $_column = $_itemColumn<int>('room_id');
    if ($_column == null) return null;
    final manager = $$RoomsTableTableManager(
      $_db,
      $_db.rooms,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_roomIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ContractorVisitsTableFilterComposer
    extends Composer<_$HomeKeepDatabase, $ContractorVisitsTable> {
  $$ContractorVisitsTableFilterComposer({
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

  ColumnFilters<DateTime> get visitedAt => $composableBuilder(
    column: $table.visitedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get cost => $composableBuilder(
    column: $table.cost,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  $$ContractorsTableFilterComposer get contractorId {
    final $$ContractorsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.contractorId,
      referencedTable: $db.contractors,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ContractorsTableFilterComposer(
            $db: $db,
            $table: $db.contractors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$HomeItemsTableFilterComposer get itemId {
    final $$HomeItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.homeItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HomeItemsTableFilterComposer(
            $db: $db,
            $table: $db.homeItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RoomsTableFilterComposer get roomId {
    final $$RoomsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableFilterComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ContractorVisitsTableOrderingComposer
    extends Composer<_$HomeKeepDatabase, $ContractorVisitsTable> {
  $$ContractorVisitsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get visitedAt => $composableBuilder(
    column: $table.visitedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get cost => $composableBuilder(
    column: $table.cost,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  $$ContractorsTableOrderingComposer get contractorId {
    final $$ContractorsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.contractorId,
      referencedTable: $db.contractors,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ContractorsTableOrderingComposer(
            $db: $db,
            $table: $db.contractors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$HomeItemsTableOrderingComposer get itemId {
    final $$HomeItemsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.homeItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HomeItemsTableOrderingComposer(
            $db: $db,
            $table: $db.homeItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RoomsTableOrderingComposer get roomId {
    final $$RoomsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableOrderingComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ContractorVisitsTableAnnotationComposer
    extends Composer<_$HomeKeepDatabase, $ContractorVisitsTable> {
  $$ContractorVisitsTableAnnotationComposer({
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

  GeneratedColumn<DateTime> get visitedAt =>
      $composableBuilder(column: $table.visitedAt, builder: (column) => column);

  GeneratedColumn<double> get cost =>
      $composableBuilder(column: $table.cost, builder: (column) => column);

  GeneratedColumn<int> get rating =>
      $composableBuilder(column: $table.rating, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  $$ContractorsTableAnnotationComposer get contractorId {
    final $$ContractorsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.contractorId,
      referencedTable: $db.contractors,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ContractorsTableAnnotationComposer(
            $db: $db,
            $table: $db.contractors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$HomeItemsTableAnnotationComposer get itemId {
    final $$HomeItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.homeItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HomeItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.homeItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RoomsTableAnnotationComposer get roomId {
    final $$RoomsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableAnnotationComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ContractorVisitsTableTableManager
    extends
        RootTableManager<
          _$HomeKeepDatabase,
          $ContractorVisitsTable,
          ContractorVisit,
          $$ContractorVisitsTableFilterComposer,
          $$ContractorVisitsTableOrderingComposer,
          $$ContractorVisitsTableAnnotationComposer,
          $$ContractorVisitsTableCreateCompanionBuilder,
          $$ContractorVisitsTableUpdateCompanionBuilder,
          (ContractorVisit, $$ContractorVisitsTableReferences),
          ContractorVisit,
          PrefetchHooks Function({bool contractorId, bool itemId, bool roomId})
        > {
  $$ContractorVisitsTableTableManager(
    _$HomeKeepDatabase db,
    $ContractorVisitsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ContractorVisitsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ContractorVisitsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ContractorVisitsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> contractorId = const Value.absent(),
                Value<int?> itemId = const Value.absent(),
                Value<int?> roomId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<DateTime> visitedAt = const Value.absent(),
                Value<double?> cost = const Value.absent(),
                Value<int?> rating = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => ContractorVisitsCompanion(
                id: id,
                contractorId: contractorId,
                itemId: itemId,
                roomId: roomId,
                title: title,
                visitedAt: visitedAt,
                cost: cost,
                rating: rating,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int contractorId,
                Value<int?> itemId = const Value.absent(),
                Value<int?> roomId = const Value.absent(),
                required String title,
                required DateTime visitedAt,
                Value<double?> cost = const Value.absent(),
                Value<int?> rating = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => ContractorVisitsCompanion.insert(
                id: id,
                contractorId: contractorId,
                itemId: itemId,
                roomId: roomId,
                title: title,
                visitedAt: visitedAt,
                cost: cost,
                rating: rating,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ContractorVisitsTable, ContractorVisit>(table),
                  $$ContractorVisitsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({contractorId = false, itemId = false, roomId = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (contractorId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.contractorId,
                            referencedTable: $$ContractorVisitsTableReferences
                                ._contractorIdTable(db),
                            referencedColumn: $$ContractorVisitsTableReferences
                                ._contractorIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (itemId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.itemId,
                            referencedTable: $$ContractorVisitsTableReferences
                                ._itemIdTable(db),
                            referencedColumn: $$ContractorVisitsTableReferences
                                ._itemIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (roomId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.roomId,
                            referencedTable: $$ContractorVisitsTableReferences
                                ._roomIdTable(db),
                            referencedColumn: $$ContractorVisitsTableReferences
                                ._roomIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [];
                  },
                );
              },
        ),
      );
}

typedef $$ContractorVisitsTableProcessedTableManager =
    ProcessedTableManager<
      _$HomeKeepDatabase,
      $ContractorVisitsTable,
      ContractorVisit,
      $$ContractorVisitsTableFilterComposer,
      $$ContractorVisitsTableOrderingComposer,
      $$ContractorVisitsTableAnnotationComposer,
      $$ContractorVisitsTableCreateCompanionBuilder,
      $$ContractorVisitsTableUpdateCompanionBuilder,
      (ContractorVisit, $$ContractorVisitsTableReferences),
      ContractorVisit,
      PrefetchHooks Function({bool contractorId, bool itemId, bool roomId})
    >;
typedef $$WarrantyClaimsTableCreateCompanionBuilder =
    WarrantyClaimsCompanion Function({
      Value<int> id,
      required int itemId,
      required String title,
      Value<String> status,
      Value<String?> claimNumber,
      Value<DateTime?> filedAt,
      Value<DateTime?> resolvedAt,
      Value<double?> amountClaimed,
      Value<double?> amountApproved,
      Value<String?> notes,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$WarrantyClaimsTableUpdateCompanionBuilder =
    WarrantyClaimsCompanion Function({
      Value<int> id,
      Value<int> itemId,
      Value<String> title,
      Value<String> status,
      Value<String?> claimNumber,
      Value<DateTime?> filedAt,
      Value<DateTime?> resolvedAt,
      Value<double?> amountClaimed,
      Value<double?> amountApproved,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$WarrantyClaimsTableReferences
    extends
        BaseReferences<
          _$HomeKeepDatabase,
          $WarrantyClaimsTable,
          WarrantyClaim
        > {
  $$WarrantyClaimsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $HomeItemsTable _itemIdTable(_$HomeKeepDatabase db) =>
      db.homeItems.createAlias('warranty_claims__item_id__home_items__id');

  $$HomeItemsTableProcessedTableManager get itemId {
    final $_column = $_itemColumn<int>('item_id')!;

    final manager = $$HomeItemsTableTableManager(
      $_db,
      $_db.homeItems,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_itemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$WarrantyClaimsTableFilterComposer
    extends Composer<_$HomeKeepDatabase, $WarrantyClaimsTable> {
  $$WarrantyClaimsTableFilterComposer({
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

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get claimNumber => $composableBuilder(
    column: $table.claimNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get filedAt => $composableBuilder(
    column: $table.filedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get resolvedAt => $composableBuilder(
    column: $table.resolvedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amountClaimed => $composableBuilder(
    column: $table.amountClaimed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amountApproved => $composableBuilder(
    column: $table.amountApproved,
    builder: (column) => ColumnFilters(column),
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

  $$HomeItemsTableFilterComposer get itemId {
    final $$HomeItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.homeItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HomeItemsTableFilterComposer(
            $db: $db,
            $table: $db.homeItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WarrantyClaimsTableOrderingComposer
    extends Composer<_$HomeKeepDatabase, $WarrantyClaimsTable> {
  $$WarrantyClaimsTableOrderingComposer({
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

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get claimNumber => $composableBuilder(
    column: $table.claimNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get filedAt => $composableBuilder(
    column: $table.filedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get resolvedAt => $composableBuilder(
    column: $table.resolvedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amountClaimed => $composableBuilder(
    column: $table.amountClaimed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amountApproved => $composableBuilder(
    column: $table.amountApproved,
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

  $$HomeItemsTableOrderingComposer get itemId {
    final $$HomeItemsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.homeItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HomeItemsTableOrderingComposer(
            $db: $db,
            $table: $db.homeItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WarrantyClaimsTableAnnotationComposer
    extends Composer<_$HomeKeepDatabase, $WarrantyClaimsTable> {
  $$WarrantyClaimsTableAnnotationComposer({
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

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get claimNumber => $composableBuilder(
    column: $table.claimNumber,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get filedAt =>
      $composableBuilder(column: $table.filedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get resolvedAt => $composableBuilder(
    column: $table.resolvedAt,
    builder: (column) => column,
  );

  GeneratedColumn<double> get amountClaimed => $composableBuilder(
    column: $table.amountClaimed,
    builder: (column) => column,
  );

  GeneratedColumn<double> get amountApproved => $composableBuilder(
    column: $table.amountApproved,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$HomeItemsTableAnnotationComposer get itemId {
    final $$HomeItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.homeItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HomeItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.homeItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WarrantyClaimsTableTableManager
    extends
        RootTableManager<
          _$HomeKeepDatabase,
          $WarrantyClaimsTable,
          WarrantyClaim,
          $$WarrantyClaimsTableFilterComposer,
          $$WarrantyClaimsTableOrderingComposer,
          $$WarrantyClaimsTableAnnotationComposer,
          $$WarrantyClaimsTableCreateCompanionBuilder,
          $$WarrantyClaimsTableUpdateCompanionBuilder,
          (WarrantyClaim, $$WarrantyClaimsTableReferences),
          WarrantyClaim,
          PrefetchHooks Function({bool itemId})
        > {
  $$WarrantyClaimsTableTableManager(
    _$HomeKeepDatabase db,
    $WarrantyClaimsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WarrantyClaimsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WarrantyClaimsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WarrantyClaimsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> itemId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> claimNumber = const Value.absent(),
                Value<DateTime?> filedAt = const Value.absent(),
                Value<DateTime?> resolvedAt = const Value.absent(),
                Value<double?> amountClaimed = const Value.absent(),
                Value<double?> amountApproved = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => WarrantyClaimsCompanion(
                id: id,
                itemId: itemId,
                title: title,
                status: status,
                claimNumber: claimNumber,
                filedAt: filedAt,
                resolvedAt: resolvedAt,
                amountClaimed: amountClaimed,
                amountApproved: amountApproved,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int itemId,
                required String title,
                Value<String> status = const Value.absent(),
                Value<String?> claimNumber = const Value.absent(),
                Value<DateTime?> filedAt = const Value.absent(),
                Value<DateTime?> resolvedAt = const Value.absent(),
                Value<double?> amountClaimed = const Value.absent(),
                Value<double?> amountApproved = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => WarrantyClaimsCompanion.insert(
                id: id,
                itemId: itemId,
                title: title,
                status: status,
                claimNumber: claimNumber,
                filedAt: filedAt,
                resolvedAt: resolvedAt,
                amountClaimed: amountClaimed,
                amountApproved: amountApproved,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WarrantyClaimsTable, WarrantyClaim>(table),
                  $$WarrantyClaimsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({itemId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (itemId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.itemId,
                        referencedTable: $$WarrantyClaimsTableReferences
                            ._itemIdTable(db),
                        referencedColumn: $$WarrantyClaimsTableReferences
                            ._itemIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$WarrantyClaimsTableProcessedTableManager =
    ProcessedTableManager<
      _$HomeKeepDatabase,
      $WarrantyClaimsTable,
      WarrantyClaim,
      $$WarrantyClaimsTableFilterComposer,
      $$WarrantyClaimsTableOrderingComposer,
      $$WarrantyClaimsTableAnnotationComposer,
      $$WarrantyClaimsTableCreateCompanionBuilder,
      $$WarrantyClaimsTableUpdateCompanionBuilder,
      (WarrantyClaim, $$WarrantyClaimsTableReferences),
      WarrantyClaim,
      PrefetchHooks Function({bool itemId})
    >;
typedef $$SafetyChecksTableCreateCompanionBuilder =
    SafetyChecksCompanion Function({
      Value<int> id,
      required String name,
      Value<String> safetyType,
      Value<int?> roomId,
      Value<int?> itemId,
      Value<DateTime?> installedAt,
      Value<DateTime?> expiresAt,
      Value<DateTime?> lastCheckedAt,
      Value<int> intervalDays,
      Value<String?> notes,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$SafetyChecksTableUpdateCompanionBuilder =
    SafetyChecksCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> safetyType,
      Value<int?> roomId,
      Value<int?> itemId,
      Value<DateTime?> installedAt,
      Value<DateTime?> expiresAt,
      Value<DateTime?> lastCheckedAt,
      Value<int> intervalDays,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$SafetyChecksTableReferences
    extends
        BaseReferences<_$HomeKeepDatabase, $SafetyChecksTable, SafetyCheck> {
  $$SafetyChecksTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $RoomsTable _roomIdTable(_$HomeKeepDatabase db) =>
      db.rooms.createAlias('safety_checks__room_id__rooms__id');

  $$RoomsTableProcessedTableManager? get roomId {
    final $_column = $_itemColumn<int>('room_id');
    if ($_column == null) return null;
    final manager = $$RoomsTableTableManager(
      $_db,
      $_db.rooms,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_roomIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $HomeItemsTable _itemIdTable(_$HomeKeepDatabase db) =>
      db.homeItems.createAlias('safety_checks__item_id__home_items__id');

  $$HomeItemsTableProcessedTableManager? get itemId {
    final $_column = $_itemColumn<int>('item_id');
    if ($_column == null) return null;
    final manager = $$HomeItemsTableTableManager(
      $_db,
      $_db.homeItems,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_itemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SafetyChecksTableFilterComposer
    extends Composer<_$HomeKeepDatabase, $SafetyChecksTable> {
  $$SafetyChecksTableFilterComposer({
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

  ColumnFilters<String> get safetyType => $composableBuilder(
    column: $table.safetyType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get installedAt => $composableBuilder(
    column: $table.installedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get expiresAt => $composableBuilder(
    column: $table.expiresAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastCheckedAt => $composableBuilder(
    column: $table.lastCheckedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => ColumnFilters(column),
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

  $$RoomsTableFilterComposer get roomId {
    final $$RoomsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableFilterComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$HomeItemsTableFilterComposer get itemId {
    final $$HomeItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.homeItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HomeItemsTableFilterComposer(
            $db: $db,
            $table: $db.homeItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SafetyChecksTableOrderingComposer
    extends Composer<_$HomeKeepDatabase, $SafetyChecksTable> {
  $$SafetyChecksTableOrderingComposer({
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

  ColumnOrderings<String> get safetyType => $composableBuilder(
    column: $table.safetyType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get installedAt => $composableBuilder(
    column: $table.installedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get expiresAt => $composableBuilder(
    column: $table.expiresAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastCheckedAt => $composableBuilder(
    column: $table.lastCheckedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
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

  $$RoomsTableOrderingComposer get roomId {
    final $$RoomsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableOrderingComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$HomeItemsTableOrderingComposer get itemId {
    final $$HomeItemsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.homeItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HomeItemsTableOrderingComposer(
            $db: $db,
            $table: $db.homeItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SafetyChecksTableAnnotationComposer
    extends Composer<_$HomeKeepDatabase, $SafetyChecksTable> {
  $$SafetyChecksTableAnnotationComposer({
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

  GeneratedColumn<String> get safetyType => $composableBuilder(
    column: $table.safetyType,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get installedAt => $composableBuilder(
    column: $table.installedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get expiresAt =>
      $composableBuilder(column: $table.expiresAt, builder: (column) => column);

  GeneratedColumn<DateTime> get lastCheckedAt => $composableBuilder(
    column: $table.lastCheckedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get intervalDays => $composableBuilder(
    column: $table.intervalDays,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$RoomsTableAnnotationComposer get roomId {
    final $$RoomsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableAnnotationComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$HomeItemsTableAnnotationComposer get itemId {
    final $$HomeItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.homeItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HomeItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.homeItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SafetyChecksTableTableManager
    extends
        RootTableManager<
          _$HomeKeepDatabase,
          $SafetyChecksTable,
          SafetyCheck,
          $$SafetyChecksTableFilterComposer,
          $$SafetyChecksTableOrderingComposer,
          $$SafetyChecksTableAnnotationComposer,
          $$SafetyChecksTableCreateCompanionBuilder,
          $$SafetyChecksTableUpdateCompanionBuilder,
          (SafetyCheck, $$SafetyChecksTableReferences),
          SafetyCheck,
          PrefetchHooks Function({bool roomId, bool itemId})
        > {
  $$SafetyChecksTableTableManager(
    _$HomeKeepDatabase db,
    $SafetyChecksTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SafetyChecksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SafetyChecksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SafetyChecksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> safetyType = const Value.absent(),
                Value<int?> roomId = const Value.absent(),
                Value<int?> itemId = const Value.absent(),
                Value<DateTime?> installedAt = const Value.absent(),
                Value<DateTime?> expiresAt = const Value.absent(),
                Value<DateTime?> lastCheckedAt = const Value.absent(),
                Value<int> intervalDays = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => SafetyChecksCompanion(
                id: id,
                name: name,
                safetyType: safetyType,
                roomId: roomId,
                itemId: itemId,
                installedAt: installedAt,
                expiresAt: expiresAt,
                lastCheckedAt: lastCheckedAt,
                intervalDays: intervalDays,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String> safetyType = const Value.absent(),
                Value<int?> roomId = const Value.absent(),
                Value<int?> itemId = const Value.absent(),
                Value<DateTime?> installedAt = const Value.absent(),
                Value<DateTime?> expiresAt = const Value.absent(),
                Value<DateTime?> lastCheckedAt = const Value.absent(),
                Value<int> intervalDays = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => SafetyChecksCompanion.insert(
                id: id,
                name: name,
                safetyType: safetyType,
                roomId: roomId,
                itemId: itemId,
                installedAt: installedAt,
                expiresAt: expiresAt,
                lastCheckedAt: lastCheckedAt,
                intervalDays: intervalDays,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SafetyChecksTable, SafetyCheck>(table),
                  $$SafetyChecksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({roomId = false, itemId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (roomId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.roomId,
                        referencedTable: $$SafetyChecksTableReferences
                            ._roomIdTable(db),
                        referencedColumn: $$SafetyChecksTableReferences
                            ._roomIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (itemId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.itemId,
                        referencedTable: $$SafetyChecksTableReferences
                            ._itemIdTable(db),
                        referencedColumn: $$SafetyChecksTableReferences
                            ._itemIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$SafetyChecksTableProcessedTableManager =
    ProcessedTableManager<
      _$HomeKeepDatabase,
      $SafetyChecksTable,
      SafetyCheck,
      $$SafetyChecksTableFilterComposer,
      $$SafetyChecksTableOrderingComposer,
      $$SafetyChecksTableAnnotationComposer,
      $$SafetyChecksTableCreateCompanionBuilder,
      $$SafetyChecksTableUpdateCompanionBuilder,
      (SafetyCheck, $$SafetyChecksTableReferences),
      SafetyCheck,
      PrefetchHooks Function({bool roomId, bool itemId})
    >;
typedef $$ExpiringDocumentsTableCreateCompanionBuilder =
    ExpiringDocumentsCompanion Function({
      Value<int> id,
      required String title,
      Value<String> docType,
      Value<int?> itemId,
      Value<DateTime?> issuedAt,
      required DateTime expiresAt,
      Value<int> reminderDays,
      Value<String?> notes,
      required DateTime createdAt,
      required DateTime updatedAt,
    });
typedef $$ExpiringDocumentsTableUpdateCompanionBuilder =
    ExpiringDocumentsCompanion Function({
      Value<int> id,
      Value<String> title,
      Value<String> docType,
      Value<int?> itemId,
      Value<DateTime?> issuedAt,
      Value<DateTime> expiresAt,
      Value<int> reminderDays,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$ExpiringDocumentsTableReferences
    extends
        BaseReferences<
          _$HomeKeepDatabase,
          $ExpiringDocumentsTable,
          ExpiringDocument
        > {
  $$ExpiringDocumentsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $HomeItemsTable _itemIdTable(_$HomeKeepDatabase db) =>
      db.homeItems.createAlias('expiring_documents__item_id__home_items__id');

  $$HomeItemsTableProcessedTableManager? get itemId {
    final $_column = $_itemColumn<int>('item_id');
    if ($_column == null) return null;
    final manager = $$HomeItemsTableTableManager(
      $_db,
      $_db.homeItems,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_itemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ExpiringDocumentsTableFilterComposer
    extends Composer<_$HomeKeepDatabase, $ExpiringDocumentsTable> {
  $$ExpiringDocumentsTableFilterComposer({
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

  ColumnFilters<String> get docType => $composableBuilder(
    column: $table.docType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get issuedAt => $composableBuilder(
    column: $table.issuedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get expiresAt => $composableBuilder(
    column: $table.expiresAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reminderDays => $composableBuilder(
    column: $table.reminderDays,
    builder: (column) => ColumnFilters(column),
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

  $$HomeItemsTableFilterComposer get itemId {
    final $$HomeItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.homeItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HomeItemsTableFilterComposer(
            $db: $db,
            $table: $db.homeItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExpiringDocumentsTableOrderingComposer
    extends Composer<_$HomeKeepDatabase, $ExpiringDocumentsTable> {
  $$ExpiringDocumentsTableOrderingComposer({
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

  ColumnOrderings<String> get docType => $composableBuilder(
    column: $table.docType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get issuedAt => $composableBuilder(
    column: $table.issuedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get expiresAt => $composableBuilder(
    column: $table.expiresAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reminderDays => $composableBuilder(
    column: $table.reminderDays,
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

  $$HomeItemsTableOrderingComposer get itemId {
    final $$HomeItemsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.homeItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HomeItemsTableOrderingComposer(
            $db: $db,
            $table: $db.homeItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExpiringDocumentsTableAnnotationComposer
    extends Composer<_$HomeKeepDatabase, $ExpiringDocumentsTable> {
  $$ExpiringDocumentsTableAnnotationComposer({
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

  GeneratedColumn<String> get docType =>
      $composableBuilder(column: $table.docType, builder: (column) => column);

  GeneratedColumn<DateTime> get issuedAt =>
      $composableBuilder(column: $table.issuedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get expiresAt =>
      $composableBuilder(column: $table.expiresAt, builder: (column) => column);

  GeneratedColumn<int> get reminderDays => $composableBuilder(
    column: $table.reminderDays,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$HomeItemsTableAnnotationComposer get itemId {
    final $$HomeItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.homeItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HomeItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.homeItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExpiringDocumentsTableTableManager
    extends
        RootTableManager<
          _$HomeKeepDatabase,
          $ExpiringDocumentsTable,
          ExpiringDocument,
          $$ExpiringDocumentsTableFilterComposer,
          $$ExpiringDocumentsTableOrderingComposer,
          $$ExpiringDocumentsTableAnnotationComposer,
          $$ExpiringDocumentsTableCreateCompanionBuilder,
          $$ExpiringDocumentsTableUpdateCompanionBuilder,
          (ExpiringDocument, $$ExpiringDocumentsTableReferences),
          ExpiringDocument,
          PrefetchHooks Function({bool itemId})
        > {
  $$ExpiringDocumentsTableTableManager(
    _$HomeKeepDatabase db,
    $ExpiringDocumentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExpiringDocumentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExpiringDocumentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExpiringDocumentsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> docType = const Value.absent(),
                Value<int?> itemId = const Value.absent(),
                Value<DateTime?> issuedAt = const Value.absent(),
                Value<DateTime> expiresAt = const Value.absent(),
                Value<int> reminderDays = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => ExpiringDocumentsCompanion(
                id: id,
                title: title,
                docType: docType,
                itemId: itemId,
                issuedAt: issuedAt,
                expiresAt: expiresAt,
                reminderDays: reminderDays,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                Value<String> docType = const Value.absent(),
                Value<int?> itemId = const Value.absent(),
                Value<DateTime?> issuedAt = const Value.absent(),
                required DateTime expiresAt,
                Value<int> reminderDays = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => ExpiringDocumentsCompanion.insert(
                id: id,
                title: title,
                docType: docType,
                itemId: itemId,
                issuedAt: issuedAt,
                expiresAt: expiresAt,
                reminderDays: reminderDays,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ExpiringDocumentsTable, ExpiringDocument>(table),
                  $$ExpiringDocumentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({itemId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (itemId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.itemId,
                        referencedTable: $$ExpiringDocumentsTableReferences
                            ._itemIdTable(db),
                        referencedColumn: $$ExpiringDocumentsTableReferences
                            ._itemIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ExpiringDocumentsTableProcessedTableManager =
    ProcessedTableManager<
      _$HomeKeepDatabase,
      $ExpiringDocumentsTable,
      ExpiringDocument,
      $$ExpiringDocumentsTableFilterComposer,
      $$ExpiringDocumentsTableOrderingComposer,
      $$ExpiringDocumentsTableAnnotationComposer,
      $$ExpiringDocumentsTableCreateCompanionBuilder,
      $$ExpiringDocumentsTableUpdateCompanionBuilder,
      (ExpiringDocument, $$ExpiringDocumentsTableReferences),
      ExpiringDocument,
      PrefetchHooks Function({bool itemId})
    >;
typedef $$ProjectsTableCreateCompanionBuilder = ProjectsCompanion Function({
  Value<int> id,
  required String name,
  Value<int?> roomId,
  Value<String> status,
  Value<double?> budget,
  Value<DateTime?> startDate,
  Value<DateTime?> targetDate,
  Value<String?> notes,
  required DateTime createdAt,
  required DateTime updatedAt,
});
typedef $$ProjectsTableUpdateCompanionBuilder = ProjectsCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<int?> roomId,
  Value<String> status,
  Value<double?> budget,
  Value<DateTime?> startDate,
  Value<DateTime?> targetDate,
  Value<String?> notes,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});

final class $$ProjectsTableReferences
    extends BaseReferences<_$HomeKeepDatabase, $ProjectsTable, Project> {
  $$ProjectsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $RoomsTable _roomIdTable(_$HomeKeepDatabase db) =>
      db.rooms.createAlias('projects__room_id__rooms__id');

  $$RoomsTableProcessedTableManager? get roomId {
    final $_column = $_itemColumn<int>('room_id');
    if ($_column == null) return null;
    final manager = $$RoomsTableTableManager(
      $_db,
      $_db.rooms,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_roomIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ProjectTasksTable, List<ProjectTask>>
  _projectTasksRefsTable(_$HomeKeepDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.projectTasks,
        aliasName: 'projects__id__project_tasks__project_id',
      );

  $$ProjectTasksTableProcessedTableManager get projectTasksRefs {
    final manager = $$ProjectTasksTableTableManager(
      $_db,
      $_db.projectTasks,
    ).filter((f) => f.projectId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_projectTasksRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProjectsTableFilterComposer
    extends Composer<_$HomeKeepDatabase, $ProjectsTable> {
  $$ProjectsTableFilterComposer({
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

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get budget => $composableBuilder(
    column: $table.budget,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get targetDate => $composableBuilder(
    column: $table.targetDate,
    builder: (column) => ColumnFilters(column),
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

  $$RoomsTableFilterComposer get roomId {
    final $$RoomsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableFilterComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> projectTasksRefs(
    Expression<bool> Function($$ProjectTasksTableFilterComposer f) f,
  ) {
    final $$ProjectTasksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.projectTasks,
      getReferencedColumn: (t) => t.projectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectTasksTableFilterComposer(
            $db: $db,
            $table: $db.projectTasks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProjectsTableOrderingComposer
    extends Composer<_$HomeKeepDatabase, $ProjectsTable> {
  $$ProjectsTableOrderingComposer({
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

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get budget => $composableBuilder(
    column: $table.budget,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get targetDate => $composableBuilder(
    column: $table.targetDate,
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

  $$RoomsTableOrderingComposer get roomId {
    final $$RoomsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableOrderingComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectsTableAnnotationComposer
    extends Composer<_$HomeKeepDatabase, $ProjectsTable> {
  $$ProjectsTableAnnotationComposer({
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

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<double> get budget =>
      $composableBuilder(column: $table.budget, builder: (column) => column);

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get targetDate => $composableBuilder(
    column: $table.targetDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$RoomsTableAnnotationComposer get roomId {
    final $$RoomsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableAnnotationComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> projectTasksRefs<T extends Object>(
    Expression<T> Function($$ProjectTasksTableAnnotationComposer a) f,
  ) {
    final $$ProjectTasksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.projectTasks,
      getReferencedColumn: (t) => t.projectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectTasksTableAnnotationComposer(
            $db: $db,
            $table: $db.projectTasks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProjectsTableTableManager
    extends
        RootTableManager<
          _$HomeKeepDatabase,
          $ProjectsTable,
          Project,
          $$ProjectsTableFilterComposer,
          $$ProjectsTableOrderingComposer,
          $$ProjectsTableAnnotationComposer,
          $$ProjectsTableCreateCompanionBuilder,
          $$ProjectsTableUpdateCompanionBuilder,
          (Project, $$ProjectsTableReferences),
          Project,
          PrefetchHooks Function({bool roomId, bool projectTasksRefs})
        > {
  $$ProjectsTableTableManager(_$HomeKeepDatabase db, $ProjectsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProjectsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProjectsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProjectsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int?> roomId = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<double?> budget = const Value.absent(),
                Value<DateTime?> startDate = const Value.absent(),
                Value<DateTime?> targetDate = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => ProjectsCompanion(
                id: id,
                name: name,
                roomId: roomId,
                status: status,
                budget: budget,
                startDate: startDate,
                targetDate: targetDate,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<int?> roomId = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<double?> budget = const Value.absent(),
                Value<DateTime?> startDate = const Value.absent(),
                Value<DateTime?> targetDate = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
              }) => ProjectsCompanion.insert(
                id: id,
                name: name,
                roomId: roomId,
                status: status,
                budget: budget,
                startDate: startDate,
                targetDate: targetDate,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProjectsTable, Project>(table),
                  $$ProjectsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({roomId = false, projectTasksRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (projectTasksRefs) db.projectTasks],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (roomId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.roomId,
                        referencedTable: $$ProjectsTableReferences._roomIdTable(
                          db,
                        ),
                        referencedColumn: $$ProjectsTableReferences
                            ._roomIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (projectTasksRefs)
                    await $_getPrefetchedDataByColumns<
                      Project,
                      $ProjectsTable,
                      ProjectTask,
                      $ProjectTasksTable
                    >(
                      currentTable: table,
                      referencedTable: $$ProjectsTableReferences
                          ._projectTasksRefsTable(db),
                      managerFromTypedResult: (p0) => $$ProjectsTableReferences(
                        db,
                        table,
                        p0,
                      ).projectTasksRefs,
                      currentColumn: 'id',
                      referencedColumn: 'project_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ProjectsTableProcessedTableManager =
    ProcessedTableManager<
      _$HomeKeepDatabase,
      $ProjectsTable,
      Project,
      $$ProjectsTableFilterComposer,
      $$ProjectsTableOrderingComposer,
      $$ProjectsTableAnnotationComposer,
      $$ProjectsTableCreateCompanionBuilder,
      $$ProjectsTableUpdateCompanionBuilder,
      (Project, $$ProjectsTableReferences),
      Project,
      PrefetchHooks Function({bool roomId, bool projectTasksRefs})
    >;
typedef $$ProjectTasksTableCreateCompanionBuilder =
    ProjectTasksCompanion Function({
      Value<int> id,
      required int projectId,
      required String title,
      Value<bool> isDone,
      Value<double?> estimatedCost,
      Value<double?> actualCost,
      Value<DateTime?> dueDate,
      Value<int> sortOrder,
      Value<String?> notes,
      required DateTime createdAt,
    });
typedef $$ProjectTasksTableUpdateCompanionBuilder =
    ProjectTasksCompanion Function({
      Value<int> id,
      Value<int> projectId,
      Value<String> title,
      Value<bool> isDone,
      Value<double?> estimatedCost,
      Value<double?> actualCost,
      Value<DateTime?> dueDate,
      Value<int> sortOrder,
      Value<String?> notes,
      Value<DateTime> createdAt,
    });

final class $$ProjectTasksTableReferences
    extends
        BaseReferences<_$HomeKeepDatabase, $ProjectTasksTable, ProjectTask> {
  $$ProjectTasksTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProjectsTable _projectIdTable(_$HomeKeepDatabase db) =>
      db.projects.createAlias('project_tasks__project_id__projects__id');

  $$ProjectsTableProcessedTableManager get projectId {
    final $_column = $_itemColumn<int>('project_id')!;

    final manager = $$ProjectsTableTableManager(
      $_db,
      $_db.projects,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_projectIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ProjectTasksTableFilterComposer
    extends Composer<_$HomeKeepDatabase, $ProjectTasksTable> {
  $$ProjectTasksTableFilterComposer({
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

  ColumnFilters<bool> get isDone => $composableBuilder(
    column: $table.isDone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get estimatedCost => $composableBuilder(
    column: $table.estimatedCost,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get actualCost => $composableBuilder(
    column: $table.actualCost,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProjectsTableFilterComposer get projectId {
    final $$ProjectsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableFilterComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectTasksTableOrderingComposer
    extends Composer<_$HomeKeepDatabase, $ProjectTasksTable> {
  $$ProjectTasksTableOrderingComposer({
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

  ColumnOrderings<bool> get isDone => $composableBuilder(
    column: $table.isDone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get estimatedCost => $composableBuilder(
    column: $table.estimatedCost,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get actualCost => $composableBuilder(
    column: $table.actualCost,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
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

  $$ProjectsTableOrderingComposer get projectId {
    final $$ProjectsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableOrderingComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectTasksTableAnnotationComposer
    extends Composer<_$HomeKeepDatabase, $ProjectTasksTable> {
  $$ProjectTasksTableAnnotationComposer({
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

  GeneratedColumn<bool> get isDone =>
      $composableBuilder(column: $table.isDone, builder: (column) => column);

  GeneratedColumn<double> get estimatedCost => $composableBuilder(
    column: $table.estimatedCost,
    builder: (column) => column,
  );

  GeneratedColumn<double> get actualCost => $composableBuilder(
    column: $table.actualCost,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get dueDate =>
      $composableBuilder(column: $table.dueDate, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$ProjectsTableAnnotationComposer get projectId {
    final $$ProjectsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableAnnotationComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectTasksTableTableManager
    extends
        RootTableManager<
          _$HomeKeepDatabase,
          $ProjectTasksTable,
          ProjectTask,
          $$ProjectTasksTableFilterComposer,
          $$ProjectTasksTableOrderingComposer,
          $$ProjectTasksTableAnnotationComposer,
          $$ProjectTasksTableCreateCompanionBuilder,
          $$ProjectTasksTableUpdateCompanionBuilder,
          (ProjectTask, $$ProjectTasksTableReferences),
          ProjectTask,
          PrefetchHooks Function({bool projectId})
        > {
  $$ProjectTasksTableTableManager(
    _$HomeKeepDatabase db,
    $ProjectTasksTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProjectTasksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProjectTasksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProjectTasksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> projectId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<bool> isDone = const Value.absent(),
                Value<double?> estimatedCost = const Value.absent(),
                Value<double?> actualCost = const Value.absent(),
                Value<DateTime?> dueDate = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ProjectTasksCompanion(
                id: id,
                projectId: projectId,
                title: title,
                isDone: isDone,
                estimatedCost: estimatedCost,
                actualCost: actualCost,
                dueDate: dueDate,
                sortOrder: sortOrder,
                notes: notes,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int projectId,
                required String title,
                Value<bool> isDone = const Value.absent(),
                Value<double?> estimatedCost = const Value.absent(),
                Value<double?> actualCost = const Value.absent(),
                Value<DateTime?> dueDate = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required DateTime createdAt,
              }) => ProjectTasksCompanion.insert(
                id: id,
                projectId: projectId,
                title: title,
                isDone: isDone,
                estimatedCost: estimatedCost,
                actualCost: actualCost,
                dueDate: dueDate,
                sortOrder: sortOrder,
                notes: notes,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProjectTasksTable, ProjectTask>(table),
                  $$ProjectTasksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({projectId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (projectId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.projectId,
                        referencedTable: $$ProjectTasksTableReferences
                            ._projectIdTable(db),
                        referencedColumn: $$ProjectTasksTableReferences
                            ._projectIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ProjectTasksTableProcessedTableManager =
    ProcessedTableManager<
      _$HomeKeepDatabase,
      $ProjectTasksTable,
      ProjectTask,
      $$ProjectTasksTableFilterComposer,
      $$ProjectTasksTableOrderingComposer,
      $$ProjectTasksTableAnnotationComposer,
      $$ProjectTasksTableCreateCompanionBuilder,
      $$ProjectTasksTableUpdateCompanionBuilder,
      (ProjectTask, $$ProjectTasksTableReferences),
      ProjectTask,
      PrefetchHooks Function({bool projectId})
    >;
typedef $$InspectionsTableCreateCompanionBuilder =
    InspectionsCompanion Function({
      Value<int> id,
      Value<int?> roomId,
      required DateTime inspectedAt,
      Value<int> structureScore,
      Value<int> cleanlinessScore,
      Value<int> safetyScore,
      Value<int> systemsScore,
      Value<String?> inspector,
      Value<String?> notes,
      required DateTime createdAt,
    });
typedef $$InspectionsTableUpdateCompanionBuilder =
    InspectionsCompanion Function({
      Value<int> id,
      Value<int?> roomId,
      Value<DateTime> inspectedAt,
      Value<int> structureScore,
      Value<int> cleanlinessScore,
      Value<int> safetyScore,
      Value<int> systemsScore,
      Value<String?> inspector,
      Value<String?> notes,
      Value<DateTime> createdAt,
    });

final class $$InspectionsTableReferences
    extends BaseReferences<_$HomeKeepDatabase, $InspectionsTable, Inspection> {
  $$InspectionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $RoomsTable _roomIdTable(_$HomeKeepDatabase db) =>
      db.rooms.createAlias('inspections__room_id__rooms__id');

  $$RoomsTableProcessedTableManager? get roomId {
    final $_column = $_itemColumn<int>('room_id');
    if ($_column == null) return null;
    final manager = $$RoomsTableTableManager(
      $_db,
      $_db.rooms,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_roomIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$InspectionsTableFilterComposer
    extends Composer<_$HomeKeepDatabase, $InspectionsTable> {
  $$InspectionsTableFilterComposer({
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

  ColumnFilters<DateTime> get inspectedAt => $composableBuilder(
    column: $table.inspectedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get structureScore => $composableBuilder(
    column: $table.structureScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cleanlinessScore => $composableBuilder(
    column: $table.cleanlinessScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get safetyScore => $composableBuilder(
    column: $table.safetyScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get systemsScore => $composableBuilder(
    column: $table.systemsScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get inspector => $composableBuilder(
    column: $table.inspector,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$RoomsTableFilterComposer get roomId {
    final $$RoomsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableFilterComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InspectionsTableOrderingComposer
    extends Composer<_$HomeKeepDatabase, $InspectionsTable> {
  $$InspectionsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get inspectedAt => $composableBuilder(
    column: $table.inspectedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get structureScore => $composableBuilder(
    column: $table.structureScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cleanlinessScore => $composableBuilder(
    column: $table.cleanlinessScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get safetyScore => $composableBuilder(
    column: $table.safetyScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get systemsScore => $composableBuilder(
    column: $table.systemsScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get inspector => $composableBuilder(
    column: $table.inspector,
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

  $$RoomsTableOrderingComposer get roomId {
    final $$RoomsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableOrderingComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InspectionsTableAnnotationComposer
    extends Composer<_$HomeKeepDatabase, $InspectionsTable> {
  $$InspectionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get inspectedAt => $composableBuilder(
    column: $table.inspectedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get structureScore => $composableBuilder(
    column: $table.structureScore,
    builder: (column) => column,
  );

  GeneratedColumn<int> get cleanlinessScore => $composableBuilder(
    column: $table.cleanlinessScore,
    builder: (column) => column,
  );

  GeneratedColumn<int> get safetyScore => $composableBuilder(
    column: $table.safetyScore,
    builder: (column) => column,
  );

  GeneratedColumn<int> get systemsScore => $composableBuilder(
    column: $table.systemsScore,
    builder: (column) => column,
  );

  GeneratedColumn<String> get inspector =>
      $composableBuilder(column: $table.inspector, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$RoomsTableAnnotationComposer get roomId {
    final $$RoomsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableAnnotationComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InspectionsTableTableManager
    extends
        RootTableManager<
          _$HomeKeepDatabase,
          $InspectionsTable,
          Inspection,
          $$InspectionsTableFilterComposer,
          $$InspectionsTableOrderingComposer,
          $$InspectionsTableAnnotationComposer,
          $$InspectionsTableCreateCompanionBuilder,
          $$InspectionsTableUpdateCompanionBuilder,
          (Inspection, $$InspectionsTableReferences),
          Inspection,
          PrefetchHooks Function({bool roomId})
        > {
  $$InspectionsTableTableManager(_$HomeKeepDatabase db, $InspectionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InspectionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InspectionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InspectionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> roomId = const Value.absent(),
                Value<DateTime> inspectedAt = const Value.absent(),
                Value<int> structureScore = const Value.absent(),
                Value<int> cleanlinessScore = const Value.absent(),
                Value<int> safetyScore = const Value.absent(),
                Value<int> systemsScore = const Value.absent(),
                Value<String?> inspector = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => InspectionsCompanion(
                id: id,
                roomId: roomId,
                inspectedAt: inspectedAt,
                structureScore: structureScore,
                cleanlinessScore: cleanlinessScore,
                safetyScore: safetyScore,
                systemsScore: systemsScore,
                inspector: inspector,
                notes: notes,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> roomId = const Value.absent(),
                required DateTime inspectedAt,
                Value<int> structureScore = const Value.absent(),
                Value<int> cleanlinessScore = const Value.absent(),
                Value<int> safetyScore = const Value.absent(),
                Value<int> systemsScore = const Value.absent(),
                Value<String?> inspector = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required DateTime createdAt,
              }) => InspectionsCompanion.insert(
                id: id,
                roomId: roomId,
                inspectedAt: inspectedAt,
                structureScore: structureScore,
                cleanlinessScore: cleanlinessScore,
                safetyScore: safetyScore,
                systemsScore: systemsScore,
                inspector: inspector,
                notes: notes,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$InspectionsTable, Inspection>(table),
                  $$InspectionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({roomId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (roomId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.roomId,
                        referencedTable: $$InspectionsTableReferences
                            ._roomIdTable(db),
                        referencedColumn: $$InspectionsTableReferences
                            ._roomIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$InspectionsTableProcessedTableManager =
    ProcessedTableManager<
      _$HomeKeepDatabase,
      $InspectionsTable,
      Inspection,
      $$InspectionsTableFilterComposer,
      $$InspectionsTableOrderingComposer,
      $$InspectionsTableAnnotationComposer,
      $$InspectionsTableCreateCompanionBuilder,
      $$InspectionsTableUpdateCompanionBuilder,
      (Inspection, $$InspectionsTableReferences),
      Inspection,
      PrefetchHooks Function({bool roomId})
    >;
typedef $$SeasonalPlansTableCreateCompanionBuilder =
    SeasonalPlansCompanion Function({
      Value<int> id,
      required String season,
      required int year,
      Value<int> confirmedCount,
      required DateTime createdAt,
    });
typedef $$SeasonalPlansTableUpdateCompanionBuilder =
    SeasonalPlansCompanion Function({
      Value<int> id,
      Value<String> season,
      Value<int> year,
      Value<int> confirmedCount,
      Value<DateTime> createdAt,
    });

class $$SeasonalPlansTableFilterComposer
    extends Composer<_$HomeKeepDatabase, $SeasonalPlansTable> {
  $$SeasonalPlansTableFilterComposer({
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

  ColumnFilters<String> get season => $composableBuilder(
    column: $table.season,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get confirmedCount => $composableBuilder(
    column: $table.confirmedCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SeasonalPlansTableOrderingComposer
    extends Composer<_$HomeKeepDatabase, $SeasonalPlansTable> {
  $$SeasonalPlansTableOrderingComposer({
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

  ColumnOrderings<String> get season => $composableBuilder(
    column: $table.season,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get confirmedCount => $composableBuilder(
    column: $table.confirmedCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SeasonalPlansTableAnnotationComposer
    extends Composer<_$HomeKeepDatabase, $SeasonalPlansTable> {
  $$SeasonalPlansTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get season =>
      $composableBuilder(column: $table.season, builder: (column) => column);

  GeneratedColumn<int> get year =>
      $composableBuilder(column: $table.year, builder: (column) => column);

  GeneratedColumn<int> get confirmedCount => $composableBuilder(
    column: $table.confirmedCount,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$SeasonalPlansTableTableManager
    extends
        RootTableManager<
          _$HomeKeepDatabase,
          $SeasonalPlansTable,
          SeasonalPlan,
          $$SeasonalPlansTableFilterComposer,
          $$SeasonalPlansTableOrderingComposer,
          $$SeasonalPlansTableAnnotationComposer,
          $$SeasonalPlansTableCreateCompanionBuilder,
          $$SeasonalPlansTableUpdateCompanionBuilder,
          (
            SeasonalPlan,
            BaseReferences<
              _$HomeKeepDatabase,
              $SeasonalPlansTable,
              SeasonalPlan
            >,
          ),
          SeasonalPlan,
          PrefetchHooks Function()
        > {
  $$SeasonalPlansTableTableManager(
    _$HomeKeepDatabase db,
    $SeasonalPlansTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SeasonalPlansTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SeasonalPlansTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SeasonalPlansTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> season = const Value.absent(),
                Value<int> year = const Value.absent(),
                Value<int> confirmedCount = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => SeasonalPlansCompanion(
                id: id,
                season: season,
                year: year,
                confirmedCount: confirmedCount,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String season,
                required int year,
                Value<int> confirmedCount = const Value.absent(),
                required DateTime createdAt,
              }) => SeasonalPlansCompanion.insert(
                id: id,
                season: season,
                year: year,
                confirmedCount: confirmedCount,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SeasonalPlansTable, SeasonalPlan>(table),
                  BaseReferences<
                    _$HomeKeepDatabase,
                    $SeasonalPlansTable,
                    SeasonalPlan
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SeasonalPlansTableProcessedTableManager =
    ProcessedTableManager<
      _$HomeKeepDatabase,
      $SeasonalPlansTable,
      SeasonalPlan,
      $$SeasonalPlansTableFilterComposer,
      $$SeasonalPlansTableOrderingComposer,
      $$SeasonalPlansTableAnnotationComposer,
      $$SeasonalPlansTableCreateCompanionBuilder,
      $$SeasonalPlansTableUpdateCompanionBuilder,
      (
        SeasonalPlan,
        BaseReferences<_$HomeKeepDatabase, $SeasonalPlansTable, SeasonalPlan>,
      ),
      SeasonalPlan,
      PrefetchHooks Function()
    >;
typedef $$SavedFiltersTableCreateCompanionBuilder =
    SavedFiltersCompanion Function({
      Value<int> id,
      required String name,
      Value<String> query,
      Value<int?> roomId,
      Value<String?> category,
      Value<String> sortKey,
      Value<bool> includeArchived,
      required DateTime createdAt,
    });
typedef $$SavedFiltersTableUpdateCompanionBuilder =
    SavedFiltersCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> query,
      Value<int?> roomId,
      Value<String?> category,
      Value<String> sortKey,
      Value<bool> includeArchived,
      Value<DateTime> createdAt,
    });

final class $$SavedFiltersTableReferences
    extends
        BaseReferences<_$HomeKeepDatabase, $SavedFiltersTable, SavedFilter> {
  $$SavedFiltersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $RoomsTable _roomIdTable(_$HomeKeepDatabase db) =>
      db.rooms.createAlias('saved_filters__room_id__rooms__id');

  $$RoomsTableProcessedTableManager? get roomId {
    final $_column = $_itemColumn<int>('room_id');
    if ($_column == null) return null;
    final manager = $$RoomsTableTableManager(
      $_db,
      $_db.rooms,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_roomIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SavedFiltersTableFilterComposer
    extends Composer<_$HomeKeepDatabase, $SavedFiltersTable> {
  $$SavedFiltersTableFilterComposer({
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

  ColumnFilters<String> get query => $composableBuilder(
    column: $table.query,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sortKey => $composableBuilder(
    column: $table.sortKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get includeArchived => $composableBuilder(
    column: $table.includeArchived,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$RoomsTableFilterComposer get roomId {
    final $$RoomsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableFilterComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SavedFiltersTableOrderingComposer
    extends Composer<_$HomeKeepDatabase, $SavedFiltersTable> {
  $$SavedFiltersTableOrderingComposer({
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

  ColumnOrderings<String> get query => $composableBuilder(
    column: $table.query,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sortKey => $composableBuilder(
    column: $table.sortKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get includeArchived => $composableBuilder(
    column: $table.includeArchived,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$RoomsTableOrderingComposer get roomId {
    final $$RoomsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableOrderingComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SavedFiltersTableAnnotationComposer
    extends Composer<_$HomeKeepDatabase, $SavedFiltersTable> {
  $$SavedFiltersTableAnnotationComposer({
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

  GeneratedColumn<String> get query =>
      $composableBuilder(column: $table.query, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get sortKey =>
      $composableBuilder(column: $table.sortKey, builder: (column) => column);

  GeneratedColumn<bool> get includeArchived => $composableBuilder(
    column: $table.includeArchived,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$RoomsTableAnnotationComposer get roomId {
    final $$RoomsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.roomId,
      referencedTable: $db.rooms,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoomsTableAnnotationComposer(
            $db: $db,
            $table: $db.rooms,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SavedFiltersTableTableManager
    extends
        RootTableManager<
          _$HomeKeepDatabase,
          $SavedFiltersTable,
          SavedFilter,
          $$SavedFiltersTableFilterComposer,
          $$SavedFiltersTableOrderingComposer,
          $$SavedFiltersTableAnnotationComposer,
          $$SavedFiltersTableCreateCompanionBuilder,
          $$SavedFiltersTableUpdateCompanionBuilder,
          (SavedFilter, $$SavedFiltersTableReferences),
          SavedFilter,
          PrefetchHooks Function({bool roomId})
        > {
  $$SavedFiltersTableTableManager(
    _$HomeKeepDatabase db,
    $SavedFiltersTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SavedFiltersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SavedFiltersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SavedFiltersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> query = const Value.absent(),
                Value<int?> roomId = const Value.absent(),
                Value<String?> category = const Value.absent(),
                Value<String> sortKey = const Value.absent(),
                Value<bool> includeArchived = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => SavedFiltersCompanion(
                id: id,
                name: name,
                query: query,
                roomId: roomId,
                category: category,
                sortKey: sortKey,
                includeArchived: includeArchived,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String> query = const Value.absent(),
                Value<int?> roomId = const Value.absent(),
                Value<String?> category = const Value.absent(),
                Value<String> sortKey = const Value.absent(),
                Value<bool> includeArchived = const Value.absent(),
                required DateTime createdAt,
              }) => SavedFiltersCompanion.insert(
                id: id,
                name: name,
                query: query,
                roomId: roomId,
                category: category,
                sortKey: sortKey,
                includeArchived: includeArchived,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SavedFiltersTable, SavedFilter>(table),
                  $$SavedFiltersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({roomId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (roomId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.roomId,
                        referencedTable: $$SavedFiltersTableReferences
                            ._roomIdTable(db),
                        referencedColumn: $$SavedFiltersTableReferences
                            ._roomIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$SavedFiltersTableProcessedTableManager =
    ProcessedTableManager<
      _$HomeKeepDatabase,
      $SavedFiltersTable,
      SavedFilter,
      $$SavedFiltersTableFilterComposer,
      $$SavedFiltersTableOrderingComposer,
      $$SavedFiltersTableAnnotationComposer,
      $$SavedFiltersTableCreateCompanionBuilder,
      $$SavedFiltersTableUpdateCompanionBuilder,
      (SavedFilter, $$SavedFiltersTableReferences),
      SavedFilter,
      PrefetchHooks Function({bool roomId})
    >;
typedef $$ItemPhotosTableCreateCompanionBuilder = ItemPhotosCompanion Function({
  Value<int> id,
  required int itemId,
  required String photoPath,
  Value<String?> caption,
  required DateTime takenAt,
  required DateTime createdAt,
});
typedef $$ItemPhotosTableUpdateCompanionBuilder = ItemPhotosCompanion Function({
  Value<int> id,
  Value<int> itemId,
  Value<String> photoPath,
  Value<String?> caption,
  Value<DateTime> takenAt,
  Value<DateTime> createdAt,
});

final class $$ItemPhotosTableReferences
    extends BaseReferences<_$HomeKeepDatabase, $ItemPhotosTable, ItemPhoto> {
  $$ItemPhotosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $HomeItemsTable _itemIdTable(_$HomeKeepDatabase db) =>
      db.homeItems.createAlias('item_photos__item_id__home_items__id');

  $$HomeItemsTableProcessedTableManager get itemId {
    final $_column = $_itemColumn<int>('item_id')!;

    final manager = $$HomeItemsTableTableManager(
      $_db,
      $_db.homeItems,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_itemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ItemPhotosTableFilterComposer
    extends Composer<_$HomeKeepDatabase, $ItemPhotosTable> {
  $$ItemPhotosTableFilterComposer({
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

  ColumnFilters<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get caption => $composableBuilder(
    column: $table.caption,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$HomeItemsTableFilterComposer get itemId {
    final $$HomeItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.homeItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HomeItemsTableFilterComposer(
            $db: $db,
            $table: $db.homeItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ItemPhotosTableOrderingComposer
    extends Composer<_$HomeKeepDatabase, $ItemPhotosTable> {
  $$ItemPhotosTableOrderingComposer({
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

  ColumnOrderings<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get caption => $composableBuilder(
    column: $table.caption,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$HomeItemsTableOrderingComposer get itemId {
    final $$HomeItemsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.homeItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HomeItemsTableOrderingComposer(
            $db: $db,
            $table: $db.homeItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ItemPhotosTableAnnotationComposer
    extends Composer<_$HomeKeepDatabase, $ItemPhotosTable> {
  $$ItemPhotosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get photoPath =>
      $composableBuilder(column: $table.photoPath, builder: (column) => column);

  GeneratedColumn<String> get caption =>
      $composableBuilder(column: $table.caption, builder: (column) => column);

  GeneratedColumn<DateTime> get takenAt =>
      $composableBuilder(column: $table.takenAt, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$HomeItemsTableAnnotationComposer get itemId {
    final $$HomeItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.homeItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HomeItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.homeItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ItemPhotosTableTableManager
    extends
        RootTableManager<
          _$HomeKeepDatabase,
          $ItemPhotosTable,
          ItemPhoto,
          $$ItemPhotosTableFilterComposer,
          $$ItemPhotosTableOrderingComposer,
          $$ItemPhotosTableAnnotationComposer,
          $$ItemPhotosTableCreateCompanionBuilder,
          $$ItemPhotosTableUpdateCompanionBuilder,
          (ItemPhoto, $$ItemPhotosTableReferences),
          ItemPhoto,
          PrefetchHooks Function({bool itemId})
        > {
  $$ItemPhotosTableTableManager(_$HomeKeepDatabase db, $ItemPhotosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ItemPhotosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ItemPhotosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ItemPhotosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> itemId = const Value.absent(),
                Value<String> photoPath = const Value.absent(),
                Value<String?> caption = const Value.absent(),
                Value<DateTime> takenAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ItemPhotosCompanion(
                id: id,
                itemId: itemId,
                photoPath: photoPath,
                caption: caption,
                takenAt: takenAt,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int itemId,
                required String photoPath,
                Value<String?> caption = const Value.absent(),
                required DateTime takenAt,
                required DateTime createdAt,
              }) => ItemPhotosCompanion.insert(
                id: id,
                itemId: itemId,
                photoPath: photoPath,
                caption: caption,
                takenAt: takenAt,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ItemPhotosTable, ItemPhoto>(table),
                  $$ItemPhotosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({itemId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (itemId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.itemId,
                        referencedTable: $$ItemPhotosTableReferences
                            ._itemIdTable(db),
                        referencedColumn: $$ItemPhotosTableReferences
                            ._itemIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ItemPhotosTableProcessedTableManager =
    ProcessedTableManager<
      _$HomeKeepDatabase,
      $ItemPhotosTable,
      ItemPhoto,
      $$ItemPhotosTableFilterComposer,
      $$ItemPhotosTableOrderingComposer,
      $$ItemPhotosTableAnnotationComposer,
      $$ItemPhotosTableCreateCompanionBuilder,
      $$ItemPhotosTableUpdateCompanionBuilder,
      (ItemPhoto, $$ItemPhotosTableReferences),
      ItemPhoto,
      PrefetchHooks Function({bool itemId})
    >;
typedef $$BackupSnapshotsTableCreateCompanionBuilder =
    BackupSnapshotsCompanion Function({
      Value<int> id,
      required String label,
      required int schemaVersion,
      Value<int> recordCount,
      required String payload,
      required DateTime createdAt,
    });
typedef $$BackupSnapshotsTableUpdateCompanionBuilder =
    BackupSnapshotsCompanion Function({
      Value<int> id,
      Value<String> label,
      Value<int> schemaVersion,
      Value<int> recordCount,
      Value<String> payload,
      Value<DateTime> createdAt,
    });

class $$BackupSnapshotsTableFilterComposer
    extends Composer<_$HomeKeepDatabase, $BackupSnapshotsTable> {
  $$BackupSnapshotsTableFilterComposer({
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

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get recordCount => $composableBuilder(
    column: $table.recordCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BackupSnapshotsTableOrderingComposer
    extends Composer<_$HomeKeepDatabase, $BackupSnapshotsTable> {
  $$BackupSnapshotsTableOrderingComposer({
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

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get recordCount => $composableBuilder(
    column: $table.recordCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BackupSnapshotsTableAnnotationComposer
    extends Composer<_$HomeKeepDatabase, $BackupSnapshotsTable> {
  $$BackupSnapshotsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<int> get schemaVersion => $composableBuilder(
    column: $table.schemaVersion,
    builder: (column) => column,
  );

  GeneratedColumn<int> get recordCount => $composableBuilder(
    column: $table.recordCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$BackupSnapshotsTableTableManager
    extends
        RootTableManager<
          _$HomeKeepDatabase,
          $BackupSnapshotsTable,
          BackupSnapshot,
          $$BackupSnapshotsTableFilterComposer,
          $$BackupSnapshotsTableOrderingComposer,
          $$BackupSnapshotsTableAnnotationComposer,
          $$BackupSnapshotsTableCreateCompanionBuilder,
          $$BackupSnapshotsTableUpdateCompanionBuilder,
          (
            BackupSnapshot,
            BaseReferences<
              _$HomeKeepDatabase,
              $BackupSnapshotsTable,
              BackupSnapshot
            >,
          ),
          BackupSnapshot,
          PrefetchHooks Function()
        > {
  $$BackupSnapshotsTableTableManager(
    _$HomeKeepDatabase db,
    $BackupSnapshotsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BackupSnapshotsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BackupSnapshotsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BackupSnapshotsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<int> schemaVersion = const Value.absent(),
                Value<int> recordCount = const Value.absent(),
                Value<String> payload = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => BackupSnapshotsCompanion(
                id: id,
                label: label,
                schemaVersion: schemaVersion,
                recordCount: recordCount,
                payload: payload,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String label,
                required int schemaVersion,
                Value<int> recordCount = const Value.absent(),
                required String payload,
                required DateTime createdAt,
              }) => BackupSnapshotsCompanion.insert(
                id: id,
                label: label,
                schemaVersion: schemaVersion,
                recordCount: recordCount,
                payload: payload,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BackupSnapshotsTable, BackupSnapshot>(table),
                  BaseReferences<
                    _$HomeKeepDatabase,
                    $BackupSnapshotsTable,
                    BackupSnapshot
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BackupSnapshotsTableProcessedTableManager =
    ProcessedTableManager<
      _$HomeKeepDatabase,
      $BackupSnapshotsTable,
      BackupSnapshot,
      $$BackupSnapshotsTableFilterComposer,
      $$BackupSnapshotsTableOrderingComposer,
      $$BackupSnapshotsTableAnnotationComposer,
      $$BackupSnapshotsTableCreateCompanionBuilder,
      $$BackupSnapshotsTableUpdateCompanionBuilder,
      (
        BackupSnapshot,
        BaseReferences<
          _$HomeKeepDatabase,
          $BackupSnapshotsTable,
          BackupSnapshot
        >,
      ),
      BackupSnapshot,
      PrefetchHooks Function()
    >;

class $HomeKeepDatabaseManager {
  final _$HomeKeepDatabase _db;
  $HomeKeepDatabaseManager(this._db);
  $$RoomsTableTableManager get rooms =>
      $$RoomsTableTableManager(_db, _db.rooms);
  $$HomeItemsTableTableManager get homeItems =>
      $$HomeItemsTableTableManager(_db, _db.homeItems);
  $$MaintenanceTasksTableTableManager get maintenanceTasks =>
      $$MaintenanceTasksTableTableManager(_db, _db.maintenanceTasks);
  $$ServiceLogsTableTableManager get serviceLogs =>
      $$ServiceLogsTableTableManager(_db, _db.serviceLogs);
  $$ItemDocumentsTableTableManager get itemDocuments =>
      $$ItemDocumentsTableTableManager(_db, _db.itemDocuments);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
  $$BudgetsTableTableManager get budgets =>
      $$BudgetsTableTableManager(_db, _db.budgets);
  $$MeterReadingsTableTableManager get meterReadings =>
      $$MeterReadingsTableTableManager(_db, _db.meterReadings);
  $$ConsumablesTableTableManager get consumables =>
      $$ConsumablesTableTableManager(_db, _db.consumables);
  $$ContractorsTableTableManager get contractors =>
      $$ContractorsTableTableManager(_db, _db.contractors);
  $$ContractorVisitsTableTableManager get contractorVisits =>
      $$ContractorVisitsTableTableManager(_db, _db.contractorVisits);
  $$WarrantyClaimsTableTableManager get warrantyClaims =>
      $$WarrantyClaimsTableTableManager(_db, _db.warrantyClaims);
  $$SafetyChecksTableTableManager get safetyChecks =>
      $$SafetyChecksTableTableManager(_db, _db.safetyChecks);
  $$ExpiringDocumentsTableTableManager get expiringDocuments =>
      $$ExpiringDocumentsTableTableManager(_db, _db.expiringDocuments);
  $$ProjectsTableTableManager get projects =>
      $$ProjectsTableTableManager(_db, _db.projects);
  $$ProjectTasksTableTableManager get projectTasks =>
      $$ProjectTasksTableTableManager(_db, _db.projectTasks);
  $$InspectionsTableTableManager get inspections =>
      $$InspectionsTableTableManager(_db, _db.inspections);
  $$SeasonalPlansTableTableManager get seasonalPlans =>
      $$SeasonalPlansTableTableManager(_db, _db.seasonalPlans);
  $$SavedFiltersTableTableManager get savedFilters =>
      $$SavedFiltersTableTableManager(_db, _db.savedFilters);
  $$ItemPhotosTableTableManager get itemPhotos =>
      $$ItemPhotosTableTableManager(_db, _db.itemPhotos);
  $$BackupSnapshotsTableTableManager get backupSnapshots =>
      $$BackupSnapshotsTableTableManager(_db, _db.backupSnapshots);
}
