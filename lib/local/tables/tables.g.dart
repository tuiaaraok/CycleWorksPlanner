// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tables.dart';

// ignore_for_file: type=lint
class $DeliveryTable extends Delivery
    with TableInfo<$DeliveryTable, DeliveryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DeliveryTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _parcelTypeMeta =
      const VerificationMeta('parcelType');
  @override
  late final GeneratedColumn<String> parcelType = GeneratedColumn<String>(
      'parcel_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _urgencyMeta =
      const VerificationMeta('urgency');
  @override
  late final GeneratedColumn<String> urgency = GeneratedColumn<String>(
      'urgency', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _recipientMeta =
      const VerificationMeta('recipient');
  @override
  late final GeneratedColumn<String> recipient = GeneratedColumn<String>(
      'recipient', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _addressMeta =
      const VerificationMeta('address');
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
      'address', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
      'date', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: Constant(DateTime.now()));
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, parcelType, urgency, recipient, address, date, notes];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'delivery';
  @override
  VerificationContext validateIntegrity(Insertable<DeliveryData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('parcel_type')) {
      context.handle(
          _parcelTypeMeta,
          parcelType.isAcceptableOrUnknown(
              data['parcel_type']!, _parcelTypeMeta));
    } else if (isInserting) {
      context.missing(_parcelTypeMeta);
    }
    if (data.containsKey('urgency')) {
      context.handle(_urgencyMeta,
          urgency.isAcceptableOrUnknown(data['urgency']!, _urgencyMeta));
    } else if (isInserting) {
      context.missing(_urgencyMeta);
    }
    if (data.containsKey('recipient')) {
      context.handle(_recipientMeta,
          recipient.isAcceptableOrUnknown(data['recipient']!, _recipientMeta));
    } else if (isInserting) {
      context.missing(_recipientMeta);
    }
    if (data.containsKey('address')) {
      context.handle(_addressMeta,
          address.isAcceptableOrUnknown(data['address']!, _addressMeta));
    } else if (isInserting) {
      context.missing(_addressMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
          _dateMeta, date.isAcceptableOrUnknown(data['date']!, _dateMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    } else if (isInserting) {
      context.missing(_notesMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DeliveryData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DeliveryData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      parcelType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}parcel_type'])!,
      urgency: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}urgency'])!,
      recipient: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}recipient'])!,
      address: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}address'])!,
      date: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}date'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes'])!,
    );
  }

  @override
  $DeliveryTable createAlias(String alias) {
    return $DeliveryTable(attachedDatabase, alias);
  }
}

class DeliveryData extends DataClass implements Insertable<DeliveryData> {
  final int id;
  final String parcelType;
  final String urgency;
  final String recipient;
  final String address;
  final DateTime date;
  final String notes;
  const DeliveryData(
      {required this.id,
      required this.parcelType,
      required this.urgency,
      required this.recipient,
      required this.address,
      required this.date,
      required this.notes});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['parcel_type'] = Variable<String>(parcelType);
    map['urgency'] = Variable<String>(urgency);
    map['recipient'] = Variable<String>(recipient);
    map['address'] = Variable<String>(address);
    map['date'] = Variable<DateTime>(date);
    map['notes'] = Variable<String>(notes);
    return map;
  }

  DeliveryCompanion toCompanion(bool nullToAbsent) {
    return DeliveryCompanion(
      id: Value(id),
      parcelType: Value(parcelType),
      urgency: Value(urgency),
      recipient: Value(recipient),
      address: Value(address),
      date: Value(date),
      notes: Value(notes),
    );
  }

  factory DeliveryData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DeliveryData(
      id: serializer.fromJson<int>(json['id']),
      parcelType: serializer.fromJson<String>(json['parcelType']),
      urgency: serializer.fromJson<String>(json['urgency']),
      recipient: serializer.fromJson<String>(json['recipient']),
      address: serializer.fromJson<String>(json['address']),
      date: serializer.fromJson<DateTime>(json['date']),
      notes: serializer.fromJson<String>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'parcelType': serializer.toJson<String>(parcelType),
      'urgency': serializer.toJson<String>(urgency),
      'recipient': serializer.toJson<String>(recipient),
      'address': serializer.toJson<String>(address),
      'date': serializer.toJson<DateTime>(date),
      'notes': serializer.toJson<String>(notes),
    };
  }

  DeliveryData copyWith(
          {int? id,
          String? parcelType,
          String? urgency,
          String? recipient,
          String? address,
          DateTime? date,
          String? notes}) =>
      DeliveryData(
        id: id ?? this.id,
        parcelType: parcelType ?? this.parcelType,
        urgency: urgency ?? this.urgency,
        recipient: recipient ?? this.recipient,
        address: address ?? this.address,
        date: date ?? this.date,
        notes: notes ?? this.notes,
      );
  DeliveryData copyWithCompanion(DeliveryCompanion data) {
    return DeliveryData(
      id: data.id.present ? data.id.value : this.id,
      parcelType:
          data.parcelType.present ? data.parcelType.value : this.parcelType,
      urgency: data.urgency.present ? data.urgency.value : this.urgency,
      recipient: data.recipient.present ? data.recipient.value : this.recipient,
      address: data.address.present ? data.address.value : this.address,
      date: data.date.present ? data.date.value : this.date,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DeliveryData(')
          ..write('id: $id, ')
          ..write('parcelType: $parcelType, ')
          ..write('urgency: $urgency, ')
          ..write('recipient: $recipient, ')
          ..write('address: $address, ')
          ..write('date: $date, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, parcelType, urgency, recipient, address, date, notes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DeliveryData &&
          other.id == this.id &&
          other.parcelType == this.parcelType &&
          other.urgency == this.urgency &&
          other.recipient == this.recipient &&
          other.address == this.address &&
          other.date == this.date &&
          other.notes == this.notes);
}

class DeliveryCompanion extends UpdateCompanion<DeliveryData> {
  final Value<int> id;
  final Value<String> parcelType;
  final Value<String> urgency;
  final Value<String> recipient;
  final Value<String> address;
  final Value<DateTime> date;
  final Value<String> notes;
  const DeliveryCompanion({
    this.id = const Value.absent(),
    this.parcelType = const Value.absent(),
    this.urgency = const Value.absent(),
    this.recipient = const Value.absent(),
    this.address = const Value.absent(),
    this.date = const Value.absent(),
    this.notes = const Value.absent(),
  });
  DeliveryCompanion.insert({
    this.id = const Value.absent(),
    required String parcelType,
    required String urgency,
    required String recipient,
    required String address,
    this.date = const Value.absent(),
    required String notes,
  })  : parcelType = Value(parcelType),
        urgency = Value(urgency),
        recipient = Value(recipient),
        address = Value(address),
        notes = Value(notes);
  static Insertable<DeliveryData> custom({
    Expression<int>? id,
    Expression<String>? parcelType,
    Expression<String>? urgency,
    Expression<String>? recipient,
    Expression<String>? address,
    Expression<DateTime>? date,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (parcelType != null) 'parcel_type': parcelType,
      if (urgency != null) 'urgency': urgency,
      if (recipient != null) 'recipient': recipient,
      if (address != null) 'address': address,
      if (date != null) 'date': date,
      if (notes != null) 'notes': notes,
    });
  }

  DeliveryCompanion copyWith(
      {Value<int>? id,
      Value<String>? parcelType,
      Value<String>? urgency,
      Value<String>? recipient,
      Value<String>? address,
      Value<DateTime>? date,
      Value<String>? notes}) {
    return DeliveryCompanion(
      id: id ?? this.id,
      parcelType: parcelType ?? this.parcelType,
      urgency: urgency ?? this.urgency,
      recipient: recipient ?? this.recipient,
      address: address ?? this.address,
      date: date ?? this.date,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (parcelType.present) {
      map['parcel_type'] = Variable<String>(parcelType.value);
    }
    if (urgency.present) {
      map['urgency'] = Variable<String>(urgency.value);
    }
    if (recipient.present) {
      map['recipient'] = Variable<String>(recipient.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DeliveryCompanion(')
          ..write('id: $id, ')
          ..write('parcelType: $parcelType, ')
          ..write('urgency: $urgency, ')
          ..write('recipient: $recipient, ')
          ..write('address: $address, ')
          ..write('date: $date, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $DirectoryTable extends Directory
    with TableInfo<$DirectoryTable, DirectoryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DirectoryTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
      'type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, name, type, description];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'directory';
  @override
  VerificationContext validateIntegrity(Insertable<DirectoryData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DirectoryData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DirectoryData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description'])!,
    );
  }

  @override
  $DirectoryTable createAlias(String alias) {
    return $DirectoryTable(attachedDatabase, alias);
  }
}

class DirectoryData extends DataClass implements Insertable<DirectoryData> {
  final int id;
  final String name;
  final String type;
  final String description;
  const DirectoryData(
      {required this.id,
      required this.name,
      required this.type,
      required this.description});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['type'] = Variable<String>(type);
    map['description'] = Variable<String>(description);
    return map;
  }

  DirectoryCompanion toCompanion(bool nullToAbsent) {
    return DirectoryCompanion(
      id: Value(id),
      name: Value(name),
      type: Value(type),
      description: Value(description),
    );
  }

  factory DirectoryData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DirectoryData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      type: serializer.fromJson<String>(json['type']),
      description: serializer.fromJson<String>(json['description']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'type': serializer.toJson<String>(type),
      'description': serializer.toJson<String>(description),
    };
  }

  DirectoryData copyWith(
          {int? id, String? name, String? type, String? description}) =>
      DirectoryData(
        id: id ?? this.id,
        name: name ?? this.name,
        type: type ?? this.type,
        description: description ?? this.description,
      );
  DirectoryData copyWithCompanion(DirectoryCompanion data) {
    return DirectoryData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      type: data.type.present ? data.type.value : this.type,
      description:
          data.description.present ? data.description.value : this.description,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DirectoryData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('description: $description')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, type, description);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DirectoryData &&
          other.id == this.id &&
          other.name == this.name &&
          other.type == this.type &&
          other.description == this.description);
}

class DirectoryCompanion extends UpdateCompanion<DirectoryData> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> type;
  final Value<String> description;
  const DirectoryCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.type = const Value.absent(),
    this.description = const Value.absent(),
  });
  DirectoryCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String type,
    required String description,
  })  : name = Value(name),
        type = Value(type),
        description = Value(description);
  static Insertable<DirectoryData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? type,
    Expression<String>? description,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (type != null) 'type': type,
      if (description != null) 'description': description,
    });
  }

  DirectoryCompanion copyWith(
      {Value<int>? id,
      Value<String>? name,
      Value<String>? type,
      Value<String>? description}) {
    return DirectoryCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      description: description ?? this.description,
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
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DirectoryCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('description: $description')
          ..write(')'))
        .toString();
  }
}

class $PhotoTable extends Photo with TableInfo<$PhotoTable, PhotoData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PhotoTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _idDeliveryMeta =
      const VerificationMeta('idDelivery');
  @override
  late final GeneratedColumn<int> idDelivery = GeneratedColumn<int>(
      'id_delivery', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES delivery (id)'));
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
      'date', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: Constant(DateTime.now()));
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _photoMeta = const VerificationMeta('photo');
  @override
  late final GeneratedColumn<Uint8List> photo = GeneratedColumn<Uint8List>(
      'photo', aliasedName, false,
      type: DriftSqlType.blob, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, idDelivery, date, description, photo];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'photo';
  @override
  VerificationContext validateIntegrity(Insertable<PhotoData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('id_delivery')) {
      context.handle(
          _idDeliveryMeta,
          idDelivery.isAcceptableOrUnknown(
              data['id_delivery']!, _idDeliveryMeta));
    } else if (isInserting) {
      context.missing(_idDeliveryMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
          _dateMeta, date.isAcceptableOrUnknown(data['date']!, _dateMeta));
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('photo')) {
      context.handle(
          _photoMeta, photo.isAcceptableOrUnknown(data['photo']!, _photoMeta));
    } else if (isInserting) {
      context.missing(_photoMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PhotoData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PhotoData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      idDelivery: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id_delivery'])!,
      date: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}date'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description'])!,
      photo: attachedDatabase.typeMapping
          .read(DriftSqlType.blob, data['${effectivePrefix}photo'])!,
    );
  }

  @override
  $PhotoTable createAlias(String alias) {
    return $PhotoTable(attachedDatabase, alias);
  }
}

class PhotoData extends DataClass implements Insertable<PhotoData> {
  final int id;
  final int idDelivery;
  final DateTime date;
  final String description;
  final Uint8List photo;
  const PhotoData(
      {required this.id,
      required this.idDelivery,
      required this.date,
      required this.description,
      required this.photo});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['id_delivery'] = Variable<int>(idDelivery);
    map['date'] = Variable<DateTime>(date);
    map['description'] = Variable<String>(description);
    map['photo'] = Variable<Uint8List>(photo);
    return map;
  }

  PhotoCompanion toCompanion(bool nullToAbsent) {
    return PhotoCompanion(
      id: Value(id),
      idDelivery: Value(idDelivery),
      date: Value(date),
      description: Value(description),
      photo: Value(photo),
    );
  }

  factory PhotoData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PhotoData(
      id: serializer.fromJson<int>(json['id']),
      idDelivery: serializer.fromJson<int>(json['idDelivery']),
      date: serializer.fromJson<DateTime>(json['date']),
      description: serializer.fromJson<String>(json['description']),
      photo: serializer.fromJson<Uint8List>(json['photo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'idDelivery': serializer.toJson<int>(idDelivery),
      'date': serializer.toJson<DateTime>(date),
      'description': serializer.toJson<String>(description),
      'photo': serializer.toJson<Uint8List>(photo),
    };
  }

  PhotoData copyWith(
          {int? id,
          int? idDelivery,
          DateTime? date,
          String? description,
          Uint8List? photo}) =>
      PhotoData(
        id: id ?? this.id,
        idDelivery: idDelivery ?? this.idDelivery,
        date: date ?? this.date,
        description: description ?? this.description,
        photo: photo ?? this.photo,
      );
  PhotoData copyWithCompanion(PhotoCompanion data) {
    return PhotoData(
      id: data.id.present ? data.id.value : this.id,
      idDelivery:
          data.idDelivery.present ? data.idDelivery.value : this.idDelivery,
      date: data.date.present ? data.date.value : this.date,
      description:
          data.description.present ? data.description.value : this.description,
      photo: data.photo.present ? data.photo.value : this.photo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PhotoData(')
          ..write('id: $id, ')
          ..write('idDelivery: $idDelivery, ')
          ..write('date: $date, ')
          ..write('description: $description, ')
          ..write('photo: $photo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, idDelivery, date, description, $driftBlobEquality.hash(photo));
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PhotoData &&
          other.id == this.id &&
          other.idDelivery == this.idDelivery &&
          other.date == this.date &&
          other.description == this.description &&
          $driftBlobEquality.equals(other.photo, this.photo));
}

class PhotoCompanion extends UpdateCompanion<PhotoData> {
  final Value<int> id;
  final Value<int> idDelivery;
  final Value<DateTime> date;
  final Value<String> description;
  final Value<Uint8List> photo;
  const PhotoCompanion({
    this.id = const Value.absent(),
    this.idDelivery = const Value.absent(),
    this.date = const Value.absent(),
    this.description = const Value.absent(),
    this.photo = const Value.absent(),
  });
  PhotoCompanion.insert({
    this.id = const Value.absent(),
    required int idDelivery,
    this.date = const Value.absent(),
    required String description,
    required Uint8List photo,
  })  : idDelivery = Value(idDelivery),
        description = Value(description),
        photo = Value(photo);
  static Insertable<PhotoData> custom({
    Expression<int>? id,
    Expression<int>? idDelivery,
    Expression<DateTime>? date,
    Expression<String>? description,
    Expression<Uint8List>? photo,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (idDelivery != null) 'id_delivery': idDelivery,
      if (date != null) 'date': date,
      if (description != null) 'description': description,
      if (photo != null) 'photo': photo,
    });
  }

  PhotoCompanion copyWith(
      {Value<int>? id,
      Value<int>? idDelivery,
      Value<DateTime>? date,
      Value<String>? description,
      Value<Uint8List>? photo}) {
    return PhotoCompanion(
      id: id ?? this.id,
      idDelivery: idDelivery ?? this.idDelivery,
      date: date ?? this.date,
      description: description ?? this.description,
      photo: photo ?? this.photo,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (idDelivery.present) {
      map['id_delivery'] = Variable<int>(idDelivery.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (photo.present) {
      map['photo'] = Variable<Uint8List>(photo.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PhotoCompanion(')
          ..write('id: $id, ')
          ..write('idDelivery: $idDelivery, ')
          ..write('date: $date, ')
          ..write('description: $description, ')
          ..write('photo: $photo')
          ..write(')'))
        .toString();
  }
}

class $TaskTable extends Task with TableInfo<$TaskTable, TaskData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TaskTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _idDeliveryMeta =
      const VerificationMeta('idDelivery');
  @override
  late final GeneratedColumn<int> idDelivery = GeneratedColumn<int>(
      'id_delivery', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES delivery (id)'));
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
      'type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
      'date', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: Constant(DateTime.now()));
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, idDelivery, type, date, description];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'task';
  @override
  VerificationContext validateIntegrity(Insertable<TaskData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('id_delivery')) {
      context.handle(
          _idDeliveryMeta,
          idDelivery.isAcceptableOrUnknown(
              data['id_delivery']!, _idDeliveryMeta));
    } else if (isInserting) {
      context.missing(_idDeliveryMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
          _dateMeta, date.isAcceptableOrUnknown(data['date']!, _dateMeta));
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TaskData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TaskData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      idDelivery: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id_delivery'])!,
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      date: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}date'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description'])!,
    );
  }

  @override
  $TaskTable createAlias(String alias) {
    return $TaskTable(attachedDatabase, alias);
  }
}

class TaskData extends DataClass implements Insertable<TaskData> {
  final int id;
  final int idDelivery;
  final String type;
  final DateTime date;
  final String description;
  const TaskData(
      {required this.id,
      required this.idDelivery,
      required this.type,
      required this.date,
      required this.description});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['id_delivery'] = Variable<int>(idDelivery);
    map['type'] = Variable<String>(type);
    map['date'] = Variable<DateTime>(date);
    map['description'] = Variable<String>(description);
    return map;
  }

  TaskCompanion toCompanion(bool nullToAbsent) {
    return TaskCompanion(
      id: Value(id),
      idDelivery: Value(idDelivery),
      type: Value(type),
      date: Value(date),
      description: Value(description),
    );
  }

  factory TaskData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TaskData(
      id: serializer.fromJson<int>(json['id']),
      idDelivery: serializer.fromJson<int>(json['idDelivery']),
      type: serializer.fromJson<String>(json['type']),
      date: serializer.fromJson<DateTime>(json['date']),
      description: serializer.fromJson<String>(json['description']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'idDelivery': serializer.toJson<int>(idDelivery),
      'type': serializer.toJson<String>(type),
      'date': serializer.toJson<DateTime>(date),
      'description': serializer.toJson<String>(description),
    };
  }

  TaskData copyWith(
          {int? id,
          int? idDelivery,
          String? type,
          DateTime? date,
          String? description}) =>
      TaskData(
        id: id ?? this.id,
        idDelivery: idDelivery ?? this.idDelivery,
        type: type ?? this.type,
        date: date ?? this.date,
        description: description ?? this.description,
      );
  TaskData copyWithCompanion(TaskCompanion data) {
    return TaskData(
      id: data.id.present ? data.id.value : this.id,
      idDelivery:
          data.idDelivery.present ? data.idDelivery.value : this.idDelivery,
      type: data.type.present ? data.type.value : this.type,
      date: data.date.present ? data.date.value : this.date,
      description:
          data.description.present ? data.description.value : this.description,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TaskData(')
          ..write('id: $id, ')
          ..write('idDelivery: $idDelivery, ')
          ..write('type: $type, ')
          ..write('date: $date, ')
          ..write('description: $description')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, idDelivery, type, date, description);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TaskData &&
          other.id == this.id &&
          other.idDelivery == this.idDelivery &&
          other.type == this.type &&
          other.date == this.date &&
          other.description == this.description);
}

class TaskCompanion extends UpdateCompanion<TaskData> {
  final Value<int> id;
  final Value<int> idDelivery;
  final Value<String> type;
  final Value<DateTime> date;
  final Value<String> description;
  const TaskCompanion({
    this.id = const Value.absent(),
    this.idDelivery = const Value.absent(),
    this.type = const Value.absent(),
    this.date = const Value.absent(),
    this.description = const Value.absent(),
  });
  TaskCompanion.insert({
    this.id = const Value.absent(),
    required int idDelivery,
    required String type,
    this.date = const Value.absent(),
    required String description,
  })  : idDelivery = Value(idDelivery),
        type = Value(type),
        description = Value(description);
  static Insertable<TaskData> custom({
    Expression<int>? id,
    Expression<int>? idDelivery,
    Expression<String>? type,
    Expression<DateTime>? date,
    Expression<String>? description,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (idDelivery != null) 'id_delivery': idDelivery,
      if (type != null) 'type': type,
      if (date != null) 'date': date,
      if (description != null) 'description': description,
    });
  }

  TaskCompanion copyWith(
      {Value<int>? id,
      Value<int>? idDelivery,
      Value<String>? type,
      Value<DateTime>? date,
      Value<String>? description}) {
    return TaskCompanion(
      id: id ?? this.id,
      idDelivery: idDelivery ?? this.idDelivery,
      type: type ?? this.type,
      date: date ?? this.date,
      description: description ?? this.description,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (idDelivery.present) {
      map['id_delivery'] = Variable<int>(idDelivery.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TaskCompanion(')
          ..write('id: $id, ')
          ..write('idDelivery: $idDelivery, ')
          ..write('type: $type, ')
          ..write('date: $date, ')
          ..write('description: $description')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $DeliveryTable delivery = $DeliveryTable(this);
  late final $DirectoryTable directory = $DirectoryTable(this);
  late final $PhotoTable photo = $PhotoTable(this);
  late final $TaskTable task = $TaskTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [delivery, directory, photo, task];
}

typedef $$DeliveryTableCreateCompanionBuilder = DeliveryCompanion Function({
  Value<int> id,
  required String parcelType,
  required String urgency,
  required String recipient,
  required String address,
  Value<DateTime> date,
  required String notes,
});
typedef $$DeliveryTableUpdateCompanionBuilder = DeliveryCompanion Function({
  Value<int> id,
  Value<String> parcelType,
  Value<String> urgency,
  Value<String> recipient,
  Value<String> address,
  Value<DateTime> date,
  Value<String> notes,
});

final class $$DeliveryTableReferences
    extends BaseReferences<_$AppDatabase, $DeliveryTable, DeliveryData> {
  $$DeliveryTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$PhotoTable, List<PhotoData>> _photoRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.photo,
          aliasName: $_aliasNameGenerator(db.delivery.id, db.photo.idDelivery));

  $$PhotoTableProcessedTableManager get photoRefs {
    final manager = $$PhotoTableTableManager($_db, $_db.photo)
        .filter((f) => f.idDelivery.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_photoRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$TaskTable, List<TaskData>> _taskRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.task,
          aliasName: $_aliasNameGenerator(db.delivery.id, db.task.idDelivery));

  $$TaskTableProcessedTableManager get taskRefs {
    final manager = $$TaskTableTableManager($_db, $_db.task)
        .filter((f) => f.idDelivery.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_taskRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$DeliveryTableFilterComposer
    extends Composer<_$AppDatabase, $DeliveryTable> {
  $$DeliveryTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get parcelType => $composableBuilder(
      column: $table.parcelType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get urgency => $composableBuilder(
      column: $table.urgency, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get recipient => $composableBuilder(
      column: $table.recipient, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get address => $composableBuilder(
      column: $table.address, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  Expression<bool> photoRefs(
      Expression<bool> Function($$PhotoTableFilterComposer f) f) {
    final $$PhotoTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.photo,
        getReferencedColumn: (t) => t.idDelivery,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PhotoTableFilterComposer(
              $db: $db,
              $table: $db.photo,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> taskRefs(
      Expression<bool> Function($$TaskTableFilterComposer f) f) {
    final $$TaskTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.task,
        getReferencedColumn: (t) => t.idDelivery,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TaskTableFilterComposer(
              $db: $db,
              $table: $db.task,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$DeliveryTableOrderingComposer
    extends Composer<_$AppDatabase, $DeliveryTable> {
  $$DeliveryTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get parcelType => $composableBuilder(
      column: $table.parcelType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get urgency => $composableBuilder(
      column: $table.urgency, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get recipient => $composableBuilder(
      column: $table.recipient, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get address => $composableBuilder(
      column: $table.address, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));
}

class $$DeliveryTableAnnotationComposer
    extends Composer<_$AppDatabase, $DeliveryTable> {
  $$DeliveryTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get parcelType => $composableBuilder(
      column: $table.parcelType, builder: (column) => column);

  GeneratedColumn<String> get urgency =>
      $composableBuilder(column: $table.urgency, builder: (column) => column);

  GeneratedColumn<String> get recipient =>
      $composableBuilder(column: $table.recipient, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  Expression<T> photoRefs<T extends Object>(
      Expression<T> Function($$PhotoTableAnnotationComposer a) f) {
    final $$PhotoTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.photo,
        getReferencedColumn: (t) => t.idDelivery,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PhotoTableAnnotationComposer(
              $db: $db,
              $table: $db.photo,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> taskRefs<T extends Object>(
      Expression<T> Function($$TaskTableAnnotationComposer a) f) {
    final $$TaskTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.task,
        getReferencedColumn: (t) => t.idDelivery,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TaskTableAnnotationComposer(
              $db: $db,
              $table: $db.task,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$DeliveryTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DeliveryTable,
    DeliveryData,
    $$DeliveryTableFilterComposer,
    $$DeliveryTableOrderingComposer,
    $$DeliveryTableAnnotationComposer,
    $$DeliveryTableCreateCompanionBuilder,
    $$DeliveryTableUpdateCompanionBuilder,
    (DeliveryData, $$DeliveryTableReferences),
    DeliveryData,
    PrefetchHooks Function({bool photoRefs, bool taskRefs})> {
  $$DeliveryTableTableManager(_$AppDatabase db, $DeliveryTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DeliveryTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DeliveryTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DeliveryTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> parcelType = const Value.absent(),
            Value<String> urgency = const Value.absent(),
            Value<String> recipient = const Value.absent(),
            Value<String> address = const Value.absent(),
            Value<DateTime> date = const Value.absent(),
            Value<String> notes = const Value.absent(),
          }) =>
              DeliveryCompanion(
            id: id,
            parcelType: parcelType,
            urgency: urgency,
            recipient: recipient,
            address: address,
            date: date,
            notes: notes,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String parcelType,
            required String urgency,
            required String recipient,
            required String address,
            Value<DateTime> date = const Value.absent(),
            required String notes,
          }) =>
              DeliveryCompanion.insert(
            id: id,
            parcelType: parcelType,
            urgency: urgency,
            recipient: recipient,
            address: address,
            date: date,
            notes: notes,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$DeliveryTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({photoRefs = false, taskRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (photoRefs) db.photo,
                if (taskRefs) db.task
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (photoRefs)
                    await $_getPrefetchedData<DeliveryData, $DeliveryTable,
                            PhotoData>(
                        currentTable: table,
                        referencedTable:
                            $$DeliveryTableReferences._photoRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$DeliveryTableReferences(db, table, p0).photoRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.idDelivery == item.id),
                        typedResults: items),
                  if (taskRefs)
                    await $_getPrefetchedData<DeliveryData, $DeliveryTable,
                            TaskData>(
                        currentTable: table,
                        referencedTable:
                            $$DeliveryTableReferences._taskRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$DeliveryTableReferences(db, table, p0).taskRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.idDelivery == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$DeliveryTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DeliveryTable,
    DeliveryData,
    $$DeliveryTableFilterComposer,
    $$DeliveryTableOrderingComposer,
    $$DeliveryTableAnnotationComposer,
    $$DeliveryTableCreateCompanionBuilder,
    $$DeliveryTableUpdateCompanionBuilder,
    (DeliveryData, $$DeliveryTableReferences),
    DeliveryData,
    PrefetchHooks Function({bool photoRefs, bool taskRefs})>;
typedef $$DirectoryTableCreateCompanionBuilder = DirectoryCompanion Function({
  Value<int> id,
  required String name,
  required String type,
  required String description,
});
typedef $$DirectoryTableUpdateCompanionBuilder = DirectoryCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String> type,
  Value<String> description,
});

class $$DirectoryTableFilterComposer
    extends Composer<_$AppDatabase, $DirectoryTable> {
  $$DirectoryTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));
}

class $$DirectoryTableOrderingComposer
    extends Composer<_$AppDatabase, $DirectoryTable> {
  $$DirectoryTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));
}

class $$DirectoryTableAnnotationComposer
    extends Composer<_$AppDatabase, $DirectoryTable> {
  $$DirectoryTableAnnotationComposer({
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

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);
}

class $$DirectoryTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DirectoryTable,
    DirectoryData,
    $$DirectoryTableFilterComposer,
    $$DirectoryTableOrderingComposer,
    $$DirectoryTableAnnotationComposer,
    $$DirectoryTableCreateCompanionBuilder,
    $$DirectoryTableUpdateCompanionBuilder,
    (
      DirectoryData,
      BaseReferences<_$AppDatabase, $DirectoryTable, DirectoryData>
    ),
    DirectoryData,
    PrefetchHooks Function()> {
  $$DirectoryTableTableManager(_$AppDatabase db, $DirectoryTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DirectoryTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DirectoryTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DirectoryTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> type = const Value.absent(),
            Value<String> description = const Value.absent(),
          }) =>
              DirectoryCompanion(
            id: id,
            name: name,
            type: type,
            description: description,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            required String type,
            required String description,
          }) =>
              DirectoryCompanion.insert(
            id: id,
            name: name,
            type: type,
            description: description,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$DirectoryTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DirectoryTable,
    DirectoryData,
    $$DirectoryTableFilterComposer,
    $$DirectoryTableOrderingComposer,
    $$DirectoryTableAnnotationComposer,
    $$DirectoryTableCreateCompanionBuilder,
    $$DirectoryTableUpdateCompanionBuilder,
    (
      DirectoryData,
      BaseReferences<_$AppDatabase, $DirectoryTable, DirectoryData>
    ),
    DirectoryData,
    PrefetchHooks Function()>;
typedef $$PhotoTableCreateCompanionBuilder = PhotoCompanion Function({
  Value<int> id,
  required int idDelivery,
  Value<DateTime> date,
  required String description,
  required Uint8List photo,
});
typedef $$PhotoTableUpdateCompanionBuilder = PhotoCompanion Function({
  Value<int> id,
  Value<int> idDelivery,
  Value<DateTime> date,
  Value<String> description,
  Value<Uint8List> photo,
});

final class $$PhotoTableReferences
    extends BaseReferences<_$AppDatabase, $PhotoTable, PhotoData> {
  $$PhotoTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $DeliveryTable _idDeliveryTable(_$AppDatabase db) => db.delivery
      .createAlias($_aliasNameGenerator(db.photo.idDelivery, db.delivery.id));

  $$DeliveryTableProcessedTableManager get idDelivery {
    final $_column = $_itemColumn<int>('id_delivery')!;

    final manager = $$DeliveryTableTableManager($_db, $_db.delivery)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_idDeliveryTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$PhotoTableFilterComposer extends Composer<_$AppDatabase, $PhotoTable> {
  $$PhotoTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<Uint8List> get photo => $composableBuilder(
      column: $table.photo, builder: (column) => ColumnFilters(column));

  $$DeliveryTableFilterComposer get idDelivery {
    final $$DeliveryTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.idDelivery,
        referencedTable: $db.delivery,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DeliveryTableFilterComposer(
              $db: $db,
              $table: $db.delivery,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PhotoTableOrderingComposer
    extends Composer<_$AppDatabase, $PhotoTable> {
  $$PhotoTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<Uint8List> get photo => $composableBuilder(
      column: $table.photo, builder: (column) => ColumnOrderings(column));

  $$DeliveryTableOrderingComposer get idDelivery {
    final $$DeliveryTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.idDelivery,
        referencedTable: $db.delivery,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DeliveryTableOrderingComposer(
              $db: $db,
              $table: $db.delivery,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PhotoTableAnnotationComposer
    extends Composer<_$AppDatabase, $PhotoTable> {
  $$PhotoTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<Uint8List> get photo =>
      $composableBuilder(column: $table.photo, builder: (column) => column);

  $$DeliveryTableAnnotationComposer get idDelivery {
    final $$DeliveryTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.idDelivery,
        referencedTable: $db.delivery,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DeliveryTableAnnotationComposer(
              $db: $db,
              $table: $db.delivery,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PhotoTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PhotoTable,
    PhotoData,
    $$PhotoTableFilterComposer,
    $$PhotoTableOrderingComposer,
    $$PhotoTableAnnotationComposer,
    $$PhotoTableCreateCompanionBuilder,
    $$PhotoTableUpdateCompanionBuilder,
    (PhotoData, $$PhotoTableReferences),
    PhotoData,
    PrefetchHooks Function({bool idDelivery})> {
  $$PhotoTableTableManager(_$AppDatabase db, $PhotoTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PhotoTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PhotoTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PhotoTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> idDelivery = const Value.absent(),
            Value<DateTime> date = const Value.absent(),
            Value<String> description = const Value.absent(),
            Value<Uint8List> photo = const Value.absent(),
          }) =>
              PhotoCompanion(
            id: id,
            idDelivery: idDelivery,
            date: date,
            description: description,
            photo: photo,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int idDelivery,
            Value<DateTime> date = const Value.absent(),
            required String description,
            required Uint8List photo,
          }) =>
              PhotoCompanion.insert(
            id: id,
            idDelivery: idDelivery,
            date: date,
            description: description,
            photo: photo,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$PhotoTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({idDelivery = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (idDelivery) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.idDelivery,
                    referencedTable:
                        $$PhotoTableReferences._idDeliveryTable(db),
                    referencedColumn:
                        $$PhotoTableReferences._idDeliveryTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$PhotoTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PhotoTable,
    PhotoData,
    $$PhotoTableFilterComposer,
    $$PhotoTableOrderingComposer,
    $$PhotoTableAnnotationComposer,
    $$PhotoTableCreateCompanionBuilder,
    $$PhotoTableUpdateCompanionBuilder,
    (PhotoData, $$PhotoTableReferences),
    PhotoData,
    PrefetchHooks Function({bool idDelivery})>;
typedef $$TaskTableCreateCompanionBuilder = TaskCompanion Function({
  Value<int> id,
  required int idDelivery,
  required String type,
  Value<DateTime> date,
  required String description,
});
typedef $$TaskTableUpdateCompanionBuilder = TaskCompanion Function({
  Value<int> id,
  Value<int> idDelivery,
  Value<String> type,
  Value<DateTime> date,
  Value<String> description,
});

final class $$TaskTableReferences
    extends BaseReferences<_$AppDatabase, $TaskTable, TaskData> {
  $$TaskTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $DeliveryTable _idDeliveryTable(_$AppDatabase db) => db.delivery
      .createAlias($_aliasNameGenerator(db.task.idDelivery, db.delivery.id));

  $$DeliveryTableProcessedTableManager get idDelivery {
    final $_column = $_itemColumn<int>('id_delivery')!;

    final manager = $$DeliveryTableTableManager($_db, $_db.delivery)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_idDeliveryTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$TaskTableFilterComposer extends Composer<_$AppDatabase, $TaskTable> {
  $$TaskTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  $$DeliveryTableFilterComposer get idDelivery {
    final $$DeliveryTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.idDelivery,
        referencedTable: $db.delivery,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DeliveryTableFilterComposer(
              $db: $db,
              $table: $db.delivery,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$TaskTableOrderingComposer extends Composer<_$AppDatabase, $TaskTable> {
  $$TaskTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  $$DeliveryTableOrderingComposer get idDelivery {
    final $$DeliveryTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.idDelivery,
        referencedTable: $db.delivery,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DeliveryTableOrderingComposer(
              $db: $db,
              $table: $db.delivery,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$TaskTableAnnotationComposer
    extends Composer<_$AppDatabase, $TaskTable> {
  $$TaskTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  $$DeliveryTableAnnotationComposer get idDelivery {
    final $$DeliveryTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.idDelivery,
        referencedTable: $db.delivery,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DeliveryTableAnnotationComposer(
              $db: $db,
              $table: $db.delivery,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$TaskTableTableManager extends RootTableManager<
    _$AppDatabase,
    $TaskTable,
    TaskData,
    $$TaskTableFilterComposer,
    $$TaskTableOrderingComposer,
    $$TaskTableAnnotationComposer,
    $$TaskTableCreateCompanionBuilder,
    $$TaskTableUpdateCompanionBuilder,
    (TaskData, $$TaskTableReferences),
    TaskData,
    PrefetchHooks Function({bool idDelivery})> {
  $$TaskTableTableManager(_$AppDatabase db, $TaskTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TaskTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TaskTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TaskTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> idDelivery = const Value.absent(),
            Value<String> type = const Value.absent(),
            Value<DateTime> date = const Value.absent(),
            Value<String> description = const Value.absent(),
          }) =>
              TaskCompanion(
            id: id,
            idDelivery: idDelivery,
            type: type,
            date: date,
            description: description,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int idDelivery,
            required String type,
            Value<DateTime> date = const Value.absent(),
            required String description,
          }) =>
              TaskCompanion.insert(
            id: id,
            idDelivery: idDelivery,
            type: type,
            date: date,
            description: description,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$TaskTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({idDelivery = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (idDelivery) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.idDelivery,
                    referencedTable: $$TaskTableReferences._idDeliveryTable(db),
                    referencedColumn:
                        $$TaskTableReferences._idDeliveryTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$TaskTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $TaskTable,
    TaskData,
    $$TaskTableFilterComposer,
    $$TaskTableOrderingComposer,
    $$TaskTableAnnotationComposer,
    $$TaskTableCreateCompanionBuilder,
    $$TaskTableUpdateCompanionBuilder,
    (TaskData, $$TaskTableReferences),
    TaskData,
    PrefetchHooks Function({bool idDelivery})>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$DeliveryTableTableManager get delivery =>
      $$DeliveryTableTableManager(_db, _db.delivery);
  $$DirectoryTableTableManager get directory =>
      $$DirectoryTableTableManager(_db, _db.directory);
  $$PhotoTableTableManager get photo =>
      $$PhotoTableTableManager(_db, _db.photo);
  $$TaskTableTableManager get task => $$TaskTableTableManager(_db, _db.task);
}
