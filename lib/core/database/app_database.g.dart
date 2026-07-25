// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $CyclesTable extends Cycles with TableInfo<$CyclesTable, Cycle> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CyclesTable(this.attachedDatabase, [this._alias]);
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
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('manual'),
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
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    startDate,
    endDate,
    source,
    notes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cycles';
  @override
  VerificationContext validateIntegrity(
    Insertable<Cycle> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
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
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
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
  Cycle map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Cycle(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      )!,
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_date'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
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
      ),
    );
  }

  @override
  $CyclesTable createAlias(String alias) {
    return $CyclesTable(attachedDatabase, alias);
  }
}

class Cycle extends DataClass implements Insertable<Cycle> {
  final int id;
  final DateTime startDate;
  final DateTime? endDate;

  /// 'manual' | 'predicted' | 'bootstrap'
  final String source;
  final String? notes;
  final DateTime createdAt;
  final DateTime? updatedAt;
  const Cycle({
    required this.id,
    required this.startDate,
    this.endDate,
    required this.source,
    this.notes,
    required this.createdAt,
    this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['start_date'] = Variable<DateTime>(startDate);
    if (!nullToAbsent || endDate != null) {
      map['end_date'] = Variable<DateTime>(endDate);
    }
    map['source'] = Variable<String>(source);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    return map;
  }

  CyclesCompanion toCompanion(bool nullToAbsent) {
    return CyclesCompanion(
      id: Value(id),
      startDate: Value(startDate),
      endDate: endDate == null && nullToAbsent
          ? const Value.absent()
          : Value(endDate),
      source: Value(source),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
    );
  }

  factory Cycle.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Cycle(
      id: serializer.fromJson<int>(json['id']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      endDate: serializer.fromJson<DateTime?>(json['endDate']),
      source: serializer.fromJson<String>(json['source']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'startDate': serializer.toJson<DateTime>(startDate),
      'endDate': serializer.toJson<DateTime?>(endDate),
      'source': serializer.toJson<String>(source),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
    };
  }

  Cycle copyWith({
    int? id,
    DateTime? startDate,
    Value<DateTime?> endDate = const Value.absent(),
    String? source,
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
    Value<DateTime?> updatedAt = const Value.absent(),
  }) => Cycle(
    id: id ?? this.id,
    startDate: startDate ?? this.startDate,
    endDate: endDate.present ? endDate.value : this.endDate,
    source: source ?? this.source,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
  );
  Cycle copyWithCompanion(CyclesCompanion data) {
    return Cycle(
      id: data.id.present ? data.id.value : this.id,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      source: data.source.present ? data.source.value : this.source,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Cycle(')
          ..write('id: $id, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('source: $source, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, startDate, endDate, source, notes, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Cycle &&
          other.id == this.id &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.source == this.source &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class CyclesCompanion extends UpdateCompanion<Cycle> {
  final Value<int> id;
  final Value<DateTime> startDate;
  final Value<DateTime?> endDate;
  final Value<String> source;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime?> updatedAt;
  const CyclesCompanion({
    this.id = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.source = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  CyclesCompanion.insert({
    this.id = const Value.absent(),
    required DateTime startDate,
    this.endDate = const Value.absent(),
    this.source = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : startDate = Value(startDate);
  static Insertable<Cycle> custom({
    Expression<int>? id,
    Expression<DateTime>? startDate,
    Expression<DateTime>? endDate,
    Expression<String>? source,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (source != null) 'source': source,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  CyclesCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? startDate,
    Value<DateTime?>? endDate,
    Value<String>? source,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
    Value<DateTime?>? updatedAt,
  }) {
    return CyclesCompanion(
      id: id ?? this.id,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      source: source ?? this.source,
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
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<DateTime>(endDate.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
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
    return (StringBuffer('CyclesCompanion(')
          ..write('id: $id, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('source: $source, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $PeriodDayLogsTable extends PeriodDayLogs
    with TableInfo<$PeriodDayLogsTable, PeriodDayLogData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PeriodDayLogsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _cycleIdMeta = const VerificationMeta(
    'cycleId',
  );
  @override
  late final GeneratedColumn<int> cycleId = GeneratedColumn<int>(
    'cycle_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES cycles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _logDateMeta = const VerificationMeta(
    'logDate',
  );
  @override
  late final GeneratedColumn<DateTime> logDate = GeneratedColumn<DateTime>(
    'log_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _flowLevelMeta = const VerificationMeta(
    'flowLevel',
  );
  @override
  late final GeneratedColumn<String> flowLevel = GeneratedColumn<String>(
    'flow_level',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _painLevelMeta = const VerificationMeta(
    'painLevel',
  );
  @override
  late final GeneratedColumn<int> painLevel = GeneratedColumn<int>(
    'pain_level',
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
    cycleId,
    logDate,
    flowLevel,
    painLevel,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'period_day_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<PeriodDayLogData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('cycle_id')) {
      context.handle(
        _cycleIdMeta,
        cycleId.isAcceptableOrUnknown(data['cycle_id']!, _cycleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_cycleIdMeta);
    }
    if (data.containsKey('log_date')) {
      context.handle(
        _logDateMeta,
        logDate.isAcceptableOrUnknown(data['log_date']!, _logDateMeta),
      );
    } else if (isInserting) {
      context.missing(_logDateMeta);
    }
    if (data.containsKey('flow_level')) {
      context.handle(
        _flowLevelMeta,
        flowLevel.isAcceptableOrUnknown(data['flow_level']!, _flowLevelMeta),
      );
    }
    if (data.containsKey('pain_level')) {
      context.handle(
        _painLevelMeta,
        painLevel.isAcceptableOrUnknown(data['pain_level']!, _painLevelMeta),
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
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {cycleId, logDate},
  ];
  @override
  PeriodDayLogData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PeriodDayLogData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      cycleId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cycle_id'],
      )!,
      logDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}log_date'],
      )!,
      flowLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}flow_level'],
      ),
      painLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pain_level'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $PeriodDayLogsTable createAlias(String alias) {
    return $PeriodDayLogsTable(attachedDatabase, alias);
  }
}

class PeriodDayLogData extends DataClass
    implements Insertable<PeriodDayLogData> {
  final int id;
  final int cycleId;
  final DateTime logDate;

  /// 'spotting' | 'light' | 'medium' | 'heavy'
  final String? flowLevel;

  /// 0–10 pain scale (optional, legacy field)
  final int? painLevel;
  final String? notes;
  const PeriodDayLogData({
    required this.id,
    required this.cycleId,
    required this.logDate,
    this.flowLevel,
    this.painLevel,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['cycle_id'] = Variable<int>(cycleId);
    map['log_date'] = Variable<DateTime>(logDate);
    if (!nullToAbsent || flowLevel != null) {
      map['flow_level'] = Variable<String>(flowLevel);
    }
    if (!nullToAbsent || painLevel != null) {
      map['pain_level'] = Variable<int>(painLevel);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  PeriodDayLogsCompanion toCompanion(bool nullToAbsent) {
    return PeriodDayLogsCompanion(
      id: Value(id),
      cycleId: Value(cycleId),
      logDate: Value(logDate),
      flowLevel: flowLevel == null && nullToAbsent
          ? const Value.absent()
          : Value(flowLevel),
      painLevel: painLevel == null && nullToAbsent
          ? const Value.absent()
          : Value(painLevel),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory PeriodDayLogData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PeriodDayLogData(
      id: serializer.fromJson<int>(json['id']),
      cycleId: serializer.fromJson<int>(json['cycleId']),
      logDate: serializer.fromJson<DateTime>(json['logDate']),
      flowLevel: serializer.fromJson<String?>(json['flowLevel']),
      painLevel: serializer.fromJson<int?>(json['painLevel']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'cycleId': serializer.toJson<int>(cycleId),
      'logDate': serializer.toJson<DateTime>(logDate),
      'flowLevel': serializer.toJson<String?>(flowLevel),
      'painLevel': serializer.toJson<int?>(painLevel),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  PeriodDayLogData copyWith({
    int? id,
    int? cycleId,
    DateTime? logDate,
    Value<String?> flowLevel = const Value.absent(),
    Value<int?> painLevel = const Value.absent(),
    Value<String?> notes = const Value.absent(),
  }) => PeriodDayLogData(
    id: id ?? this.id,
    cycleId: cycleId ?? this.cycleId,
    logDate: logDate ?? this.logDate,
    flowLevel: flowLevel.present ? flowLevel.value : this.flowLevel,
    painLevel: painLevel.present ? painLevel.value : this.painLevel,
    notes: notes.present ? notes.value : this.notes,
  );
  PeriodDayLogData copyWithCompanion(PeriodDayLogsCompanion data) {
    return PeriodDayLogData(
      id: data.id.present ? data.id.value : this.id,
      cycleId: data.cycleId.present ? data.cycleId.value : this.cycleId,
      logDate: data.logDate.present ? data.logDate.value : this.logDate,
      flowLevel: data.flowLevel.present ? data.flowLevel.value : this.flowLevel,
      painLevel: data.painLevel.present ? data.painLevel.value : this.painLevel,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PeriodDayLogData(')
          ..write('id: $id, ')
          ..write('cycleId: $cycleId, ')
          ..write('logDate: $logDate, ')
          ..write('flowLevel: $flowLevel, ')
          ..write('painLevel: $painLevel, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, cycleId, logDate, flowLevel, painLevel, notes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PeriodDayLogData &&
          other.id == this.id &&
          other.cycleId == this.cycleId &&
          other.logDate == this.logDate &&
          other.flowLevel == this.flowLevel &&
          other.painLevel == this.painLevel &&
          other.notes == this.notes);
}

class PeriodDayLogsCompanion extends UpdateCompanion<PeriodDayLogData> {
  final Value<int> id;
  final Value<int> cycleId;
  final Value<DateTime> logDate;
  final Value<String?> flowLevel;
  final Value<int?> painLevel;
  final Value<String?> notes;
  const PeriodDayLogsCompanion({
    this.id = const Value.absent(),
    this.cycleId = const Value.absent(),
    this.logDate = const Value.absent(),
    this.flowLevel = const Value.absent(),
    this.painLevel = const Value.absent(),
    this.notes = const Value.absent(),
  });
  PeriodDayLogsCompanion.insert({
    this.id = const Value.absent(),
    required int cycleId,
    required DateTime logDate,
    this.flowLevel = const Value.absent(),
    this.painLevel = const Value.absent(),
    this.notes = const Value.absent(),
  }) : cycleId = Value(cycleId),
       logDate = Value(logDate);
  static Insertable<PeriodDayLogData> custom({
    Expression<int>? id,
    Expression<int>? cycleId,
    Expression<DateTime>? logDate,
    Expression<String>? flowLevel,
    Expression<int>? painLevel,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (cycleId != null) 'cycle_id': cycleId,
      if (logDate != null) 'log_date': logDate,
      if (flowLevel != null) 'flow_level': flowLevel,
      if (painLevel != null) 'pain_level': painLevel,
      if (notes != null) 'notes': notes,
    });
  }

  PeriodDayLogsCompanion copyWith({
    Value<int>? id,
    Value<int>? cycleId,
    Value<DateTime>? logDate,
    Value<String?>? flowLevel,
    Value<int?>? painLevel,
    Value<String?>? notes,
  }) {
    return PeriodDayLogsCompanion(
      id: id ?? this.id,
      cycleId: cycleId ?? this.cycleId,
      logDate: logDate ?? this.logDate,
      flowLevel: flowLevel ?? this.flowLevel,
      painLevel: painLevel ?? this.painLevel,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (cycleId.present) {
      map['cycle_id'] = Variable<int>(cycleId.value);
    }
    if (logDate.present) {
      map['log_date'] = Variable<DateTime>(logDate.value);
    }
    if (flowLevel.present) {
      map['flow_level'] = Variable<String>(flowLevel.value);
    }
    if (painLevel.present) {
      map['pain_level'] = Variable<int>(painLevel.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PeriodDayLogsCompanion(')
          ..write('id: $id, ')
          ..write('cycleId: $cycleId, ')
          ..write('logDate: $logDate, ')
          ..write('flowLevel: $flowLevel, ')
          ..write('painLevel: $painLevel, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $DailyLogsTable extends DailyLogs
    with TableInfo<$DailyLogsTable, DailyLogData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailyLogsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _flowLevelMeta = const VerificationMeta(
    'flowLevel',
  );
  @override
  late final GeneratedColumn<String> flowLevel = GeneratedColumn<String>(
    'flow_level',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _symptomsMeta = const VerificationMeta(
    'symptoms',
  );
  @override
  late final GeneratedColumn<String> symptoms = GeneratedColumn<String>(
    'symptoms',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _moodScoreMeta = const VerificationMeta(
    'moodScore',
  );
  @override
  late final GeneratedColumn<int> moodScore = GeneratedColumn<int>(
    'mood_score',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _energyMeta = const VerificationMeta('energy');
  @override
  late final GeneratedColumn<String> energy = GeneratedColumn<String>(
    'energy',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sleepHoursMeta = const VerificationMeta(
    'sleepHours',
  );
  @override
  late final GeneratedColumn<double> sleepHours = GeneratedColumn<double>(
    'sleep_hours',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _waterGlassesMeta = const VerificationMeta(
    'waterGlasses',
  );
  @override
  late final GeneratedColumn<int> waterGlasses = GeneratedColumn<int>(
    'water_glasses',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _bbtMeta = const VerificationMeta('bbt');
  @override
  late final GeneratedColumn<double> bbt = GeneratedColumn<double>(
    'bbt',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _waterTargetGlassesMeta =
      const VerificationMeta('waterTargetGlasses');
  @override
  late final GeneratedColumn<int> waterTargetGlasses = GeneratedColumn<int>(
    'water_target_glasses',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(8),
  );
  static const VerificationMeta _sexActivityMeta = const VerificationMeta(
    'sexActivity',
  );
  @override
  late final GeneratedColumn<String> sexActivity = GeneratedColumn<String>(
    'sex_activity',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dischargeTypeMeta = const VerificationMeta(
    'dischargeType',
  );
  @override
  late final GeneratedColumn<String> dischargeType = GeneratedColumn<String>(
    'discharge_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _digestionSymptomsMeta = const VerificationMeta(
    'digestionSymptoms',
  );
  @override
  late final GeneratedColumn<String> digestionSymptoms =
      GeneratedColumn<String>(
        'digestion_symptoms',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _ovulationTestMeta = const VerificationMeta(
    'ovulationTest',
  );
  @override
  late final GeneratedColumn<String> ovulationTest = GeneratedColumn<String>(
    'ovulation_test',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pregnancyTestMeta = const VerificationMeta(
    'pregnancyTest',
  );
  @override
  late final GeneratedColumn<String> pregnancyTest = GeneratedColumn<String>(
    'pregnancy_test',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pillsTakenMeta = const VerificationMeta(
    'pillsTaken',
  );
  @override
  late final GeneratedColumn<String> pillsTaken = GeneratedColumn<String>(
    'pills_taken',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weightKgMeta = const VerificationMeta(
    'weightKg',
  );
  @override
  late final GeneratedColumn<double> weightKg = GeneratedColumn<double>(
    'weight_kg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    date,
    flowLevel,
    symptoms,
    moodScore,
    energy,
    sleepHours,
    waterGlasses,
    bbt,
    note,
    waterTargetGlasses,
    sexActivity,
    dischargeType,
    digestionSymptoms,
    ovulationTest,
    pregnancyTest,
    pillsTaken,
    weightKg,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<DailyLogData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('flow_level')) {
      context.handle(
        _flowLevelMeta,
        flowLevel.isAcceptableOrUnknown(data['flow_level']!, _flowLevelMeta),
      );
    }
    if (data.containsKey('symptoms')) {
      context.handle(
        _symptomsMeta,
        symptoms.isAcceptableOrUnknown(data['symptoms']!, _symptomsMeta),
      );
    }
    if (data.containsKey('mood_score')) {
      context.handle(
        _moodScoreMeta,
        moodScore.isAcceptableOrUnknown(data['mood_score']!, _moodScoreMeta),
      );
    }
    if (data.containsKey('energy')) {
      context.handle(
        _energyMeta,
        energy.isAcceptableOrUnknown(data['energy']!, _energyMeta),
      );
    }
    if (data.containsKey('sleep_hours')) {
      context.handle(
        _sleepHoursMeta,
        sleepHours.isAcceptableOrUnknown(data['sleep_hours']!, _sleepHoursMeta),
      );
    }
    if (data.containsKey('water_glasses')) {
      context.handle(
        _waterGlassesMeta,
        waterGlasses.isAcceptableOrUnknown(
          data['water_glasses']!,
          _waterGlassesMeta,
        ),
      );
    }
    if (data.containsKey('bbt')) {
      context.handle(
        _bbtMeta,
        bbt.isAcceptableOrUnknown(data['bbt']!, _bbtMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('water_target_glasses')) {
      context.handle(
        _waterTargetGlassesMeta,
        waterTargetGlasses.isAcceptableOrUnknown(
          data['water_target_glasses']!,
          _waterTargetGlassesMeta,
        ),
      );
    }
    if (data.containsKey('sex_activity')) {
      context.handle(
        _sexActivityMeta,
        sexActivity.isAcceptableOrUnknown(
          data['sex_activity']!,
          _sexActivityMeta,
        ),
      );
    }
    if (data.containsKey('discharge_type')) {
      context.handle(
        _dischargeTypeMeta,
        dischargeType.isAcceptableOrUnknown(
          data['discharge_type']!,
          _dischargeTypeMeta,
        ),
      );
    }
    if (data.containsKey('digestion_symptoms')) {
      context.handle(
        _digestionSymptomsMeta,
        digestionSymptoms.isAcceptableOrUnknown(
          data['digestion_symptoms']!,
          _digestionSymptomsMeta,
        ),
      );
    }
    if (data.containsKey('ovulation_test')) {
      context.handle(
        _ovulationTestMeta,
        ovulationTest.isAcceptableOrUnknown(
          data['ovulation_test']!,
          _ovulationTestMeta,
        ),
      );
    }
    if (data.containsKey('pregnancy_test')) {
      context.handle(
        _pregnancyTestMeta,
        pregnancyTest.isAcceptableOrUnknown(
          data['pregnancy_test']!,
          _pregnancyTestMeta,
        ),
      );
    }
    if (data.containsKey('pills_taken')) {
      context.handle(
        _pillsTakenMeta,
        pillsTaken.isAcceptableOrUnknown(data['pills_taken']!, _pillsTakenMeta),
      );
    }
    if (data.containsKey('weight_kg')) {
      context.handle(
        _weightKgMeta,
        weightKg.isAcceptableOrUnknown(data['weight_kg']!, _weightKgMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {date},
  ];
  @override
  DailyLogData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailyLogData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      flowLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}flow_level'],
      ),
      symptoms: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}symptoms'],
      ),
      moodScore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mood_score'],
      ),
      energy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}energy'],
      ),
      sleepHours: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}sleep_hours'],
      ),
      waterGlasses: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}water_glasses'],
      )!,
      bbt: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}bbt'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      waterTargetGlasses: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}water_target_glasses'],
      )!,
      sexActivity: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sex_activity'],
      ),
      dischargeType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}discharge_type'],
      ),
      digestionSymptoms: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}digestion_symptoms'],
      ),
      ovulationTest: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ovulation_test'],
      ),
      pregnancyTest: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pregnancy_test'],
      ),
      pillsTaken: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pills_taken'],
      ),
      weightKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight_kg'],
      ),
    );
  }

  @override
  $DailyLogsTable createAlias(String alias) {
    return $DailyLogsTable(attachedDatabase, alias);
  }
}

class DailyLogData extends DataClass implements Insertable<DailyLogData> {
  final int id;
  final DateTime date;

  /// 'light' | 'medium' | 'heavy' | 'spotting'
  final String? flowLevel;

  /// JSON array e.g. '["cramps","headache"]'
  final String? symptoms;

  /// 1 (very low) to 5 (great)
  final int? moodScore;

  /// 'low' | 'medium' | 'high'
  final String? energy;
  final double? sleepHours;
  final int waterGlasses;
  final double? bbt;
  final String? note;
  final int waterTargetGlasses;

  /// JSON array
  final String? sexActivity;

  /// JSON array
  final String? dischargeType;

  /// JSON array
  final String? digestionSymptoms;
  final String? ovulationTest;
  final String? pregnancyTest;

  /// JSON array
  final String? pillsTaken;
  final double? weightKg;
  const DailyLogData({
    required this.id,
    required this.date,
    this.flowLevel,
    this.symptoms,
    this.moodScore,
    this.energy,
    this.sleepHours,
    required this.waterGlasses,
    this.bbt,
    this.note,
    required this.waterTargetGlasses,
    this.sexActivity,
    this.dischargeType,
    this.digestionSymptoms,
    this.ovulationTest,
    this.pregnancyTest,
    this.pillsTaken,
    this.weightKg,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['date'] = Variable<DateTime>(date);
    if (!nullToAbsent || flowLevel != null) {
      map['flow_level'] = Variable<String>(flowLevel);
    }
    if (!nullToAbsent || symptoms != null) {
      map['symptoms'] = Variable<String>(symptoms);
    }
    if (!nullToAbsent || moodScore != null) {
      map['mood_score'] = Variable<int>(moodScore);
    }
    if (!nullToAbsent || energy != null) {
      map['energy'] = Variable<String>(energy);
    }
    if (!nullToAbsent || sleepHours != null) {
      map['sleep_hours'] = Variable<double>(sleepHours);
    }
    map['water_glasses'] = Variable<int>(waterGlasses);
    if (!nullToAbsent || bbt != null) {
      map['bbt'] = Variable<double>(bbt);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['water_target_glasses'] = Variable<int>(waterTargetGlasses);
    if (!nullToAbsent || sexActivity != null) {
      map['sex_activity'] = Variable<String>(sexActivity);
    }
    if (!nullToAbsent || dischargeType != null) {
      map['discharge_type'] = Variable<String>(dischargeType);
    }
    if (!nullToAbsent || digestionSymptoms != null) {
      map['digestion_symptoms'] = Variable<String>(digestionSymptoms);
    }
    if (!nullToAbsent || ovulationTest != null) {
      map['ovulation_test'] = Variable<String>(ovulationTest);
    }
    if (!nullToAbsent || pregnancyTest != null) {
      map['pregnancy_test'] = Variable<String>(pregnancyTest);
    }
    if (!nullToAbsent || pillsTaken != null) {
      map['pills_taken'] = Variable<String>(pillsTaken);
    }
    if (!nullToAbsent || weightKg != null) {
      map['weight_kg'] = Variable<double>(weightKg);
    }
    return map;
  }

  DailyLogsCompanion toCompanion(bool nullToAbsent) {
    return DailyLogsCompanion(
      id: Value(id),
      date: Value(date),
      flowLevel: flowLevel == null && nullToAbsent
          ? const Value.absent()
          : Value(flowLevel),
      symptoms: symptoms == null && nullToAbsent
          ? const Value.absent()
          : Value(symptoms),
      moodScore: moodScore == null && nullToAbsent
          ? const Value.absent()
          : Value(moodScore),
      energy: energy == null && nullToAbsent
          ? const Value.absent()
          : Value(energy),
      sleepHours: sleepHours == null && nullToAbsent
          ? const Value.absent()
          : Value(sleepHours),
      waterGlasses: Value(waterGlasses),
      bbt: bbt == null && nullToAbsent ? const Value.absent() : Value(bbt),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      waterTargetGlasses: Value(waterTargetGlasses),
      sexActivity: sexActivity == null && nullToAbsent
          ? const Value.absent()
          : Value(sexActivity),
      dischargeType: dischargeType == null && nullToAbsent
          ? const Value.absent()
          : Value(dischargeType),
      digestionSymptoms: digestionSymptoms == null && nullToAbsent
          ? const Value.absent()
          : Value(digestionSymptoms),
      ovulationTest: ovulationTest == null && nullToAbsent
          ? const Value.absent()
          : Value(ovulationTest),
      pregnancyTest: pregnancyTest == null && nullToAbsent
          ? const Value.absent()
          : Value(pregnancyTest),
      pillsTaken: pillsTaken == null && nullToAbsent
          ? const Value.absent()
          : Value(pillsTaken),
      weightKg: weightKg == null && nullToAbsent
          ? const Value.absent()
          : Value(weightKg),
    );
  }

  factory DailyLogData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailyLogData(
      id: serializer.fromJson<int>(json['id']),
      date: serializer.fromJson<DateTime>(json['date']),
      flowLevel: serializer.fromJson<String?>(json['flowLevel']),
      symptoms: serializer.fromJson<String?>(json['symptoms']),
      moodScore: serializer.fromJson<int?>(json['moodScore']),
      energy: serializer.fromJson<String?>(json['energy']),
      sleepHours: serializer.fromJson<double?>(json['sleepHours']),
      waterGlasses: serializer.fromJson<int>(json['waterGlasses']),
      bbt: serializer.fromJson<double?>(json['bbt']),
      note: serializer.fromJson<String?>(json['note']),
      waterTargetGlasses: serializer.fromJson<int>(json['waterTargetGlasses']),
      sexActivity: serializer.fromJson<String?>(json['sexActivity']),
      dischargeType: serializer.fromJson<String?>(json['dischargeType']),
      digestionSymptoms: serializer.fromJson<String?>(
        json['digestionSymptoms'],
      ),
      ovulationTest: serializer.fromJson<String?>(json['ovulationTest']),
      pregnancyTest: serializer.fromJson<String?>(json['pregnancyTest']),
      pillsTaken: serializer.fromJson<String?>(json['pillsTaken']),
      weightKg: serializer.fromJson<double?>(json['weightKg']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'date': serializer.toJson<DateTime>(date),
      'flowLevel': serializer.toJson<String?>(flowLevel),
      'symptoms': serializer.toJson<String?>(symptoms),
      'moodScore': serializer.toJson<int?>(moodScore),
      'energy': serializer.toJson<String?>(energy),
      'sleepHours': serializer.toJson<double?>(sleepHours),
      'waterGlasses': serializer.toJson<int>(waterGlasses),
      'bbt': serializer.toJson<double?>(bbt),
      'note': serializer.toJson<String?>(note),
      'waterTargetGlasses': serializer.toJson<int>(waterTargetGlasses),
      'sexActivity': serializer.toJson<String?>(sexActivity),
      'dischargeType': serializer.toJson<String?>(dischargeType),
      'digestionSymptoms': serializer.toJson<String?>(digestionSymptoms),
      'ovulationTest': serializer.toJson<String?>(ovulationTest),
      'pregnancyTest': serializer.toJson<String?>(pregnancyTest),
      'pillsTaken': serializer.toJson<String?>(pillsTaken),
      'weightKg': serializer.toJson<double?>(weightKg),
    };
  }

  DailyLogData copyWith({
    int? id,
    DateTime? date,
    Value<String?> flowLevel = const Value.absent(),
    Value<String?> symptoms = const Value.absent(),
    Value<int?> moodScore = const Value.absent(),
    Value<String?> energy = const Value.absent(),
    Value<double?> sleepHours = const Value.absent(),
    int? waterGlasses,
    Value<double?> bbt = const Value.absent(),
    Value<String?> note = const Value.absent(),
    int? waterTargetGlasses,
    Value<String?> sexActivity = const Value.absent(),
    Value<String?> dischargeType = const Value.absent(),
    Value<String?> digestionSymptoms = const Value.absent(),
    Value<String?> ovulationTest = const Value.absent(),
    Value<String?> pregnancyTest = const Value.absent(),
    Value<String?> pillsTaken = const Value.absent(),
    Value<double?> weightKg = const Value.absent(),
  }) => DailyLogData(
    id: id ?? this.id,
    date: date ?? this.date,
    flowLevel: flowLevel.present ? flowLevel.value : this.flowLevel,
    symptoms: symptoms.present ? symptoms.value : this.symptoms,
    moodScore: moodScore.present ? moodScore.value : this.moodScore,
    energy: energy.present ? energy.value : this.energy,
    sleepHours: sleepHours.present ? sleepHours.value : this.sleepHours,
    waterGlasses: waterGlasses ?? this.waterGlasses,
    bbt: bbt.present ? bbt.value : this.bbt,
    note: note.present ? note.value : this.note,
    waterTargetGlasses: waterTargetGlasses ?? this.waterTargetGlasses,
    sexActivity: sexActivity.present ? sexActivity.value : this.sexActivity,
    dischargeType: dischargeType.present
        ? dischargeType.value
        : this.dischargeType,
    digestionSymptoms: digestionSymptoms.present
        ? digestionSymptoms.value
        : this.digestionSymptoms,
    ovulationTest: ovulationTest.present
        ? ovulationTest.value
        : this.ovulationTest,
    pregnancyTest: pregnancyTest.present
        ? pregnancyTest.value
        : this.pregnancyTest,
    pillsTaken: pillsTaken.present ? pillsTaken.value : this.pillsTaken,
    weightKg: weightKg.present ? weightKg.value : this.weightKg,
  );
  DailyLogData copyWithCompanion(DailyLogsCompanion data) {
    return DailyLogData(
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      flowLevel: data.flowLevel.present ? data.flowLevel.value : this.flowLevel,
      symptoms: data.symptoms.present ? data.symptoms.value : this.symptoms,
      moodScore: data.moodScore.present ? data.moodScore.value : this.moodScore,
      energy: data.energy.present ? data.energy.value : this.energy,
      sleepHours: data.sleepHours.present
          ? data.sleepHours.value
          : this.sleepHours,
      waterGlasses: data.waterGlasses.present
          ? data.waterGlasses.value
          : this.waterGlasses,
      bbt: data.bbt.present ? data.bbt.value : this.bbt,
      note: data.note.present ? data.note.value : this.note,
      waterTargetGlasses: data.waterTargetGlasses.present
          ? data.waterTargetGlasses.value
          : this.waterTargetGlasses,
      sexActivity: data.sexActivity.present
          ? data.sexActivity.value
          : this.sexActivity,
      dischargeType: data.dischargeType.present
          ? data.dischargeType.value
          : this.dischargeType,
      digestionSymptoms: data.digestionSymptoms.present
          ? data.digestionSymptoms.value
          : this.digestionSymptoms,
      ovulationTest: data.ovulationTest.present
          ? data.ovulationTest.value
          : this.ovulationTest,
      pregnancyTest: data.pregnancyTest.present
          ? data.pregnancyTest.value
          : this.pregnancyTest,
      pillsTaken: data.pillsTaken.present
          ? data.pillsTaken.value
          : this.pillsTaken,
      weightKg: data.weightKg.present ? data.weightKg.value : this.weightKg,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailyLogData(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('flowLevel: $flowLevel, ')
          ..write('symptoms: $symptoms, ')
          ..write('moodScore: $moodScore, ')
          ..write('energy: $energy, ')
          ..write('sleepHours: $sleepHours, ')
          ..write('waterGlasses: $waterGlasses, ')
          ..write('bbt: $bbt, ')
          ..write('note: $note, ')
          ..write('waterTargetGlasses: $waterTargetGlasses, ')
          ..write('sexActivity: $sexActivity, ')
          ..write('dischargeType: $dischargeType, ')
          ..write('digestionSymptoms: $digestionSymptoms, ')
          ..write('ovulationTest: $ovulationTest, ')
          ..write('pregnancyTest: $pregnancyTest, ')
          ..write('pillsTaken: $pillsTaken, ')
          ..write('weightKg: $weightKg')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    date,
    flowLevel,
    symptoms,
    moodScore,
    energy,
    sleepHours,
    waterGlasses,
    bbt,
    note,
    waterTargetGlasses,
    sexActivity,
    dischargeType,
    digestionSymptoms,
    ovulationTest,
    pregnancyTest,
    pillsTaken,
    weightKg,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailyLogData &&
          other.id == this.id &&
          other.date == this.date &&
          other.flowLevel == this.flowLevel &&
          other.symptoms == this.symptoms &&
          other.moodScore == this.moodScore &&
          other.energy == this.energy &&
          other.sleepHours == this.sleepHours &&
          other.waterGlasses == this.waterGlasses &&
          other.bbt == this.bbt &&
          other.note == this.note &&
          other.waterTargetGlasses == this.waterTargetGlasses &&
          other.sexActivity == this.sexActivity &&
          other.dischargeType == this.dischargeType &&
          other.digestionSymptoms == this.digestionSymptoms &&
          other.ovulationTest == this.ovulationTest &&
          other.pregnancyTest == this.pregnancyTest &&
          other.pillsTaken == this.pillsTaken &&
          other.weightKg == this.weightKg);
}

class DailyLogsCompanion extends UpdateCompanion<DailyLogData> {
  final Value<int> id;
  final Value<DateTime> date;
  final Value<String?> flowLevel;
  final Value<String?> symptoms;
  final Value<int?> moodScore;
  final Value<String?> energy;
  final Value<double?> sleepHours;
  final Value<int> waterGlasses;
  final Value<double?> bbt;
  final Value<String?> note;
  final Value<int> waterTargetGlasses;
  final Value<String?> sexActivity;
  final Value<String?> dischargeType;
  final Value<String?> digestionSymptoms;
  final Value<String?> ovulationTest;
  final Value<String?> pregnancyTest;
  final Value<String?> pillsTaken;
  final Value<double?> weightKg;
  const DailyLogsCompanion({
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.flowLevel = const Value.absent(),
    this.symptoms = const Value.absent(),
    this.moodScore = const Value.absent(),
    this.energy = const Value.absent(),
    this.sleepHours = const Value.absent(),
    this.waterGlasses = const Value.absent(),
    this.bbt = const Value.absent(),
    this.note = const Value.absent(),
    this.waterTargetGlasses = const Value.absent(),
    this.sexActivity = const Value.absent(),
    this.dischargeType = const Value.absent(),
    this.digestionSymptoms = const Value.absent(),
    this.ovulationTest = const Value.absent(),
    this.pregnancyTest = const Value.absent(),
    this.pillsTaken = const Value.absent(),
    this.weightKg = const Value.absent(),
  });
  DailyLogsCompanion.insert({
    this.id = const Value.absent(),
    required DateTime date,
    this.flowLevel = const Value.absent(),
    this.symptoms = const Value.absent(),
    this.moodScore = const Value.absent(),
    this.energy = const Value.absent(),
    this.sleepHours = const Value.absent(),
    this.waterGlasses = const Value.absent(),
    this.bbt = const Value.absent(),
    this.note = const Value.absent(),
    this.waterTargetGlasses = const Value.absent(),
    this.sexActivity = const Value.absent(),
    this.dischargeType = const Value.absent(),
    this.digestionSymptoms = const Value.absent(),
    this.ovulationTest = const Value.absent(),
    this.pregnancyTest = const Value.absent(),
    this.pillsTaken = const Value.absent(),
    this.weightKg = const Value.absent(),
  }) : date = Value(date);
  static Insertable<DailyLogData> custom({
    Expression<int>? id,
    Expression<DateTime>? date,
    Expression<String>? flowLevel,
    Expression<String>? symptoms,
    Expression<int>? moodScore,
    Expression<String>? energy,
    Expression<double>? sleepHours,
    Expression<int>? waterGlasses,
    Expression<double>? bbt,
    Expression<String>? note,
    Expression<int>? waterTargetGlasses,
    Expression<String>? sexActivity,
    Expression<String>? dischargeType,
    Expression<String>? digestionSymptoms,
    Expression<String>? ovulationTest,
    Expression<String>? pregnancyTest,
    Expression<String>? pillsTaken,
    Expression<double>? weightKg,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (flowLevel != null) 'flow_level': flowLevel,
      if (symptoms != null) 'symptoms': symptoms,
      if (moodScore != null) 'mood_score': moodScore,
      if (energy != null) 'energy': energy,
      if (sleepHours != null) 'sleep_hours': sleepHours,
      if (waterGlasses != null) 'water_glasses': waterGlasses,
      if (bbt != null) 'bbt': bbt,
      if (note != null) 'note': note,
      if (waterTargetGlasses != null)
        'water_target_glasses': waterTargetGlasses,
      if (sexActivity != null) 'sex_activity': sexActivity,
      if (dischargeType != null) 'discharge_type': dischargeType,
      if (digestionSymptoms != null) 'digestion_symptoms': digestionSymptoms,
      if (ovulationTest != null) 'ovulation_test': ovulationTest,
      if (pregnancyTest != null) 'pregnancy_test': pregnancyTest,
      if (pillsTaken != null) 'pills_taken': pillsTaken,
      if (weightKg != null) 'weight_kg': weightKg,
    });
  }

  DailyLogsCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? date,
    Value<String?>? flowLevel,
    Value<String?>? symptoms,
    Value<int?>? moodScore,
    Value<String?>? energy,
    Value<double?>? sleepHours,
    Value<int>? waterGlasses,
    Value<double?>? bbt,
    Value<String?>? note,
    Value<int>? waterTargetGlasses,
    Value<String?>? sexActivity,
    Value<String?>? dischargeType,
    Value<String?>? digestionSymptoms,
    Value<String?>? ovulationTest,
    Value<String?>? pregnancyTest,
    Value<String?>? pillsTaken,
    Value<double?>? weightKg,
  }) {
    return DailyLogsCompanion(
      id: id ?? this.id,
      date: date ?? this.date,
      flowLevel: flowLevel ?? this.flowLevel,
      symptoms: symptoms ?? this.symptoms,
      moodScore: moodScore ?? this.moodScore,
      energy: energy ?? this.energy,
      sleepHours: sleepHours ?? this.sleepHours,
      waterGlasses: waterGlasses ?? this.waterGlasses,
      bbt: bbt ?? this.bbt,
      note: note ?? this.note,
      waterTargetGlasses: waterTargetGlasses ?? this.waterTargetGlasses,
      sexActivity: sexActivity ?? this.sexActivity,
      dischargeType: dischargeType ?? this.dischargeType,
      digestionSymptoms: digestionSymptoms ?? this.digestionSymptoms,
      ovulationTest: ovulationTest ?? this.ovulationTest,
      pregnancyTest: pregnancyTest ?? this.pregnancyTest,
      pillsTaken: pillsTaken ?? this.pillsTaken,
      weightKg: weightKg ?? this.weightKg,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (flowLevel.present) {
      map['flow_level'] = Variable<String>(flowLevel.value);
    }
    if (symptoms.present) {
      map['symptoms'] = Variable<String>(symptoms.value);
    }
    if (moodScore.present) {
      map['mood_score'] = Variable<int>(moodScore.value);
    }
    if (energy.present) {
      map['energy'] = Variable<String>(energy.value);
    }
    if (sleepHours.present) {
      map['sleep_hours'] = Variable<double>(sleepHours.value);
    }
    if (waterGlasses.present) {
      map['water_glasses'] = Variable<int>(waterGlasses.value);
    }
    if (bbt.present) {
      map['bbt'] = Variable<double>(bbt.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (waterTargetGlasses.present) {
      map['water_target_glasses'] = Variable<int>(waterTargetGlasses.value);
    }
    if (sexActivity.present) {
      map['sex_activity'] = Variable<String>(sexActivity.value);
    }
    if (dischargeType.present) {
      map['discharge_type'] = Variable<String>(dischargeType.value);
    }
    if (digestionSymptoms.present) {
      map['digestion_symptoms'] = Variable<String>(digestionSymptoms.value);
    }
    if (ovulationTest.present) {
      map['ovulation_test'] = Variable<String>(ovulationTest.value);
    }
    if (pregnancyTest.present) {
      map['pregnancy_test'] = Variable<String>(pregnancyTest.value);
    }
    if (pillsTaken.present) {
      map['pills_taken'] = Variable<String>(pillsTaken.value);
    }
    if (weightKg.present) {
      map['weight_kg'] = Variable<double>(weightKg.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailyLogsCompanion(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('flowLevel: $flowLevel, ')
          ..write('symptoms: $symptoms, ')
          ..write('moodScore: $moodScore, ')
          ..write('energy: $energy, ')
          ..write('sleepHours: $sleepHours, ')
          ..write('waterGlasses: $waterGlasses, ')
          ..write('bbt: $bbt, ')
          ..write('note: $note, ')
          ..write('waterTargetGlasses: $waterTargetGlasses, ')
          ..write('sexActivity: $sexActivity, ')
          ..write('dischargeType: $dischargeType, ')
          ..write('digestionSymptoms: $digestionSymptoms, ')
          ..write('ovulationTest: $ovulationTest, ')
          ..write('pregnancyTest: $pregnancyTest, ')
          ..write('pillsTaken: $pillsTaken, ')
          ..write('weightKg: $weightKg')
          ..write(')'))
        .toString();
  }
}

class $CustomSymptomTagsTable extends CustomSymptomTags
    with TableInfo<$CustomSymptomTagsTable, CustomSymptomTag> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CustomSymptomTagsTable(this.attachedDatabase, [this._alias]);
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
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  @override
  List<GeneratedColumn> get $columns => [id, name];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'custom_symptom_tags';
  @override
  VerificationContext validateIntegrity(
    Insertable<CustomSymptomTag> instance, {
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
  CustomSymptomTag map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CustomSymptomTag(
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
  $CustomSymptomTagsTable createAlias(String alias) {
    return $CustomSymptomTagsTable(attachedDatabase, alias);
  }
}

class CustomSymptomTag extends DataClass
    implements Insertable<CustomSymptomTag> {
  final int id;
  final String name;
  const CustomSymptomTag({required this.id, required this.name});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    return map;
  }

  CustomSymptomTagsCompanion toCompanion(bool nullToAbsent) {
    return CustomSymptomTagsCompanion(id: Value(id), name: Value(name));
  }

  factory CustomSymptomTag.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CustomSymptomTag(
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

  CustomSymptomTag copyWith({int? id, String? name}) =>
      CustomSymptomTag(id: id ?? this.id, name: name ?? this.name);
  CustomSymptomTag copyWithCompanion(CustomSymptomTagsCompanion data) {
    return CustomSymptomTag(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CustomSymptomTag(')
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
      (other is CustomSymptomTag &&
          other.id == this.id &&
          other.name == this.name);
}

class CustomSymptomTagsCompanion extends UpdateCompanion<CustomSymptomTag> {
  final Value<int> id;
  final Value<String> name;
  const CustomSymptomTagsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
  });
  CustomSymptomTagsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
  }) : name = Value(name);
  static Insertable<CustomSymptomTag> custom({
    Expression<int>? id,
    Expression<String>? name,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
    });
  }

  CustomSymptomTagsCompanion copyWith({Value<int>? id, Value<String>? name}) {
    return CustomSymptomTagsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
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
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CustomSymptomTagsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }
}

class $RemindersTable extends Reminders
    with TableInfo<$RemindersTable, Reminder> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RemindersTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fireTimeMeta = const VerificationMeta(
    'fireTime',
  );
  @override
  late final GeneratedColumn<String> fireTime = GeneratedColumn<String>(
    'fire_time',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _offsetDaysMeta = const VerificationMeta(
    'offsetDays',
  );
  @override
  late final GeneratedColumn<int> offsetDays = GeneratedColumn<int>(
    'offset_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _enabledMeta = const VerificationMeta(
    'enabled',
  );
  @override
  late final GeneratedColumn<bool> enabled = GeneratedColumn<bool>(
    'enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _toneStyleMeta = const VerificationMeta(
    'toneStyle',
  );
  @override
  late final GeneratedColumn<String> toneStyle = GeneratedColumn<String>(
    'tone_style',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    type,
    fireTime,
    offsetDays,
    enabled,
    toneStyle,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reminders';
  @override
  VerificationContext validateIntegrity(
    Insertable<Reminder> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('fire_time')) {
      context.handle(
        _fireTimeMeta,
        fireTime.isAcceptableOrUnknown(data['fire_time']!, _fireTimeMeta),
      );
    }
    if (data.containsKey('offset_days')) {
      context.handle(
        _offsetDaysMeta,
        offsetDays.isAcceptableOrUnknown(data['offset_days']!, _offsetDaysMeta),
      );
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    }
    if (data.containsKey('tone_style')) {
      context.handle(
        _toneStyleMeta,
        toneStyle.isAcceptableOrUnknown(data['tone_style']!, _toneStyleMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Reminder map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Reminder(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      fireTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fire_time'],
      ),
      offsetDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}offset_days'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
      toneStyle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tone_style'],
      ),
    );
  }

  @override
  $RemindersTable createAlias(String alias) {
    return $RemindersTable(attachedDatabase, alias);
  }
}

class Reminder extends DataClass implements Insertable<Reminder> {
  final int id;

  /// 'period' | 'ovulation' | 'pill' | 'log_nudge' | 'self_care'
  final String type;
  final String? fireTime;
  final int offsetDays;
  final bool enabled;

  /// 'gentle' | 'motivational' | 'clinical'
  final String? toneStyle;
  const Reminder({
    required this.id,
    required this.type,
    this.fireTime,
    required this.offsetDays,
    required this.enabled,
    this.toneStyle,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || fireTime != null) {
      map['fire_time'] = Variable<String>(fireTime);
    }
    map['offset_days'] = Variable<int>(offsetDays);
    map['enabled'] = Variable<bool>(enabled);
    if (!nullToAbsent || toneStyle != null) {
      map['tone_style'] = Variable<String>(toneStyle);
    }
    return map;
  }

  RemindersCompanion toCompanion(bool nullToAbsent) {
    return RemindersCompanion(
      id: Value(id),
      type: Value(type),
      fireTime: fireTime == null && nullToAbsent
          ? const Value.absent()
          : Value(fireTime),
      offsetDays: Value(offsetDays),
      enabled: Value(enabled),
      toneStyle: toneStyle == null && nullToAbsent
          ? const Value.absent()
          : Value(toneStyle),
    );
  }

  factory Reminder.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Reminder(
      id: serializer.fromJson<int>(json['id']),
      type: serializer.fromJson<String>(json['type']),
      fireTime: serializer.fromJson<String?>(json['fireTime']),
      offsetDays: serializer.fromJson<int>(json['offsetDays']),
      enabled: serializer.fromJson<bool>(json['enabled']),
      toneStyle: serializer.fromJson<String?>(json['toneStyle']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'type': serializer.toJson<String>(type),
      'fireTime': serializer.toJson<String?>(fireTime),
      'offsetDays': serializer.toJson<int>(offsetDays),
      'enabled': serializer.toJson<bool>(enabled),
      'toneStyle': serializer.toJson<String?>(toneStyle),
    };
  }

  Reminder copyWith({
    int? id,
    String? type,
    Value<String?> fireTime = const Value.absent(),
    int? offsetDays,
    bool? enabled,
    Value<String?> toneStyle = const Value.absent(),
  }) => Reminder(
    id: id ?? this.id,
    type: type ?? this.type,
    fireTime: fireTime.present ? fireTime.value : this.fireTime,
    offsetDays: offsetDays ?? this.offsetDays,
    enabled: enabled ?? this.enabled,
    toneStyle: toneStyle.present ? toneStyle.value : this.toneStyle,
  );
  Reminder copyWithCompanion(RemindersCompanion data) {
    return Reminder(
      id: data.id.present ? data.id.value : this.id,
      type: data.type.present ? data.type.value : this.type,
      fireTime: data.fireTime.present ? data.fireTime.value : this.fireTime,
      offsetDays: data.offsetDays.present
          ? data.offsetDays.value
          : this.offsetDays,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
      toneStyle: data.toneStyle.present ? data.toneStyle.value : this.toneStyle,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Reminder(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('fireTime: $fireTime, ')
          ..write('offsetDays: $offsetDays, ')
          ..write('enabled: $enabled, ')
          ..write('toneStyle: $toneStyle')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, type, fireTime, offsetDays, enabled, toneStyle);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Reminder &&
          other.id == this.id &&
          other.type == this.type &&
          other.fireTime == this.fireTime &&
          other.offsetDays == this.offsetDays &&
          other.enabled == this.enabled &&
          other.toneStyle == this.toneStyle);
}

class RemindersCompanion extends UpdateCompanion<Reminder> {
  final Value<int> id;
  final Value<String> type;
  final Value<String?> fireTime;
  final Value<int> offsetDays;
  final Value<bool> enabled;
  final Value<String?> toneStyle;
  const RemindersCompanion({
    this.id = const Value.absent(),
    this.type = const Value.absent(),
    this.fireTime = const Value.absent(),
    this.offsetDays = const Value.absent(),
    this.enabled = const Value.absent(),
    this.toneStyle = const Value.absent(),
  });
  RemindersCompanion.insert({
    this.id = const Value.absent(),
    required String type,
    this.fireTime = const Value.absent(),
    this.offsetDays = const Value.absent(),
    this.enabled = const Value.absent(),
    this.toneStyle = const Value.absent(),
  }) : type = Value(type);
  static Insertable<Reminder> custom({
    Expression<int>? id,
    Expression<String>? type,
    Expression<String>? fireTime,
    Expression<int>? offsetDays,
    Expression<bool>? enabled,
    Expression<String>? toneStyle,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (type != null) 'type': type,
      if (fireTime != null) 'fire_time': fireTime,
      if (offsetDays != null) 'offset_days': offsetDays,
      if (enabled != null) 'enabled': enabled,
      if (toneStyle != null) 'tone_style': toneStyle,
    });
  }

  RemindersCompanion copyWith({
    Value<int>? id,
    Value<String>? type,
    Value<String?>? fireTime,
    Value<int>? offsetDays,
    Value<bool>? enabled,
    Value<String?>? toneStyle,
  }) {
    return RemindersCompanion(
      id: id ?? this.id,
      type: type ?? this.type,
      fireTime: fireTime ?? this.fireTime,
      offsetDays: offsetDays ?? this.offsetDays,
      enabled: enabled ?? this.enabled,
      toneStyle: toneStyle ?? this.toneStyle,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (fireTime.present) {
      map['fire_time'] = Variable<String>(fireTime.value);
    }
    if (offsetDays.present) {
      map['offset_days'] = Variable<int>(offsetDays.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (toneStyle.present) {
      map['tone_style'] = Variable<String>(toneStyle.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RemindersCompanion(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('fireTime: $fireTime, ')
          ..write('offsetDays: $offsetDays, ')
          ..write('enabled: $enabled, ')
          ..write('toneStyle: $toneStyle')
          ..write(')'))
        .toString();
  }
}

class $ArticlesTable extends Articles with TableInfo<$ArticlesTable, Article> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ArticlesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _contentMeta = const VerificationMeta(
    'content',
  );
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
    'content',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tagsMeta = const VerificationMeta('tags');
  @override
  late final GeneratedColumn<String> tags = GeneratedColumn<String>(
    'tags',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _readingTimeMinutesMeta =
      const VerificationMeta('readingTimeMinutes');
  @override
  late final GeneratedColumn<int> readingTimeMinutes = GeneratedColumn<int>(
    'reading_time_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(3),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    category,
    content,
    tags,
    readingTimeMinutes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'articles';
  @override
  VerificationContext validateIntegrity(
    Insertable<Article> instance, {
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
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    }
    if (data.containsKey('tags')) {
      context.handle(
        _tagsMeta,
        tags.isAcceptableOrUnknown(data['tags']!, _tagsMeta),
      );
    }
    if (data.containsKey('reading_time_minutes')) {
      context.handle(
        _readingTimeMinutesMeta,
        readingTimeMinutes.isAcceptableOrUnknown(
          data['reading_time_minutes']!,
          _readingTimeMinutesMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Article map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Article(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      ),
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      ),
      tags: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tags'],
      ),
      readingTimeMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reading_time_minutes'],
      )!,
    );
  }

  @override
  $ArticlesTable createAlias(String alias) {
    return $ArticlesTable(attachedDatabase, alias);
  }
}

class Article extends DataClass implements Insertable<Article> {
  final int id;
  final String title;

  /// 'cycle_basics' | 'pcos' | 'endometriosis' | 'contraception' | 'myths'
  final String? category;
  final String? content;
  final String? tags;
  final int readingTimeMinutes;
  const Article({
    required this.id,
    required this.title,
    this.category,
    this.content,
    this.tags,
    required this.readingTimeMinutes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || category != null) {
      map['category'] = Variable<String>(category);
    }
    if (!nullToAbsent || content != null) {
      map['content'] = Variable<String>(content);
    }
    if (!nullToAbsent || tags != null) {
      map['tags'] = Variable<String>(tags);
    }
    map['reading_time_minutes'] = Variable<int>(readingTimeMinutes);
    return map;
  }

  ArticlesCompanion toCompanion(bool nullToAbsent) {
    return ArticlesCompanion(
      id: Value(id),
      title: Value(title),
      category: category == null && nullToAbsent
          ? const Value.absent()
          : Value(category),
      content: content == null && nullToAbsent
          ? const Value.absent()
          : Value(content),
      tags: tags == null && nullToAbsent ? const Value.absent() : Value(tags),
      readingTimeMinutes: Value(readingTimeMinutes),
    );
  }

  factory Article.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Article(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      category: serializer.fromJson<String?>(json['category']),
      content: serializer.fromJson<String?>(json['content']),
      tags: serializer.fromJson<String?>(json['tags']),
      readingTimeMinutes: serializer.fromJson<int>(json['readingTimeMinutes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'category': serializer.toJson<String?>(category),
      'content': serializer.toJson<String?>(content),
      'tags': serializer.toJson<String?>(tags),
      'readingTimeMinutes': serializer.toJson<int>(readingTimeMinutes),
    };
  }

  Article copyWith({
    int? id,
    String? title,
    Value<String?> category = const Value.absent(),
    Value<String?> content = const Value.absent(),
    Value<String?> tags = const Value.absent(),
    int? readingTimeMinutes,
  }) => Article(
    id: id ?? this.id,
    title: title ?? this.title,
    category: category.present ? category.value : this.category,
    content: content.present ? content.value : this.content,
    tags: tags.present ? tags.value : this.tags,
    readingTimeMinutes: readingTimeMinutes ?? this.readingTimeMinutes,
  );
  Article copyWithCompanion(ArticlesCompanion data) {
    return Article(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      category: data.category.present ? data.category.value : this.category,
      content: data.content.present ? data.content.value : this.content,
      tags: data.tags.present ? data.tags.value : this.tags,
      readingTimeMinutes: data.readingTimeMinutes.present
          ? data.readingTimeMinutes.value
          : this.readingTimeMinutes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Article(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('content: $content, ')
          ..write('tags: $tags, ')
          ..write('readingTimeMinutes: $readingTimeMinutes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, title, category, content, tags, readingTimeMinutes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Article &&
          other.id == this.id &&
          other.title == this.title &&
          other.category == this.category &&
          other.content == this.content &&
          other.tags == this.tags &&
          other.readingTimeMinutes == this.readingTimeMinutes);
}

class ArticlesCompanion extends UpdateCompanion<Article> {
  final Value<int> id;
  final Value<String> title;
  final Value<String?> category;
  final Value<String?> content;
  final Value<String?> tags;
  final Value<int> readingTimeMinutes;
  const ArticlesCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.category = const Value.absent(),
    this.content = const Value.absent(),
    this.tags = const Value.absent(),
    this.readingTimeMinutes = const Value.absent(),
  });
  ArticlesCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    this.category = const Value.absent(),
    this.content = const Value.absent(),
    this.tags = const Value.absent(),
    this.readingTimeMinutes = const Value.absent(),
  }) : title = Value(title);
  static Insertable<Article> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? category,
    Expression<String>? content,
    Expression<String>? tags,
    Expression<int>? readingTimeMinutes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (category != null) 'category': category,
      if (content != null) 'content': content,
      if (tags != null) 'tags': tags,
      if (readingTimeMinutes != null)
        'reading_time_minutes': readingTimeMinutes,
    });
  }

  ArticlesCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<String?>? category,
    Value<String?>? content,
    Value<String?>? tags,
    Value<int>? readingTimeMinutes,
  }) {
    return ArticlesCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      content: content ?? this.content,
      tags: tags ?? this.tags,
      readingTimeMinutes: readingTimeMinutes ?? this.readingTimeMinutes,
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
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (tags.present) {
      map['tags'] = Variable<String>(tags.value);
    }
    if (readingTimeMinutes.present) {
      map['reading_time_minutes'] = Variable<int>(readingTimeMinutes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ArticlesCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('content: $content, ')
          ..write('tags: $tags, ')
          ..write('readingTimeMinutes: $readingTimeMinutes')
          ..write(')'))
        .toString();
  }
}

class $BookmarksTable extends Bookmarks
    with TableInfo<$BookmarksTable, Bookmark> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BookmarksTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _articleIdMeta = const VerificationMeta(
    'articleId',
  );
  @override
  late final GeneratedColumn<int> articleId = GeneratedColumn<int>(
    'article_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES articles (id)',
    ),
  );
  static const VerificationMeta _savedAtMeta = const VerificationMeta(
    'savedAt',
  );
  @override
  late final GeneratedColumn<DateTime> savedAt = GeneratedColumn<DateTime>(
    'saved_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [id, articleId, savedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'bookmarks';
  @override
  VerificationContext validateIntegrity(
    Insertable<Bookmark> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('article_id')) {
      context.handle(
        _articleIdMeta,
        articleId.isAcceptableOrUnknown(data['article_id']!, _articleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_articleIdMeta);
    }
    if (data.containsKey('saved_at')) {
      context.handle(
        _savedAtMeta,
        savedAt.isAcceptableOrUnknown(data['saved_at']!, _savedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Bookmark map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Bookmark(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      articleId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}article_id'],
      )!,
      savedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}saved_at'],
      )!,
    );
  }

  @override
  $BookmarksTable createAlias(String alias) {
    return $BookmarksTable(attachedDatabase, alias);
  }
}

class Bookmark extends DataClass implements Insertable<Bookmark> {
  final int id;
  final int articleId;
  final DateTime savedAt;
  const Bookmark({
    required this.id,
    required this.articleId,
    required this.savedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['article_id'] = Variable<int>(articleId);
    map['saved_at'] = Variable<DateTime>(savedAt);
    return map;
  }

  BookmarksCompanion toCompanion(bool nullToAbsent) {
    return BookmarksCompanion(
      id: Value(id),
      articleId: Value(articleId),
      savedAt: Value(savedAt),
    );
  }

  factory Bookmark.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Bookmark(
      id: serializer.fromJson<int>(json['id']),
      articleId: serializer.fromJson<int>(json['articleId']),
      savedAt: serializer.fromJson<DateTime>(json['savedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'articleId': serializer.toJson<int>(articleId),
      'savedAt': serializer.toJson<DateTime>(savedAt),
    };
  }

  Bookmark copyWith({int? id, int? articleId, DateTime? savedAt}) => Bookmark(
    id: id ?? this.id,
    articleId: articleId ?? this.articleId,
    savedAt: savedAt ?? this.savedAt,
  );
  Bookmark copyWithCompanion(BookmarksCompanion data) {
    return Bookmark(
      id: data.id.present ? data.id.value : this.id,
      articleId: data.articleId.present ? data.articleId.value : this.articleId,
      savedAt: data.savedAt.present ? data.savedAt.value : this.savedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Bookmark(')
          ..write('id: $id, ')
          ..write('articleId: $articleId, ')
          ..write('savedAt: $savedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, articleId, savedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Bookmark &&
          other.id == this.id &&
          other.articleId == this.articleId &&
          other.savedAt == this.savedAt);
}

class BookmarksCompanion extends UpdateCompanion<Bookmark> {
  final Value<int> id;
  final Value<int> articleId;
  final Value<DateTime> savedAt;
  const BookmarksCompanion({
    this.id = const Value.absent(),
    this.articleId = const Value.absent(),
    this.savedAt = const Value.absent(),
  });
  BookmarksCompanion.insert({
    this.id = const Value.absent(),
    required int articleId,
    this.savedAt = const Value.absent(),
  }) : articleId = Value(articleId);
  static Insertable<Bookmark> custom({
    Expression<int>? id,
    Expression<int>? articleId,
    Expression<DateTime>? savedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (articleId != null) 'article_id': articleId,
      if (savedAt != null) 'saved_at': savedAt,
    });
  }

  BookmarksCompanion copyWith({
    Value<int>? id,
    Value<int>? articleId,
    Value<DateTime>? savedAt,
  }) {
    return BookmarksCompanion(
      id: id ?? this.id,
      articleId: articleId ?? this.articleId,
      savedAt: savedAt ?? this.savedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (articleId.present) {
      map['article_id'] = Variable<int>(articleId.value);
    }
    if (savedAt.present) {
      map['saved_at'] = Variable<DateTime>(savedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BookmarksCompanion(')
          ..write('id: $id, ')
          ..write('articleId: $articleId, ')
          ..write('savedAt: $savedAt')
          ..write(')'))
        .toString();
  }
}

class $SettingsTable extends Settings with TableInfo<$SettingsTable, Setting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pinHashMeta = const VerificationMeta(
    'pinHash',
  );
  @override
  late final GeneratedColumn<String> pinHash = GeneratedColumn<String>(
    'pin_hash',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _biometricEnabledMeta = const VerificationMeta(
    'biometricEnabled',
  );
  @override
  late final GeneratedColumn<bool> biometricEnabled = GeneratedColumn<bool>(
    'biometric_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("biometric_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _themeMeta = const VerificationMeta('theme');
  @override
  late final GeneratedColumn<String> theme = GeneratedColumn<String>(
    'theme',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('system'),
  );
  static const VerificationMeta _lockTimeoutMinutesMeta =
      const VerificationMeta('lockTimeoutMinutes');
  @override
  late final GeneratedColumn<int> lockTimeoutMinutes = GeneratedColumn<int>(
    'lock_timeout_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(5),
  );
  static const VerificationMeta _trackingModeMeta = const VerificationMeta(
    'trackingMode',
  );
  @override
  late final GeneratedColumn<String> trackingMode = GeneratedColumn<String>(
    'tracking_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('just_tracking'),
  );
  static const VerificationMeta _unitWeightMeta = const VerificationMeta(
    'unitWeight',
  );
  @override
  late final GeneratedColumn<String> unitWeight = GeneratedColumn<String>(
    'unit_weight',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('kg'),
  );
  static const VerificationMeta _unitTemperatureMeta = const VerificationMeta(
    'unitTemperature',
  );
  @override
  late final GeneratedColumn<String> unitTemperature = GeneratedColumn<String>(
    'unit_temperature',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('celsius'),
  );
  static const VerificationMeta _unitHeightMeta = const VerificationMeta(
    'unitHeight',
  );
  @override
  late final GeneratedColumn<String> unitHeight = GeneratedColumn<String>(
    'unit_height',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('cm'),
  );
  static const VerificationMeta _waterUnitMeta = const VerificationMeta(
    'waterUnit',
  );
  @override
  late final GeneratedColumn<String> waterUnit = GeneratedColumn<String>(
    'water_unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('glasses'),
  );
  static const VerificationMeta _hideInRecentsMeta = const VerificationMeta(
    'hideInRecents',
  );
  @override
  late final GeneratedColumn<bool> hideInRecents = GeneratedColumn<bool>(
    'hide_in_recents',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("hide_in_recents" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _firstDayOfWeekMeta = const VerificationMeta(
    'firstDayOfWeek',
  );
  @override
  late final GeneratedColumn<int> firstDayOfWeek = GeneratedColumn<int>(
    'first_day_of_week',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _lastActivityDateMeta = const VerificationMeta(
    'lastActivityDate',
  );
  @override
  late final GeneratedColumn<DateTime> lastActivityDate =
      GeneratedColumn<DateTime>(
        'last_activity_date',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    pinHash,
    biometricEnabled,
    theme,
    lockTimeoutMinutes,
    trackingMode,
    unitWeight,
    unitTemperature,
    unitHeight,
    waterUnit,
    hideInRecents,
    firstDayOfWeek,
    lastActivityDate,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<Setting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('pin_hash')) {
      context.handle(
        _pinHashMeta,
        pinHash.isAcceptableOrUnknown(data['pin_hash']!, _pinHashMeta),
      );
    }
    if (data.containsKey('biometric_enabled')) {
      context.handle(
        _biometricEnabledMeta,
        biometricEnabled.isAcceptableOrUnknown(
          data['biometric_enabled']!,
          _biometricEnabledMeta,
        ),
      );
    }
    if (data.containsKey('theme')) {
      context.handle(
        _themeMeta,
        theme.isAcceptableOrUnknown(data['theme']!, _themeMeta),
      );
    }
    if (data.containsKey('lock_timeout_minutes')) {
      context.handle(
        _lockTimeoutMinutesMeta,
        lockTimeoutMinutes.isAcceptableOrUnknown(
          data['lock_timeout_minutes']!,
          _lockTimeoutMinutesMeta,
        ),
      );
    }
    if (data.containsKey('tracking_mode')) {
      context.handle(
        _trackingModeMeta,
        trackingMode.isAcceptableOrUnknown(
          data['tracking_mode']!,
          _trackingModeMeta,
        ),
      );
    }
    if (data.containsKey('unit_weight')) {
      context.handle(
        _unitWeightMeta,
        unitWeight.isAcceptableOrUnknown(data['unit_weight']!, _unitWeightMeta),
      );
    }
    if (data.containsKey('unit_temperature')) {
      context.handle(
        _unitTemperatureMeta,
        unitTemperature.isAcceptableOrUnknown(
          data['unit_temperature']!,
          _unitTemperatureMeta,
        ),
      );
    }
    if (data.containsKey('unit_height')) {
      context.handle(
        _unitHeightMeta,
        unitHeight.isAcceptableOrUnknown(data['unit_height']!, _unitHeightMeta),
      );
    }
    if (data.containsKey('water_unit')) {
      context.handle(
        _waterUnitMeta,
        waterUnit.isAcceptableOrUnknown(data['water_unit']!, _waterUnitMeta),
      );
    }
    if (data.containsKey('hide_in_recents')) {
      context.handle(
        _hideInRecentsMeta,
        hideInRecents.isAcceptableOrUnknown(
          data['hide_in_recents']!,
          _hideInRecentsMeta,
        ),
      );
    }
    if (data.containsKey('first_day_of_week')) {
      context.handle(
        _firstDayOfWeekMeta,
        firstDayOfWeek.isAcceptableOrUnknown(
          data['first_day_of_week']!,
          _firstDayOfWeekMeta,
        ),
      );
    }
    if (data.containsKey('last_activity_date')) {
      context.handle(
        _lastActivityDateMeta,
        lastActivityDate.isAcceptableOrUnknown(
          data['last_activity_date']!,
          _lastActivityDateMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Setting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Setting(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      pinHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pin_hash'],
      ),
      biometricEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}biometric_enabled'],
      )!,
      theme: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme'],
      )!,
      lockTimeoutMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lock_timeout_minutes'],
      )!,
      trackingMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tracking_mode'],
      )!,
      unitWeight: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit_weight'],
      )!,
      unitTemperature: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit_temperature'],
      )!,
      unitHeight: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit_height'],
      )!,
      waterUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}water_unit'],
      )!,
      hideInRecents: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}hide_in_recents'],
      )!,
      firstDayOfWeek: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}first_day_of_week'],
      )!,
      lastActivityDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_activity_date'],
      ),
    );
  }

  @override
  $SettingsTable createAlias(String alias) {
    return $SettingsTable(attachedDatabase, alias);
  }
}

class Setting extends DataClass implements Insertable<Setting> {
  final int id;
  final String? pinHash;
  final bool biometricEnabled;

  /// 'light' | 'dark' | 'system'
  final String theme;
  final int lockTimeoutMinutes;

  /// 'just_tracking' | 'trying_to_conceive' | 'avoid_pregnancy'
  final String trackingMode;

  /// 'kg' | 'lbs'
  final String unitWeight;

  /// 'celsius' | 'fahrenheit'
  final String unitTemperature;

  /// 'cm' | 'ft'
  final String unitHeight;

  /// 'glasses' | 'ml' | 'oz'
  final String waterUnit;
  final bool hideInRecents;
  final int firstDayOfWeek;
  final DateTime? lastActivityDate;
  const Setting({
    required this.id,
    this.pinHash,
    required this.biometricEnabled,
    required this.theme,
    required this.lockTimeoutMinutes,
    required this.trackingMode,
    required this.unitWeight,
    required this.unitTemperature,
    required this.unitHeight,
    required this.waterUnit,
    required this.hideInRecents,
    required this.firstDayOfWeek,
    this.lastActivityDate,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || pinHash != null) {
      map['pin_hash'] = Variable<String>(pinHash);
    }
    map['biometric_enabled'] = Variable<bool>(biometricEnabled);
    map['theme'] = Variable<String>(theme);
    map['lock_timeout_minutes'] = Variable<int>(lockTimeoutMinutes);
    map['tracking_mode'] = Variable<String>(trackingMode);
    map['unit_weight'] = Variable<String>(unitWeight);
    map['unit_temperature'] = Variable<String>(unitTemperature);
    map['unit_height'] = Variable<String>(unitHeight);
    map['water_unit'] = Variable<String>(waterUnit);
    map['hide_in_recents'] = Variable<bool>(hideInRecents);
    map['first_day_of_week'] = Variable<int>(firstDayOfWeek);
    if (!nullToAbsent || lastActivityDate != null) {
      map['last_activity_date'] = Variable<DateTime>(lastActivityDate);
    }
    return map;
  }

  SettingsCompanion toCompanion(bool nullToAbsent) {
    return SettingsCompanion(
      id: Value(id),
      pinHash: pinHash == null && nullToAbsent
          ? const Value.absent()
          : Value(pinHash),
      biometricEnabled: Value(biometricEnabled),
      theme: Value(theme),
      lockTimeoutMinutes: Value(lockTimeoutMinutes),
      trackingMode: Value(trackingMode),
      unitWeight: Value(unitWeight),
      unitTemperature: Value(unitTemperature),
      unitHeight: Value(unitHeight),
      waterUnit: Value(waterUnit),
      hideInRecents: Value(hideInRecents),
      firstDayOfWeek: Value(firstDayOfWeek),
      lastActivityDate: lastActivityDate == null && nullToAbsent
          ? const Value.absent()
          : Value(lastActivityDate),
    );
  }

  factory Setting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Setting(
      id: serializer.fromJson<int>(json['id']),
      pinHash: serializer.fromJson<String?>(json['pinHash']),
      biometricEnabled: serializer.fromJson<bool>(json['biometricEnabled']),
      theme: serializer.fromJson<String>(json['theme']),
      lockTimeoutMinutes: serializer.fromJson<int>(json['lockTimeoutMinutes']),
      trackingMode: serializer.fromJson<String>(json['trackingMode']),
      unitWeight: serializer.fromJson<String>(json['unitWeight']),
      unitTemperature: serializer.fromJson<String>(json['unitTemperature']),
      unitHeight: serializer.fromJson<String>(json['unitHeight']),
      waterUnit: serializer.fromJson<String>(json['waterUnit']),
      hideInRecents: serializer.fromJson<bool>(json['hideInRecents']),
      firstDayOfWeek: serializer.fromJson<int>(json['firstDayOfWeek']),
      lastActivityDate: serializer.fromJson<DateTime?>(
        json['lastActivityDate'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'pinHash': serializer.toJson<String?>(pinHash),
      'biometricEnabled': serializer.toJson<bool>(biometricEnabled),
      'theme': serializer.toJson<String>(theme),
      'lockTimeoutMinutes': serializer.toJson<int>(lockTimeoutMinutes),
      'trackingMode': serializer.toJson<String>(trackingMode),
      'unitWeight': serializer.toJson<String>(unitWeight),
      'unitTemperature': serializer.toJson<String>(unitTemperature),
      'unitHeight': serializer.toJson<String>(unitHeight),
      'waterUnit': serializer.toJson<String>(waterUnit),
      'hideInRecents': serializer.toJson<bool>(hideInRecents),
      'firstDayOfWeek': serializer.toJson<int>(firstDayOfWeek),
      'lastActivityDate': serializer.toJson<DateTime?>(lastActivityDate),
    };
  }

  Setting copyWith({
    int? id,
    Value<String?> pinHash = const Value.absent(),
    bool? biometricEnabled,
    String? theme,
    int? lockTimeoutMinutes,
    String? trackingMode,
    String? unitWeight,
    String? unitTemperature,
    String? unitHeight,
    String? waterUnit,
    bool? hideInRecents,
    int? firstDayOfWeek,
    Value<DateTime?> lastActivityDate = const Value.absent(),
  }) => Setting(
    id: id ?? this.id,
    pinHash: pinHash.present ? pinHash.value : this.pinHash,
    biometricEnabled: biometricEnabled ?? this.biometricEnabled,
    theme: theme ?? this.theme,
    lockTimeoutMinutes: lockTimeoutMinutes ?? this.lockTimeoutMinutes,
    trackingMode: trackingMode ?? this.trackingMode,
    unitWeight: unitWeight ?? this.unitWeight,
    unitTemperature: unitTemperature ?? this.unitTemperature,
    unitHeight: unitHeight ?? this.unitHeight,
    waterUnit: waterUnit ?? this.waterUnit,
    hideInRecents: hideInRecents ?? this.hideInRecents,
    firstDayOfWeek: firstDayOfWeek ?? this.firstDayOfWeek,
    lastActivityDate: lastActivityDate.present
        ? lastActivityDate.value
        : this.lastActivityDate,
  );
  Setting copyWithCompanion(SettingsCompanion data) {
    return Setting(
      id: data.id.present ? data.id.value : this.id,
      pinHash: data.pinHash.present ? data.pinHash.value : this.pinHash,
      biometricEnabled: data.biometricEnabled.present
          ? data.biometricEnabled.value
          : this.biometricEnabled,
      theme: data.theme.present ? data.theme.value : this.theme,
      lockTimeoutMinutes: data.lockTimeoutMinutes.present
          ? data.lockTimeoutMinutes.value
          : this.lockTimeoutMinutes,
      trackingMode: data.trackingMode.present
          ? data.trackingMode.value
          : this.trackingMode,
      unitWeight: data.unitWeight.present
          ? data.unitWeight.value
          : this.unitWeight,
      unitTemperature: data.unitTemperature.present
          ? data.unitTemperature.value
          : this.unitTemperature,
      unitHeight: data.unitHeight.present
          ? data.unitHeight.value
          : this.unitHeight,
      waterUnit: data.waterUnit.present ? data.waterUnit.value : this.waterUnit,
      hideInRecents: data.hideInRecents.present
          ? data.hideInRecents.value
          : this.hideInRecents,
      firstDayOfWeek: data.firstDayOfWeek.present
          ? data.firstDayOfWeek.value
          : this.firstDayOfWeek,
      lastActivityDate: data.lastActivityDate.present
          ? data.lastActivityDate.value
          : this.lastActivityDate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Setting(')
          ..write('id: $id, ')
          ..write('pinHash: $pinHash, ')
          ..write('biometricEnabled: $biometricEnabled, ')
          ..write('theme: $theme, ')
          ..write('lockTimeoutMinutes: $lockTimeoutMinutes, ')
          ..write('trackingMode: $trackingMode, ')
          ..write('unitWeight: $unitWeight, ')
          ..write('unitTemperature: $unitTemperature, ')
          ..write('unitHeight: $unitHeight, ')
          ..write('waterUnit: $waterUnit, ')
          ..write('hideInRecents: $hideInRecents, ')
          ..write('firstDayOfWeek: $firstDayOfWeek, ')
          ..write('lastActivityDate: $lastActivityDate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    pinHash,
    biometricEnabled,
    theme,
    lockTimeoutMinutes,
    trackingMode,
    unitWeight,
    unitTemperature,
    unitHeight,
    waterUnit,
    hideInRecents,
    firstDayOfWeek,
    lastActivityDate,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Setting &&
          other.id == this.id &&
          other.pinHash == this.pinHash &&
          other.biometricEnabled == this.biometricEnabled &&
          other.theme == this.theme &&
          other.lockTimeoutMinutes == this.lockTimeoutMinutes &&
          other.trackingMode == this.trackingMode &&
          other.unitWeight == this.unitWeight &&
          other.unitTemperature == this.unitTemperature &&
          other.unitHeight == this.unitHeight &&
          other.waterUnit == this.waterUnit &&
          other.hideInRecents == this.hideInRecents &&
          other.firstDayOfWeek == this.firstDayOfWeek &&
          other.lastActivityDate == this.lastActivityDate);
}

class SettingsCompanion extends UpdateCompanion<Setting> {
  final Value<int> id;
  final Value<String?> pinHash;
  final Value<bool> biometricEnabled;
  final Value<String> theme;
  final Value<int> lockTimeoutMinutes;
  final Value<String> trackingMode;
  final Value<String> unitWeight;
  final Value<String> unitTemperature;
  final Value<String> unitHeight;
  final Value<String> waterUnit;
  final Value<bool> hideInRecents;
  final Value<int> firstDayOfWeek;
  final Value<DateTime?> lastActivityDate;
  const SettingsCompanion({
    this.id = const Value.absent(),
    this.pinHash = const Value.absent(),
    this.biometricEnabled = const Value.absent(),
    this.theme = const Value.absent(),
    this.lockTimeoutMinutes = const Value.absent(),
    this.trackingMode = const Value.absent(),
    this.unitWeight = const Value.absent(),
    this.unitTemperature = const Value.absent(),
    this.unitHeight = const Value.absent(),
    this.waterUnit = const Value.absent(),
    this.hideInRecents = const Value.absent(),
    this.firstDayOfWeek = const Value.absent(),
    this.lastActivityDate = const Value.absent(),
  });
  SettingsCompanion.insert({
    this.id = const Value.absent(),
    this.pinHash = const Value.absent(),
    this.biometricEnabled = const Value.absent(),
    this.theme = const Value.absent(),
    this.lockTimeoutMinutes = const Value.absent(),
    this.trackingMode = const Value.absent(),
    this.unitWeight = const Value.absent(),
    this.unitTemperature = const Value.absent(),
    this.unitHeight = const Value.absent(),
    this.waterUnit = const Value.absent(),
    this.hideInRecents = const Value.absent(),
    this.firstDayOfWeek = const Value.absent(),
    this.lastActivityDate = const Value.absent(),
  });
  static Insertable<Setting> custom({
    Expression<int>? id,
    Expression<String>? pinHash,
    Expression<bool>? biometricEnabled,
    Expression<String>? theme,
    Expression<int>? lockTimeoutMinutes,
    Expression<String>? trackingMode,
    Expression<String>? unitWeight,
    Expression<String>? unitTemperature,
    Expression<String>? unitHeight,
    Expression<String>? waterUnit,
    Expression<bool>? hideInRecents,
    Expression<int>? firstDayOfWeek,
    Expression<DateTime>? lastActivityDate,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (pinHash != null) 'pin_hash': pinHash,
      if (biometricEnabled != null) 'biometric_enabled': biometricEnabled,
      if (theme != null) 'theme': theme,
      if (lockTimeoutMinutes != null)
        'lock_timeout_minutes': lockTimeoutMinutes,
      if (trackingMode != null) 'tracking_mode': trackingMode,
      if (unitWeight != null) 'unit_weight': unitWeight,
      if (unitTemperature != null) 'unit_temperature': unitTemperature,
      if (unitHeight != null) 'unit_height': unitHeight,
      if (waterUnit != null) 'water_unit': waterUnit,
      if (hideInRecents != null) 'hide_in_recents': hideInRecents,
      if (firstDayOfWeek != null) 'first_day_of_week': firstDayOfWeek,
      if (lastActivityDate != null) 'last_activity_date': lastActivityDate,
    });
  }

  SettingsCompanion copyWith({
    Value<int>? id,
    Value<String?>? pinHash,
    Value<bool>? biometricEnabled,
    Value<String>? theme,
    Value<int>? lockTimeoutMinutes,
    Value<String>? trackingMode,
    Value<String>? unitWeight,
    Value<String>? unitTemperature,
    Value<String>? unitHeight,
    Value<String>? waterUnit,
    Value<bool>? hideInRecents,
    Value<int>? firstDayOfWeek,
    Value<DateTime?>? lastActivityDate,
  }) {
    return SettingsCompanion(
      id: id ?? this.id,
      pinHash: pinHash ?? this.pinHash,
      biometricEnabled: biometricEnabled ?? this.biometricEnabled,
      theme: theme ?? this.theme,
      lockTimeoutMinutes: lockTimeoutMinutes ?? this.lockTimeoutMinutes,
      trackingMode: trackingMode ?? this.trackingMode,
      unitWeight: unitWeight ?? this.unitWeight,
      unitTemperature: unitTemperature ?? this.unitTemperature,
      unitHeight: unitHeight ?? this.unitHeight,
      waterUnit: waterUnit ?? this.waterUnit,
      hideInRecents: hideInRecents ?? this.hideInRecents,
      firstDayOfWeek: firstDayOfWeek ?? this.firstDayOfWeek,
      lastActivityDate: lastActivityDate ?? this.lastActivityDate,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (pinHash.present) {
      map['pin_hash'] = Variable<String>(pinHash.value);
    }
    if (biometricEnabled.present) {
      map['biometric_enabled'] = Variable<bool>(biometricEnabled.value);
    }
    if (theme.present) {
      map['theme'] = Variable<String>(theme.value);
    }
    if (lockTimeoutMinutes.present) {
      map['lock_timeout_minutes'] = Variable<int>(lockTimeoutMinutes.value);
    }
    if (trackingMode.present) {
      map['tracking_mode'] = Variable<String>(trackingMode.value);
    }
    if (unitWeight.present) {
      map['unit_weight'] = Variable<String>(unitWeight.value);
    }
    if (unitTemperature.present) {
      map['unit_temperature'] = Variable<String>(unitTemperature.value);
    }
    if (unitHeight.present) {
      map['unit_height'] = Variable<String>(unitHeight.value);
    }
    if (waterUnit.present) {
      map['water_unit'] = Variable<String>(waterUnit.value);
    }
    if (hideInRecents.present) {
      map['hide_in_recents'] = Variable<bool>(hideInRecents.value);
    }
    if (firstDayOfWeek.present) {
      map['first_day_of_week'] = Variable<int>(firstDayOfWeek.value);
    }
    if (lastActivityDate.present) {
      map['last_activity_date'] = Variable<DateTime>(lastActivityDate.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SettingsCompanion(')
          ..write('id: $id, ')
          ..write('pinHash: $pinHash, ')
          ..write('biometricEnabled: $biometricEnabled, ')
          ..write('theme: $theme, ')
          ..write('lockTimeoutMinutes: $lockTimeoutMinutes, ')
          ..write('trackingMode: $trackingMode, ')
          ..write('unitWeight: $unitWeight, ')
          ..write('unitTemperature: $unitTemperature, ')
          ..write('unitHeight: $unitHeight, ')
          ..write('waterUnit: $waterUnit, ')
          ..write('hideInRecents: $hideInRecents, ')
          ..write('firstDayOfWeek: $firstDayOfWeek, ')
          ..write('lastActivityDate: $lastActivityDate')
          ..write(')'))
        .toString();
  }
}

class $UserProfilesTable extends UserProfiles
    with TableInfo<$UserProfilesTable, UserProfile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dateOfBirthMeta = const VerificationMeta(
    'dateOfBirth',
  );
  @override
  late final GeneratedColumn<DateTime> dateOfBirth = GeneratedColumn<DateTime>(
    'date_of_birth',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _averageCycleLengthManualMeta =
      const VerificationMeta('averageCycleLengthManual');
  @override
  late final GeneratedColumn<int> averageCycleLengthManual =
      GeneratedColumn<int>(
        'average_cycle_length_manual',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _averagePeriodLengthManualMeta =
      const VerificationMeta('averagePeriodLengthManual');
  @override
  late final GeneratedColumn<int> averagePeriodLengthManual =
      GeneratedColumn<int>(
        'average_period_length_manual',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _hasPcosMeta = const VerificationMeta(
    'hasPcos',
  );
  @override
  late final GeneratedColumn<bool> hasPcos = GeneratedColumn<bool>(
    'has_pcos',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("has_pcos" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _hasEndometriosisMeta = const VerificationMeta(
    'hasEndometriosis',
  );
  @override
  late final GeneratedColumn<bool> hasEndometriosis = GeneratedColumn<bool>(
    'has_endometriosis',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("has_endometriosis" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _hasThyroidConditionMeta =
      const VerificationMeta('hasThyroidCondition');
  @override
  late final GeneratedColumn<bool> hasThyroidCondition = GeneratedColumn<bool>(
    'has_thyroid_condition',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("has_thyroid_condition" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isOnHormonalContraceptiveMeta =
      const VerificationMeta('isOnHormonalContraceptive');
  @override
  late final GeneratedColumn<bool> isOnHormonalContraceptive =
      GeneratedColumn<bool>(
        'is_on_hormonal_contraceptive',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_on_hormonal_contraceptive" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _activityLevelMeta = const VerificationMeta(
    'activityLevel',
  );
  @override
  late final GeneratedColumn<String> activityLevel = GeneratedColumn<String>(
    'activity_level',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _trackingModeMeta = const VerificationMeta(
    'trackingMode',
  );
  @override
  late final GeneratedColumn<String> trackingMode = GeneratedColumn<String>(
    'tracking_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('just_tracking'),
  );
  static const VerificationMeta _primaryGoalsMeta = const VerificationMeta(
    'primaryGoals',
  );
  @override
  late final GeneratedColumn<String> primaryGoals = GeneratedColumn<String>(
    'primary_goals',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _onboardingCompletedAtMeta =
      const VerificationMeta('onboardingCompletedAt');
  @override
  late final GeneratedColumn<DateTime> onboardingCompletedAt =
      GeneratedColumn<DateTime>(
        'onboarding_completed_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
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
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastPeriodDateMeta = const VerificationMeta(
    'lastPeriodDate',
  );
  @override
  late final GeneratedColumn<DateTime> lastPeriodDate =
      GeneratedColumn<DateTime>(
        'last_period_date',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _lastPeriodDurationMeta =
      const VerificationMeta('lastPeriodDuration');
  @override
  late final GeneratedColumn<int> lastPeriodDuration = GeneratedColumn<int>(
    'last_period_duration',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lutealLengthMeta = const VerificationMeta(
    'lutealLength',
  );
  @override
  late final GeneratedColumn<int> lutealLength = GeneratedColumn<int>(
    'luteal_length',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(14),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    dateOfBirth,
    averageCycleLengthManual,
    averagePeriodLengthManual,
    hasPcos,
    hasEndometriosis,
    hasThyroidCondition,
    isOnHormonalContraceptive,
    activityLevel,
    trackingMode,
    primaryGoals,
    onboardingCompletedAt,
    createdAt,
    updatedAt,
    lastPeriodDate,
    lastPeriodDuration,
    lutealLength,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserProfile> instance, {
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
    }
    if (data.containsKey('date_of_birth')) {
      context.handle(
        _dateOfBirthMeta,
        dateOfBirth.isAcceptableOrUnknown(
          data['date_of_birth']!,
          _dateOfBirthMeta,
        ),
      );
    }
    if (data.containsKey('average_cycle_length_manual')) {
      context.handle(
        _averageCycleLengthManualMeta,
        averageCycleLengthManual.isAcceptableOrUnknown(
          data['average_cycle_length_manual']!,
          _averageCycleLengthManualMeta,
        ),
      );
    }
    if (data.containsKey('average_period_length_manual')) {
      context.handle(
        _averagePeriodLengthManualMeta,
        averagePeriodLengthManual.isAcceptableOrUnknown(
          data['average_period_length_manual']!,
          _averagePeriodLengthManualMeta,
        ),
      );
    }
    if (data.containsKey('has_pcos')) {
      context.handle(
        _hasPcosMeta,
        hasPcos.isAcceptableOrUnknown(data['has_pcos']!, _hasPcosMeta),
      );
    }
    if (data.containsKey('has_endometriosis')) {
      context.handle(
        _hasEndometriosisMeta,
        hasEndometriosis.isAcceptableOrUnknown(
          data['has_endometriosis']!,
          _hasEndometriosisMeta,
        ),
      );
    }
    if (data.containsKey('has_thyroid_condition')) {
      context.handle(
        _hasThyroidConditionMeta,
        hasThyroidCondition.isAcceptableOrUnknown(
          data['has_thyroid_condition']!,
          _hasThyroidConditionMeta,
        ),
      );
    }
    if (data.containsKey('is_on_hormonal_contraceptive')) {
      context.handle(
        _isOnHormonalContraceptiveMeta,
        isOnHormonalContraceptive.isAcceptableOrUnknown(
          data['is_on_hormonal_contraceptive']!,
          _isOnHormonalContraceptiveMeta,
        ),
      );
    }
    if (data.containsKey('activity_level')) {
      context.handle(
        _activityLevelMeta,
        activityLevel.isAcceptableOrUnknown(
          data['activity_level']!,
          _activityLevelMeta,
        ),
      );
    }
    if (data.containsKey('tracking_mode')) {
      context.handle(
        _trackingModeMeta,
        trackingMode.isAcceptableOrUnknown(
          data['tracking_mode']!,
          _trackingModeMeta,
        ),
      );
    }
    if (data.containsKey('primary_goals')) {
      context.handle(
        _primaryGoalsMeta,
        primaryGoals.isAcceptableOrUnknown(
          data['primary_goals']!,
          _primaryGoalsMeta,
        ),
      );
    }
    if (data.containsKey('onboarding_completed_at')) {
      context.handle(
        _onboardingCompletedAtMeta,
        onboardingCompletedAt.isAcceptableOrUnknown(
          data['onboarding_completed_at']!,
          _onboardingCompletedAtMeta,
        ),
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
    if (data.containsKey('last_period_date')) {
      context.handle(
        _lastPeriodDateMeta,
        lastPeriodDate.isAcceptableOrUnknown(
          data['last_period_date']!,
          _lastPeriodDateMeta,
        ),
      );
    }
    if (data.containsKey('last_period_duration')) {
      context.handle(
        _lastPeriodDurationMeta,
        lastPeriodDuration.isAcceptableOrUnknown(
          data['last_period_duration']!,
          _lastPeriodDurationMeta,
        ),
      );
    }
    if (data.containsKey('luteal_length')) {
      context.handle(
        _lutealLengthMeta,
        lutealLength.isAcceptableOrUnknown(
          data['luteal_length']!,
          _lutealLengthMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserProfile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserProfile(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      ),
      dateOfBirth: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_of_birth'],
      ),
      averageCycleLengthManual: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}average_cycle_length_manual'],
      ),
      averagePeriodLengthManual: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}average_period_length_manual'],
      ),
      hasPcos: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_pcos'],
      )!,
      hasEndometriosis: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_endometriosis'],
      )!,
      hasThyroidCondition: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_thyroid_condition'],
      )!,
      isOnHormonalContraceptive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_on_hormonal_contraceptive'],
      )!,
      activityLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}activity_level'],
      ),
      trackingMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tracking_mode'],
      )!,
      primaryGoals: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}primary_goals'],
      ),
      onboardingCompletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}onboarding_completed_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      lastPeriodDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_period_date'],
      ),
      lastPeriodDuration: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_period_duration'],
      ),
      lutealLength: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}luteal_length'],
      )!,
    );
  }

  @override
  $UserProfilesTable createAlias(String alias) {
    return $UserProfilesTable(attachedDatabase, alias);
  }
}

class UserProfile extends DataClass implements Insertable<UserProfile> {
  final int id;
  final String? name;
  final DateTime? dateOfBirth;
  final int? averageCycleLengthManual;
  final int? averagePeriodLengthManual;
  final bool hasPcos;
  final bool hasEndometriosis;
  final bool hasThyroidCondition;
  final bool isOnHormonalContraceptive;

  /// 'sedentary' | 'light' | 'moderate' | 'active'
  final String? activityLevel;

  /// 'just_tracking' | 'trying_to_conceive' | 'avoid_pregnancy'
  final String trackingMode;

  /// JSON array of selected goal strings
  final String? primaryGoals;
  final DateTime? onboardingCompletedAt;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final DateTime? lastPeriodDate;
  final int? lastPeriodDuration;
  final int lutealLength;
  const UserProfile({
    required this.id,
    this.name,
    this.dateOfBirth,
    this.averageCycleLengthManual,
    this.averagePeriodLengthManual,
    required this.hasPcos,
    required this.hasEndometriosis,
    required this.hasThyroidCondition,
    required this.isOnHormonalContraceptive,
    this.activityLevel,
    required this.trackingMode,
    this.primaryGoals,
    this.onboardingCompletedAt,
    required this.createdAt,
    this.updatedAt,
    this.lastPeriodDate,
    this.lastPeriodDuration,
    required this.lutealLength,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || name != null) {
      map['name'] = Variable<String>(name);
    }
    if (!nullToAbsent || dateOfBirth != null) {
      map['date_of_birth'] = Variable<DateTime>(dateOfBirth);
    }
    if (!nullToAbsent || averageCycleLengthManual != null) {
      map['average_cycle_length_manual'] = Variable<int>(
        averageCycleLengthManual,
      );
    }
    if (!nullToAbsent || averagePeriodLengthManual != null) {
      map['average_period_length_manual'] = Variable<int>(
        averagePeriodLengthManual,
      );
    }
    map['has_pcos'] = Variable<bool>(hasPcos);
    map['has_endometriosis'] = Variable<bool>(hasEndometriosis);
    map['has_thyroid_condition'] = Variable<bool>(hasThyroidCondition);
    map['is_on_hormonal_contraceptive'] = Variable<bool>(
      isOnHormonalContraceptive,
    );
    if (!nullToAbsent || activityLevel != null) {
      map['activity_level'] = Variable<String>(activityLevel);
    }
    map['tracking_mode'] = Variable<String>(trackingMode);
    if (!nullToAbsent || primaryGoals != null) {
      map['primary_goals'] = Variable<String>(primaryGoals);
    }
    if (!nullToAbsent || onboardingCompletedAt != null) {
      map['onboarding_completed_at'] = Variable<DateTime>(
        onboardingCompletedAt,
      );
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    if (!nullToAbsent || lastPeriodDate != null) {
      map['last_period_date'] = Variable<DateTime>(lastPeriodDate);
    }
    if (!nullToAbsent || lastPeriodDuration != null) {
      map['last_period_duration'] = Variable<int>(lastPeriodDuration);
    }
    map['luteal_length'] = Variable<int>(lutealLength);
    return map;
  }

  UserProfilesCompanion toCompanion(bool nullToAbsent) {
    return UserProfilesCompanion(
      id: Value(id),
      name: name == null && nullToAbsent ? const Value.absent() : Value(name),
      dateOfBirth: dateOfBirth == null && nullToAbsent
          ? const Value.absent()
          : Value(dateOfBirth),
      averageCycleLengthManual: averageCycleLengthManual == null && nullToAbsent
          ? const Value.absent()
          : Value(averageCycleLengthManual),
      averagePeriodLengthManual:
          averagePeriodLengthManual == null && nullToAbsent
          ? const Value.absent()
          : Value(averagePeriodLengthManual),
      hasPcos: Value(hasPcos),
      hasEndometriosis: Value(hasEndometriosis),
      hasThyroidCondition: Value(hasThyroidCondition),
      isOnHormonalContraceptive: Value(isOnHormonalContraceptive),
      activityLevel: activityLevel == null && nullToAbsent
          ? const Value.absent()
          : Value(activityLevel),
      trackingMode: Value(trackingMode),
      primaryGoals: primaryGoals == null && nullToAbsent
          ? const Value.absent()
          : Value(primaryGoals),
      onboardingCompletedAt: onboardingCompletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(onboardingCompletedAt),
      createdAt: Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      lastPeriodDate: lastPeriodDate == null && nullToAbsent
          ? const Value.absent()
          : Value(lastPeriodDate),
      lastPeriodDuration: lastPeriodDuration == null && nullToAbsent
          ? const Value.absent()
          : Value(lastPeriodDuration),
      lutealLength: Value(lutealLength),
    );
  }

  factory UserProfile.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserProfile(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String?>(json['name']),
      dateOfBirth: serializer.fromJson<DateTime?>(json['dateOfBirth']),
      averageCycleLengthManual: serializer.fromJson<int?>(
        json['averageCycleLengthManual'],
      ),
      averagePeriodLengthManual: serializer.fromJson<int?>(
        json['averagePeriodLengthManual'],
      ),
      hasPcos: serializer.fromJson<bool>(json['hasPcos']),
      hasEndometriosis: serializer.fromJson<bool>(json['hasEndometriosis']),
      hasThyroidCondition: serializer.fromJson<bool>(
        json['hasThyroidCondition'],
      ),
      isOnHormonalContraceptive: serializer.fromJson<bool>(
        json['isOnHormonalContraceptive'],
      ),
      activityLevel: serializer.fromJson<String?>(json['activityLevel']),
      trackingMode: serializer.fromJson<String>(json['trackingMode']),
      primaryGoals: serializer.fromJson<String?>(json['primaryGoals']),
      onboardingCompletedAt: serializer.fromJson<DateTime?>(
        json['onboardingCompletedAt'],
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      lastPeriodDate: serializer.fromJson<DateTime?>(json['lastPeriodDate']),
      lastPeriodDuration: serializer.fromJson<int?>(json['lastPeriodDuration']),
      lutealLength: serializer.fromJson<int>(json['lutealLength']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String?>(name),
      'dateOfBirth': serializer.toJson<DateTime?>(dateOfBirth),
      'averageCycleLengthManual': serializer.toJson<int?>(
        averageCycleLengthManual,
      ),
      'averagePeriodLengthManual': serializer.toJson<int?>(
        averagePeriodLengthManual,
      ),
      'hasPcos': serializer.toJson<bool>(hasPcos),
      'hasEndometriosis': serializer.toJson<bool>(hasEndometriosis),
      'hasThyroidCondition': serializer.toJson<bool>(hasThyroidCondition),
      'isOnHormonalContraceptive': serializer.toJson<bool>(
        isOnHormonalContraceptive,
      ),
      'activityLevel': serializer.toJson<String?>(activityLevel),
      'trackingMode': serializer.toJson<String>(trackingMode),
      'primaryGoals': serializer.toJson<String?>(primaryGoals),
      'onboardingCompletedAt': serializer.toJson<DateTime?>(
        onboardingCompletedAt,
      ),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'lastPeriodDate': serializer.toJson<DateTime?>(lastPeriodDate),
      'lastPeriodDuration': serializer.toJson<int?>(lastPeriodDuration),
      'lutealLength': serializer.toJson<int>(lutealLength),
    };
  }

  UserProfile copyWith({
    int? id,
    Value<String?> name = const Value.absent(),
    Value<DateTime?> dateOfBirth = const Value.absent(),
    Value<int?> averageCycleLengthManual = const Value.absent(),
    Value<int?> averagePeriodLengthManual = const Value.absent(),
    bool? hasPcos,
    bool? hasEndometriosis,
    bool? hasThyroidCondition,
    bool? isOnHormonalContraceptive,
    Value<String?> activityLevel = const Value.absent(),
    String? trackingMode,
    Value<String?> primaryGoals = const Value.absent(),
    Value<DateTime?> onboardingCompletedAt = const Value.absent(),
    DateTime? createdAt,
    Value<DateTime?> updatedAt = const Value.absent(),
    Value<DateTime?> lastPeriodDate = const Value.absent(),
    Value<int?> lastPeriodDuration = const Value.absent(),
    int? lutealLength,
  }) => UserProfile(
    id: id ?? this.id,
    name: name.present ? name.value : this.name,
    dateOfBirth: dateOfBirth.present ? dateOfBirth.value : this.dateOfBirth,
    averageCycleLengthManual: averageCycleLengthManual.present
        ? averageCycleLengthManual.value
        : this.averageCycleLengthManual,
    averagePeriodLengthManual: averagePeriodLengthManual.present
        ? averagePeriodLengthManual.value
        : this.averagePeriodLengthManual,
    hasPcos: hasPcos ?? this.hasPcos,
    hasEndometriosis: hasEndometriosis ?? this.hasEndometriosis,
    hasThyroidCondition: hasThyroidCondition ?? this.hasThyroidCondition,
    isOnHormonalContraceptive:
        isOnHormonalContraceptive ?? this.isOnHormonalContraceptive,
    activityLevel: activityLevel.present
        ? activityLevel.value
        : this.activityLevel,
    trackingMode: trackingMode ?? this.trackingMode,
    primaryGoals: primaryGoals.present ? primaryGoals.value : this.primaryGoals,
    onboardingCompletedAt: onboardingCompletedAt.present
        ? onboardingCompletedAt.value
        : this.onboardingCompletedAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    lastPeriodDate: lastPeriodDate.present
        ? lastPeriodDate.value
        : this.lastPeriodDate,
    lastPeriodDuration: lastPeriodDuration.present
        ? lastPeriodDuration.value
        : this.lastPeriodDuration,
    lutealLength: lutealLength ?? this.lutealLength,
  );
  UserProfile copyWithCompanion(UserProfilesCompanion data) {
    return UserProfile(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      dateOfBirth: data.dateOfBirth.present
          ? data.dateOfBirth.value
          : this.dateOfBirth,
      averageCycleLengthManual: data.averageCycleLengthManual.present
          ? data.averageCycleLengthManual.value
          : this.averageCycleLengthManual,
      averagePeriodLengthManual: data.averagePeriodLengthManual.present
          ? data.averagePeriodLengthManual.value
          : this.averagePeriodLengthManual,
      hasPcos: data.hasPcos.present ? data.hasPcos.value : this.hasPcos,
      hasEndometriosis: data.hasEndometriosis.present
          ? data.hasEndometriosis.value
          : this.hasEndometriosis,
      hasThyroidCondition: data.hasThyroidCondition.present
          ? data.hasThyroidCondition.value
          : this.hasThyroidCondition,
      isOnHormonalContraceptive: data.isOnHormonalContraceptive.present
          ? data.isOnHormonalContraceptive.value
          : this.isOnHormonalContraceptive,
      activityLevel: data.activityLevel.present
          ? data.activityLevel.value
          : this.activityLevel,
      trackingMode: data.trackingMode.present
          ? data.trackingMode.value
          : this.trackingMode,
      primaryGoals: data.primaryGoals.present
          ? data.primaryGoals.value
          : this.primaryGoals,
      onboardingCompletedAt: data.onboardingCompletedAt.present
          ? data.onboardingCompletedAt.value
          : this.onboardingCompletedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      lastPeriodDate: data.lastPeriodDate.present
          ? data.lastPeriodDate.value
          : this.lastPeriodDate,
      lastPeriodDuration: data.lastPeriodDuration.present
          ? data.lastPeriodDuration.value
          : this.lastPeriodDuration,
      lutealLength: data.lutealLength.present
          ? data.lutealLength.value
          : this.lutealLength,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserProfile(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('dateOfBirth: $dateOfBirth, ')
          ..write('averageCycleLengthManual: $averageCycleLengthManual, ')
          ..write('averagePeriodLengthManual: $averagePeriodLengthManual, ')
          ..write('hasPcos: $hasPcos, ')
          ..write('hasEndometriosis: $hasEndometriosis, ')
          ..write('hasThyroidCondition: $hasThyroidCondition, ')
          ..write('isOnHormonalContraceptive: $isOnHormonalContraceptive, ')
          ..write('activityLevel: $activityLevel, ')
          ..write('trackingMode: $trackingMode, ')
          ..write('primaryGoals: $primaryGoals, ')
          ..write('onboardingCompletedAt: $onboardingCompletedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('lastPeriodDate: $lastPeriodDate, ')
          ..write('lastPeriodDuration: $lastPeriodDuration, ')
          ..write('lutealLength: $lutealLength')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    dateOfBirth,
    averageCycleLengthManual,
    averagePeriodLengthManual,
    hasPcos,
    hasEndometriosis,
    hasThyroidCondition,
    isOnHormonalContraceptive,
    activityLevel,
    trackingMode,
    primaryGoals,
    onboardingCompletedAt,
    createdAt,
    updatedAt,
    lastPeriodDate,
    lastPeriodDuration,
    lutealLength,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserProfile &&
          other.id == this.id &&
          other.name == this.name &&
          other.dateOfBirth == this.dateOfBirth &&
          other.averageCycleLengthManual == this.averageCycleLengthManual &&
          other.averagePeriodLengthManual == this.averagePeriodLengthManual &&
          other.hasPcos == this.hasPcos &&
          other.hasEndometriosis == this.hasEndometriosis &&
          other.hasThyroidCondition == this.hasThyroidCondition &&
          other.isOnHormonalContraceptive == this.isOnHormonalContraceptive &&
          other.activityLevel == this.activityLevel &&
          other.trackingMode == this.trackingMode &&
          other.primaryGoals == this.primaryGoals &&
          other.onboardingCompletedAt == this.onboardingCompletedAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.lastPeriodDate == this.lastPeriodDate &&
          other.lastPeriodDuration == this.lastPeriodDuration &&
          other.lutealLength == this.lutealLength);
}

class UserProfilesCompanion extends UpdateCompanion<UserProfile> {
  final Value<int> id;
  final Value<String?> name;
  final Value<DateTime?> dateOfBirth;
  final Value<int?> averageCycleLengthManual;
  final Value<int?> averagePeriodLengthManual;
  final Value<bool> hasPcos;
  final Value<bool> hasEndometriosis;
  final Value<bool> hasThyroidCondition;
  final Value<bool> isOnHormonalContraceptive;
  final Value<String?> activityLevel;
  final Value<String> trackingMode;
  final Value<String?> primaryGoals;
  final Value<DateTime?> onboardingCompletedAt;
  final Value<DateTime> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<DateTime?> lastPeriodDate;
  final Value<int?> lastPeriodDuration;
  final Value<int> lutealLength;
  const UserProfilesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.dateOfBirth = const Value.absent(),
    this.averageCycleLengthManual = const Value.absent(),
    this.averagePeriodLengthManual = const Value.absent(),
    this.hasPcos = const Value.absent(),
    this.hasEndometriosis = const Value.absent(),
    this.hasThyroidCondition = const Value.absent(),
    this.isOnHormonalContraceptive = const Value.absent(),
    this.activityLevel = const Value.absent(),
    this.trackingMode = const Value.absent(),
    this.primaryGoals = const Value.absent(),
    this.onboardingCompletedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.lastPeriodDate = const Value.absent(),
    this.lastPeriodDuration = const Value.absent(),
    this.lutealLength = const Value.absent(),
  });
  UserProfilesCompanion.insert({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.dateOfBirth = const Value.absent(),
    this.averageCycleLengthManual = const Value.absent(),
    this.averagePeriodLengthManual = const Value.absent(),
    this.hasPcos = const Value.absent(),
    this.hasEndometriosis = const Value.absent(),
    this.hasThyroidCondition = const Value.absent(),
    this.isOnHormonalContraceptive = const Value.absent(),
    this.activityLevel = const Value.absent(),
    this.trackingMode = const Value.absent(),
    this.primaryGoals = const Value.absent(),
    this.onboardingCompletedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.lastPeriodDate = const Value.absent(),
    this.lastPeriodDuration = const Value.absent(),
    this.lutealLength = const Value.absent(),
  });
  static Insertable<UserProfile> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<DateTime>? dateOfBirth,
    Expression<int>? averageCycleLengthManual,
    Expression<int>? averagePeriodLengthManual,
    Expression<bool>? hasPcos,
    Expression<bool>? hasEndometriosis,
    Expression<bool>? hasThyroidCondition,
    Expression<bool>? isOnHormonalContraceptive,
    Expression<String>? activityLevel,
    Expression<String>? trackingMode,
    Expression<String>? primaryGoals,
    Expression<DateTime>? onboardingCompletedAt,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? lastPeriodDate,
    Expression<int>? lastPeriodDuration,
    Expression<int>? lutealLength,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (dateOfBirth != null) 'date_of_birth': dateOfBirth,
      if (averageCycleLengthManual != null)
        'average_cycle_length_manual': averageCycleLengthManual,
      if (averagePeriodLengthManual != null)
        'average_period_length_manual': averagePeriodLengthManual,
      if (hasPcos != null) 'has_pcos': hasPcos,
      if (hasEndometriosis != null) 'has_endometriosis': hasEndometriosis,
      if (hasThyroidCondition != null)
        'has_thyroid_condition': hasThyroidCondition,
      if (isOnHormonalContraceptive != null)
        'is_on_hormonal_contraceptive': isOnHormonalContraceptive,
      if (activityLevel != null) 'activity_level': activityLevel,
      if (trackingMode != null) 'tracking_mode': trackingMode,
      if (primaryGoals != null) 'primary_goals': primaryGoals,
      if (onboardingCompletedAt != null)
        'onboarding_completed_at': onboardingCompletedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (lastPeriodDate != null) 'last_period_date': lastPeriodDate,
      if (lastPeriodDuration != null)
        'last_period_duration': lastPeriodDuration,
      if (lutealLength != null) 'luteal_length': lutealLength,
    });
  }

  UserProfilesCompanion copyWith({
    Value<int>? id,
    Value<String?>? name,
    Value<DateTime?>? dateOfBirth,
    Value<int?>? averageCycleLengthManual,
    Value<int?>? averagePeriodLengthManual,
    Value<bool>? hasPcos,
    Value<bool>? hasEndometriosis,
    Value<bool>? hasThyroidCondition,
    Value<bool>? isOnHormonalContraceptive,
    Value<String?>? activityLevel,
    Value<String>? trackingMode,
    Value<String?>? primaryGoals,
    Value<DateTime?>? onboardingCompletedAt,
    Value<DateTime>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<DateTime?>? lastPeriodDate,
    Value<int?>? lastPeriodDuration,
    Value<int>? lutealLength,
  }) {
    return UserProfilesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      averageCycleLengthManual:
          averageCycleLengthManual ?? this.averageCycleLengthManual,
      averagePeriodLengthManual:
          averagePeriodLengthManual ?? this.averagePeriodLengthManual,
      hasPcos: hasPcos ?? this.hasPcos,
      hasEndometriosis: hasEndometriosis ?? this.hasEndometriosis,
      hasThyroidCondition: hasThyroidCondition ?? this.hasThyroidCondition,
      isOnHormonalContraceptive:
          isOnHormonalContraceptive ?? this.isOnHormonalContraceptive,
      activityLevel: activityLevel ?? this.activityLevel,
      trackingMode: trackingMode ?? this.trackingMode,
      primaryGoals: primaryGoals ?? this.primaryGoals,
      onboardingCompletedAt:
          onboardingCompletedAt ?? this.onboardingCompletedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      lastPeriodDate: lastPeriodDate ?? this.lastPeriodDate,
      lastPeriodDuration: lastPeriodDuration ?? this.lastPeriodDuration,
      lutealLength: lutealLength ?? this.lutealLength,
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
    if (dateOfBirth.present) {
      map['date_of_birth'] = Variable<DateTime>(dateOfBirth.value);
    }
    if (averageCycleLengthManual.present) {
      map['average_cycle_length_manual'] = Variable<int>(
        averageCycleLengthManual.value,
      );
    }
    if (averagePeriodLengthManual.present) {
      map['average_period_length_manual'] = Variable<int>(
        averagePeriodLengthManual.value,
      );
    }
    if (hasPcos.present) {
      map['has_pcos'] = Variable<bool>(hasPcos.value);
    }
    if (hasEndometriosis.present) {
      map['has_endometriosis'] = Variable<bool>(hasEndometriosis.value);
    }
    if (hasThyroidCondition.present) {
      map['has_thyroid_condition'] = Variable<bool>(hasThyroidCondition.value);
    }
    if (isOnHormonalContraceptive.present) {
      map['is_on_hormonal_contraceptive'] = Variable<bool>(
        isOnHormonalContraceptive.value,
      );
    }
    if (activityLevel.present) {
      map['activity_level'] = Variable<String>(activityLevel.value);
    }
    if (trackingMode.present) {
      map['tracking_mode'] = Variable<String>(trackingMode.value);
    }
    if (primaryGoals.present) {
      map['primary_goals'] = Variable<String>(primaryGoals.value);
    }
    if (onboardingCompletedAt.present) {
      map['onboarding_completed_at'] = Variable<DateTime>(
        onboardingCompletedAt.value,
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (lastPeriodDate.present) {
      map['last_period_date'] = Variable<DateTime>(lastPeriodDate.value);
    }
    if (lastPeriodDuration.present) {
      map['last_period_duration'] = Variable<int>(lastPeriodDuration.value);
    }
    if (lutealLength.present) {
      map['luteal_length'] = Variable<int>(lutealLength.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserProfilesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('dateOfBirth: $dateOfBirth, ')
          ..write('averageCycleLengthManual: $averageCycleLengthManual, ')
          ..write('averagePeriodLengthManual: $averagePeriodLengthManual, ')
          ..write('hasPcos: $hasPcos, ')
          ..write('hasEndometriosis: $hasEndometriosis, ')
          ..write('hasThyroidCondition: $hasThyroidCondition, ')
          ..write('isOnHormonalContraceptive: $isOnHormonalContraceptive, ')
          ..write('activityLevel: $activityLevel, ')
          ..write('trackingMode: $trackingMode, ')
          ..write('primaryGoals: $primaryGoals, ')
          ..write('onboardingCompletedAt: $onboardingCompletedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('lastPeriodDate: $lastPeriodDate, ')
          ..write('lastPeriodDuration: $lastPeriodDuration, ')
          ..write('lutealLength: $lutealLength')
          ..write(')'))
        .toString();
  }
}

class $PredictionCacheTable extends PredictionCache
    with TableInfo<$PredictionCacheTable, PredictionCacheData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PredictionCacheTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _generatedAtMeta = const VerificationMeta(
    'generatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> generatedAt = GeneratedColumn<DateTime>(
    'generated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _averageCycleLengthMeta =
      const VerificationMeta('averageCycleLength');
  @override
  late final GeneratedColumn<double> averageCycleLength =
      GeneratedColumn<double>(
        'average_cycle_length',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(28.0),
      );
  static const VerificationMeta _averagePeriodLengthMeta =
      const VerificationMeta('averagePeriodLength');
  @override
  late final GeneratedColumn<double> averagePeriodLength =
      GeneratedColumn<double>(
        'average_period_length',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(5.0),
      );
  static const VerificationMeta _stdDevMeta = const VerificationMeta('stdDev');
  @override
  late final GeneratedColumn<double> stdDev = GeneratedColumn<double>(
    'std_dev',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _irregularFlagMeta = const VerificationMeta(
    'irregularFlag',
  );
  @override
  late final GeneratedColumn<bool> irregularFlag = GeneratedColumn<bool>(
    'irregular_flag',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("irregular_flag" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _confidenceLevelMeta = const VerificationMeta(
    'confidenceLevel',
  );
  @override
  late final GeneratedColumn<String> confidenceLevel = GeneratedColumn<String>(
    'confidence_level',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('bootstrap'),
  );
  static const VerificationMeta _isBootstrapMeta = const VerificationMeta(
    'isBootstrap',
  );
  @override
  late final GeneratedColumn<bool> isBootstrap = GeneratedColumn<bool>(
    'is_bootstrap',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_bootstrap" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _futureCyclesJsonMeta = const VerificationMeta(
    'futureCyclesJson',
  );
  @override
  late final GeneratedColumn<String> futureCyclesJson = GeneratedColumn<String>(
    'future_cycles_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fertileWindowStartMeta =
      const VerificationMeta('fertileWindowStart');
  @override
  late final GeneratedColumn<DateTime> fertileWindowStart =
      GeneratedColumn<DateTime>(
        'fertile_window_start',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _fertileWindowEndMeta = const VerificationMeta(
    'fertileWindowEnd',
  );
  @override
  late final GeneratedColumn<DateTime> fertileWindowEnd =
      GeneratedColumn<DateTime>(
        'fertile_window_end',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _ovulationDateMeta = const VerificationMeta(
    'ovulationDate',
  );
  @override
  late final GeneratedColumn<DateTime> ovulationDate =
      GeneratedColumn<DateTime>(
        'ovulation_date',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _nextPeriodStartMeta = const VerificationMeta(
    'nextPeriodStart',
  );
  @override
  late final GeneratedColumn<DateTime> nextPeriodStart =
      GeneratedColumn<DateTime>(
        'next_period_start',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _nextPeriodEndMeta = const VerificationMeta(
    'nextPeriodEnd',
  );
  @override
  late final GeneratedColumn<DateTime> nextPeriodEnd =
      GeneratedColumn<DateTime>(
        'next_period_end',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    generatedAt,
    averageCycleLength,
    averagePeriodLength,
    stdDev,
    irregularFlag,
    confidenceLevel,
    isBootstrap,
    futureCyclesJson,
    fertileWindowStart,
    fertileWindowEnd,
    ovulationDate,
    nextPeriodStart,
    nextPeriodEnd,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'prediction_cache';
  @override
  VerificationContext validateIntegrity(
    Insertable<PredictionCacheData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('generated_at')) {
      context.handle(
        _generatedAtMeta,
        generatedAt.isAcceptableOrUnknown(
          data['generated_at']!,
          _generatedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_generatedAtMeta);
    }
    if (data.containsKey('average_cycle_length')) {
      context.handle(
        _averageCycleLengthMeta,
        averageCycleLength.isAcceptableOrUnknown(
          data['average_cycle_length']!,
          _averageCycleLengthMeta,
        ),
      );
    }
    if (data.containsKey('average_period_length')) {
      context.handle(
        _averagePeriodLengthMeta,
        averagePeriodLength.isAcceptableOrUnknown(
          data['average_period_length']!,
          _averagePeriodLengthMeta,
        ),
      );
    }
    if (data.containsKey('std_dev')) {
      context.handle(
        _stdDevMeta,
        stdDev.isAcceptableOrUnknown(data['std_dev']!, _stdDevMeta),
      );
    }
    if (data.containsKey('irregular_flag')) {
      context.handle(
        _irregularFlagMeta,
        irregularFlag.isAcceptableOrUnknown(
          data['irregular_flag']!,
          _irregularFlagMeta,
        ),
      );
    }
    if (data.containsKey('confidence_level')) {
      context.handle(
        _confidenceLevelMeta,
        confidenceLevel.isAcceptableOrUnknown(
          data['confidence_level']!,
          _confidenceLevelMeta,
        ),
      );
    }
    if (data.containsKey('is_bootstrap')) {
      context.handle(
        _isBootstrapMeta,
        isBootstrap.isAcceptableOrUnknown(
          data['is_bootstrap']!,
          _isBootstrapMeta,
        ),
      );
    }
    if (data.containsKey('future_cycles_json')) {
      context.handle(
        _futureCyclesJsonMeta,
        futureCyclesJson.isAcceptableOrUnknown(
          data['future_cycles_json']!,
          _futureCyclesJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_futureCyclesJsonMeta);
    }
    if (data.containsKey('fertile_window_start')) {
      context.handle(
        _fertileWindowStartMeta,
        fertileWindowStart.isAcceptableOrUnknown(
          data['fertile_window_start']!,
          _fertileWindowStartMeta,
        ),
      );
    }
    if (data.containsKey('fertile_window_end')) {
      context.handle(
        _fertileWindowEndMeta,
        fertileWindowEnd.isAcceptableOrUnknown(
          data['fertile_window_end']!,
          _fertileWindowEndMeta,
        ),
      );
    }
    if (data.containsKey('ovulation_date')) {
      context.handle(
        _ovulationDateMeta,
        ovulationDate.isAcceptableOrUnknown(
          data['ovulation_date']!,
          _ovulationDateMeta,
        ),
      );
    }
    if (data.containsKey('next_period_start')) {
      context.handle(
        _nextPeriodStartMeta,
        nextPeriodStart.isAcceptableOrUnknown(
          data['next_period_start']!,
          _nextPeriodStartMeta,
        ),
      );
    }
    if (data.containsKey('next_period_end')) {
      context.handle(
        _nextPeriodEndMeta,
        nextPeriodEnd.isAcceptableOrUnknown(
          data['next_period_end']!,
          _nextPeriodEndMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PredictionCacheData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PredictionCacheData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      generatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}generated_at'],
      )!,
      averageCycleLength: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}average_cycle_length'],
      )!,
      averagePeriodLength: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}average_period_length'],
      )!,
      stdDev: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}std_dev'],
      )!,
      irregularFlag: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}irregular_flag'],
      )!,
      confidenceLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}confidence_level'],
      )!,
      isBootstrap: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_bootstrap'],
      )!,
      futureCyclesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}future_cycles_json'],
      )!,
      fertileWindowStart: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fertile_window_start'],
      ),
      fertileWindowEnd: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fertile_window_end'],
      ),
      ovulationDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ovulation_date'],
      ),
      nextPeriodStart: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_period_start'],
      ),
      nextPeriodEnd: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_period_end'],
      ),
    );
  }

  @override
  $PredictionCacheTable createAlias(String alias) {
    return $PredictionCacheTable(attachedDatabase, alias);
  }
}

class PredictionCacheData extends DataClass
    implements Insertable<PredictionCacheData> {
  final int id;
  final DateTime generatedAt;
  final double averageCycleLength;
  final double averagePeriodLength;
  final double stdDev;
  final bool irregularFlag;

  /// 'bootstrap' | 'low' | 'moderate' | 'stable'
  final String confidenceLevel;
  final bool isBootstrap;

  /// JSON array of future cycle objects
  final String futureCyclesJson;
  final DateTime? fertileWindowStart;
  final DateTime? fertileWindowEnd;
  final DateTime? ovulationDate;
  final DateTime? nextPeriodStart;
  final DateTime? nextPeriodEnd;
  const PredictionCacheData({
    required this.id,
    required this.generatedAt,
    required this.averageCycleLength,
    required this.averagePeriodLength,
    required this.stdDev,
    required this.irregularFlag,
    required this.confidenceLevel,
    required this.isBootstrap,
    required this.futureCyclesJson,
    this.fertileWindowStart,
    this.fertileWindowEnd,
    this.ovulationDate,
    this.nextPeriodStart,
    this.nextPeriodEnd,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['generated_at'] = Variable<DateTime>(generatedAt);
    map['average_cycle_length'] = Variable<double>(averageCycleLength);
    map['average_period_length'] = Variable<double>(averagePeriodLength);
    map['std_dev'] = Variable<double>(stdDev);
    map['irregular_flag'] = Variable<bool>(irregularFlag);
    map['confidence_level'] = Variable<String>(confidenceLevel);
    map['is_bootstrap'] = Variable<bool>(isBootstrap);
    map['future_cycles_json'] = Variable<String>(futureCyclesJson);
    if (!nullToAbsent || fertileWindowStart != null) {
      map['fertile_window_start'] = Variable<DateTime>(fertileWindowStart);
    }
    if (!nullToAbsent || fertileWindowEnd != null) {
      map['fertile_window_end'] = Variable<DateTime>(fertileWindowEnd);
    }
    if (!nullToAbsent || ovulationDate != null) {
      map['ovulation_date'] = Variable<DateTime>(ovulationDate);
    }
    if (!nullToAbsent || nextPeriodStart != null) {
      map['next_period_start'] = Variable<DateTime>(nextPeriodStart);
    }
    if (!nullToAbsent || nextPeriodEnd != null) {
      map['next_period_end'] = Variable<DateTime>(nextPeriodEnd);
    }
    return map;
  }

  PredictionCacheCompanion toCompanion(bool nullToAbsent) {
    return PredictionCacheCompanion(
      id: Value(id),
      generatedAt: Value(generatedAt),
      averageCycleLength: Value(averageCycleLength),
      averagePeriodLength: Value(averagePeriodLength),
      stdDev: Value(stdDev),
      irregularFlag: Value(irregularFlag),
      confidenceLevel: Value(confidenceLevel),
      isBootstrap: Value(isBootstrap),
      futureCyclesJson: Value(futureCyclesJson),
      fertileWindowStart: fertileWindowStart == null && nullToAbsent
          ? const Value.absent()
          : Value(fertileWindowStart),
      fertileWindowEnd: fertileWindowEnd == null && nullToAbsent
          ? const Value.absent()
          : Value(fertileWindowEnd),
      ovulationDate: ovulationDate == null && nullToAbsent
          ? const Value.absent()
          : Value(ovulationDate),
      nextPeriodStart: nextPeriodStart == null && nullToAbsent
          ? const Value.absent()
          : Value(nextPeriodStart),
      nextPeriodEnd: nextPeriodEnd == null && nullToAbsent
          ? const Value.absent()
          : Value(nextPeriodEnd),
    );
  }

  factory PredictionCacheData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PredictionCacheData(
      id: serializer.fromJson<int>(json['id']),
      generatedAt: serializer.fromJson<DateTime>(json['generatedAt']),
      averageCycleLength: serializer.fromJson<double>(
        json['averageCycleLength'],
      ),
      averagePeriodLength: serializer.fromJson<double>(
        json['averagePeriodLength'],
      ),
      stdDev: serializer.fromJson<double>(json['stdDev']),
      irregularFlag: serializer.fromJson<bool>(json['irregularFlag']),
      confidenceLevel: serializer.fromJson<String>(json['confidenceLevel']),
      isBootstrap: serializer.fromJson<bool>(json['isBootstrap']),
      futureCyclesJson: serializer.fromJson<String>(json['futureCyclesJson']),
      fertileWindowStart: serializer.fromJson<DateTime?>(
        json['fertileWindowStart'],
      ),
      fertileWindowEnd: serializer.fromJson<DateTime?>(
        json['fertileWindowEnd'],
      ),
      ovulationDate: serializer.fromJson<DateTime?>(json['ovulationDate']),
      nextPeriodStart: serializer.fromJson<DateTime?>(json['nextPeriodStart']),
      nextPeriodEnd: serializer.fromJson<DateTime?>(json['nextPeriodEnd']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'generatedAt': serializer.toJson<DateTime>(generatedAt),
      'averageCycleLength': serializer.toJson<double>(averageCycleLength),
      'averagePeriodLength': serializer.toJson<double>(averagePeriodLength),
      'stdDev': serializer.toJson<double>(stdDev),
      'irregularFlag': serializer.toJson<bool>(irregularFlag),
      'confidenceLevel': serializer.toJson<String>(confidenceLevel),
      'isBootstrap': serializer.toJson<bool>(isBootstrap),
      'futureCyclesJson': serializer.toJson<String>(futureCyclesJson),
      'fertileWindowStart': serializer.toJson<DateTime?>(fertileWindowStart),
      'fertileWindowEnd': serializer.toJson<DateTime?>(fertileWindowEnd),
      'ovulationDate': serializer.toJson<DateTime?>(ovulationDate),
      'nextPeriodStart': serializer.toJson<DateTime?>(nextPeriodStart),
      'nextPeriodEnd': serializer.toJson<DateTime?>(nextPeriodEnd),
    };
  }

  PredictionCacheData copyWith({
    int? id,
    DateTime? generatedAt,
    double? averageCycleLength,
    double? averagePeriodLength,
    double? stdDev,
    bool? irregularFlag,
    String? confidenceLevel,
    bool? isBootstrap,
    String? futureCyclesJson,
    Value<DateTime?> fertileWindowStart = const Value.absent(),
    Value<DateTime?> fertileWindowEnd = const Value.absent(),
    Value<DateTime?> ovulationDate = const Value.absent(),
    Value<DateTime?> nextPeriodStart = const Value.absent(),
    Value<DateTime?> nextPeriodEnd = const Value.absent(),
  }) => PredictionCacheData(
    id: id ?? this.id,
    generatedAt: generatedAt ?? this.generatedAt,
    averageCycleLength: averageCycleLength ?? this.averageCycleLength,
    averagePeriodLength: averagePeriodLength ?? this.averagePeriodLength,
    stdDev: stdDev ?? this.stdDev,
    irregularFlag: irregularFlag ?? this.irregularFlag,
    confidenceLevel: confidenceLevel ?? this.confidenceLevel,
    isBootstrap: isBootstrap ?? this.isBootstrap,
    futureCyclesJson: futureCyclesJson ?? this.futureCyclesJson,
    fertileWindowStart: fertileWindowStart.present
        ? fertileWindowStart.value
        : this.fertileWindowStart,
    fertileWindowEnd: fertileWindowEnd.present
        ? fertileWindowEnd.value
        : this.fertileWindowEnd,
    ovulationDate: ovulationDate.present
        ? ovulationDate.value
        : this.ovulationDate,
    nextPeriodStart: nextPeriodStart.present
        ? nextPeriodStart.value
        : this.nextPeriodStart,
    nextPeriodEnd: nextPeriodEnd.present
        ? nextPeriodEnd.value
        : this.nextPeriodEnd,
  );
  PredictionCacheData copyWithCompanion(PredictionCacheCompanion data) {
    return PredictionCacheData(
      id: data.id.present ? data.id.value : this.id,
      generatedAt: data.generatedAt.present
          ? data.generatedAt.value
          : this.generatedAt,
      averageCycleLength: data.averageCycleLength.present
          ? data.averageCycleLength.value
          : this.averageCycleLength,
      averagePeriodLength: data.averagePeriodLength.present
          ? data.averagePeriodLength.value
          : this.averagePeriodLength,
      stdDev: data.stdDev.present ? data.stdDev.value : this.stdDev,
      irregularFlag: data.irregularFlag.present
          ? data.irregularFlag.value
          : this.irregularFlag,
      confidenceLevel: data.confidenceLevel.present
          ? data.confidenceLevel.value
          : this.confidenceLevel,
      isBootstrap: data.isBootstrap.present
          ? data.isBootstrap.value
          : this.isBootstrap,
      futureCyclesJson: data.futureCyclesJson.present
          ? data.futureCyclesJson.value
          : this.futureCyclesJson,
      fertileWindowStart: data.fertileWindowStart.present
          ? data.fertileWindowStart.value
          : this.fertileWindowStart,
      fertileWindowEnd: data.fertileWindowEnd.present
          ? data.fertileWindowEnd.value
          : this.fertileWindowEnd,
      ovulationDate: data.ovulationDate.present
          ? data.ovulationDate.value
          : this.ovulationDate,
      nextPeriodStart: data.nextPeriodStart.present
          ? data.nextPeriodStart.value
          : this.nextPeriodStart,
      nextPeriodEnd: data.nextPeriodEnd.present
          ? data.nextPeriodEnd.value
          : this.nextPeriodEnd,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PredictionCacheData(')
          ..write('id: $id, ')
          ..write('generatedAt: $generatedAt, ')
          ..write('averageCycleLength: $averageCycleLength, ')
          ..write('averagePeriodLength: $averagePeriodLength, ')
          ..write('stdDev: $stdDev, ')
          ..write('irregularFlag: $irregularFlag, ')
          ..write('confidenceLevel: $confidenceLevel, ')
          ..write('isBootstrap: $isBootstrap, ')
          ..write('futureCyclesJson: $futureCyclesJson, ')
          ..write('fertileWindowStart: $fertileWindowStart, ')
          ..write('fertileWindowEnd: $fertileWindowEnd, ')
          ..write('ovulationDate: $ovulationDate, ')
          ..write('nextPeriodStart: $nextPeriodStart, ')
          ..write('nextPeriodEnd: $nextPeriodEnd')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    generatedAt,
    averageCycleLength,
    averagePeriodLength,
    stdDev,
    irregularFlag,
    confidenceLevel,
    isBootstrap,
    futureCyclesJson,
    fertileWindowStart,
    fertileWindowEnd,
    ovulationDate,
    nextPeriodStart,
    nextPeriodEnd,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PredictionCacheData &&
          other.id == this.id &&
          other.generatedAt == this.generatedAt &&
          other.averageCycleLength == this.averageCycleLength &&
          other.averagePeriodLength == this.averagePeriodLength &&
          other.stdDev == this.stdDev &&
          other.irregularFlag == this.irregularFlag &&
          other.confidenceLevel == this.confidenceLevel &&
          other.isBootstrap == this.isBootstrap &&
          other.futureCyclesJson == this.futureCyclesJson &&
          other.fertileWindowStart == this.fertileWindowStart &&
          other.fertileWindowEnd == this.fertileWindowEnd &&
          other.ovulationDate == this.ovulationDate &&
          other.nextPeriodStart == this.nextPeriodStart &&
          other.nextPeriodEnd == this.nextPeriodEnd);
}

class PredictionCacheCompanion extends UpdateCompanion<PredictionCacheData> {
  final Value<int> id;
  final Value<DateTime> generatedAt;
  final Value<double> averageCycleLength;
  final Value<double> averagePeriodLength;
  final Value<double> stdDev;
  final Value<bool> irregularFlag;
  final Value<String> confidenceLevel;
  final Value<bool> isBootstrap;
  final Value<String> futureCyclesJson;
  final Value<DateTime?> fertileWindowStart;
  final Value<DateTime?> fertileWindowEnd;
  final Value<DateTime?> ovulationDate;
  final Value<DateTime?> nextPeriodStart;
  final Value<DateTime?> nextPeriodEnd;
  const PredictionCacheCompanion({
    this.id = const Value.absent(),
    this.generatedAt = const Value.absent(),
    this.averageCycleLength = const Value.absent(),
    this.averagePeriodLength = const Value.absent(),
    this.stdDev = const Value.absent(),
    this.irregularFlag = const Value.absent(),
    this.confidenceLevel = const Value.absent(),
    this.isBootstrap = const Value.absent(),
    this.futureCyclesJson = const Value.absent(),
    this.fertileWindowStart = const Value.absent(),
    this.fertileWindowEnd = const Value.absent(),
    this.ovulationDate = const Value.absent(),
    this.nextPeriodStart = const Value.absent(),
    this.nextPeriodEnd = const Value.absent(),
  });
  PredictionCacheCompanion.insert({
    this.id = const Value.absent(),
    required DateTime generatedAt,
    this.averageCycleLength = const Value.absent(),
    this.averagePeriodLength = const Value.absent(),
    this.stdDev = const Value.absent(),
    this.irregularFlag = const Value.absent(),
    this.confidenceLevel = const Value.absent(),
    this.isBootstrap = const Value.absent(),
    required String futureCyclesJson,
    this.fertileWindowStart = const Value.absent(),
    this.fertileWindowEnd = const Value.absent(),
    this.ovulationDate = const Value.absent(),
    this.nextPeriodStart = const Value.absent(),
    this.nextPeriodEnd = const Value.absent(),
  }) : generatedAt = Value(generatedAt),
       futureCyclesJson = Value(futureCyclesJson);
  static Insertable<PredictionCacheData> custom({
    Expression<int>? id,
    Expression<DateTime>? generatedAt,
    Expression<double>? averageCycleLength,
    Expression<double>? averagePeriodLength,
    Expression<double>? stdDev,
    Expression<bool>? irregularFlag,
    Expression<String>? confidenceLevel,
    Expression<bool>? isBootstrap,
    Expression<String>? futureCyclesJson,
    Expression<DateTime>? fertileWindowStart,
    Expression<DateTime>? fertileWindowEnd,
    Expression<DateTime>? ovulationDate,
    Expression<DateTime>? nextPeriodStart,
    Expression<DateTime>? nextPeriodEnd,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (generatedAt != null) 'generated_at': generatedAt,
      if (averageCycleLength != null)
        'average_cycle_length': averageCycleLength,
      if (averagePeriodLength != null)
        'average_period_length': averagePeriodLength,
      if (stdDev != null) 'std_dev': stdDev,
      if (irregularFlag != null) 'irregular_flag': irregularFlag,
      if (confidenceLevel != null) 'confidence_level': confidenceLevel,
      if (isBootstrap != null) 'is_bootstrap': isBootstrap,
      if (futureCyclesJson != null) 'future_cycles_json': futureCyclesJson,
      if (fertileWindowStart != null)
        'fertile_window_start': fertileWindowStart,
      if (fertileWindowEnd != null) 'fertile_window_end': fertileWindowEnd,
      if (ovulationDate != null) 'ovulation_date': ovulationDate,
      if (nextPeriodStart != null) 'next_period_start': nextPeriodStart,
      if (nextPeriodEnd != null) 'next_period_end': nextPeriodEnd,
    });
  }

  PredictionCacheCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? generatedAt,
    Value<double>? averageCycleLength,
    Value<double>? averagePeriodLength,
    Value<double>? stdDev,
    Value<bool>? irregularFlag,
    Value<String>? confidenceLevel,
    Value<bool>? isBootstrap,
    Value<String>? futureCyclesJson,
    Value<DateTime?>? fertileWindowStart,
    Value<DateTime?>? fertileWindowEnd,
    Value<DateTime?>? ovulationDate,
    Value<DateTime?>? nextPeriodStart,
    Value<DateTime?>? nextPeriodEnd,
  }) {
    return PredictionCacheCompanion(
      id: id ?? this.id,
      generatedAt: generatedAt ?? this.generatedAt,
      averageCycleLength: averageCycleLength ?? this.averageCycleLength,
      averagePeriodLength: averagePeriodLength ?? this.averagePeriodLength,
      stdDev: stdDev ?? this.stdDev,
      irregularFlag: irregularFlag ?? this.irregularFlag,
      confidenceLevel: confidenceLevel ?? this.confidenceLevel,
      isBootstrap: isBootstrap ?? this.isBootstrap,
      futureCyclesJson: futureCyclesJson ?? this.futureCyclesJson,
      fertileWindowStart: fertileWindowStart ?? this.fertileWindowStart,
      fertileWindowEnd: fertileWindowEnd ?? this.fertileWindowEnd,
      ovulationDate: ovulationDate ?? this.ovulationDate,
      nextPeriodStart: nextPeriodStart ?? this.nextPeriodStart,
      nextPeriodEnd: nextPeriodEnd ?? this.nextPeriodEnd,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (generatedAt.present) {
      map['generated_at'] = Variable<DateTime>(generatedAt.value);
    }
    if (averageCycleLength.present) {
      map['average_cycle_length'] = Variable<double>(averageCycleLength.value);
    }
    if (averagePeriodLength.present) {
      map['average_period_length'] = Variable<double>(
        averagePeriodLength.value,
      );
    }
    if (stdDev.present) {
      map['std_dev'] = Variable<double>(stdDev.value);
    }
    if (irregularFlag.present) {
      map['irregular_flag'] = Variable<bool>(irregularFlag.value);
    }
    if (confidenceLevel.present) {
      map['confidence_level'] = Variable<String>(confidenceLevel.value);
    }
    if (isBootstrap.present) {
      map['is_bootstrap'] = Variable<bool>(isBootstrap.value);
    }
    if (futureCyclesJson.present) {
      map['future_cycles_json'] = Variable<String>(futureCyclesJson.value);
    }
    if (fertileWindowStart.present) {
      map['fertile_window_start'] = Variable<DateTime>(
        fertileWindowStart.value,
      );
    }
    if (fertileWindowEnd.present) {
      map['fertile_window_end'] = Variable<DateTime>(fertileWindowEnd.value);
    }
    if (ovulationDate.present) {
      map['ovulation_date'] = Variable<DateTime>(ovulationDate.value);
    }
    if (nextPeriodStart.present) {
      map['next_period_start'] = Variable<DateTime>(nextPeriodStart.value);
    }
    if (nextPeriodEnd.present) {
      map['next_period_end'] = Variable<DateTime>(nextPeriodEnd.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PredictionCacheCompanion(')
          ..write('id: $id, ')
          ..write('generatedAt: $generatedAt, ')
          ..write('averageCycleLength: $averageCycleLength, ')
          ..write('averagePeriodLength: $averagePeriodLength, ')
          ..write('stdDev: $stdDev, ')
          ..write('irregularFlag: $irregularFlag, ')
          ..write('confidenceLevel: $confidenceLevel, ')
          ..write('isBootstrap: $isBootstrap, ')
          ..write('futureCyclesJson: $futureCyclesJson, ')
          ..write('fertileWindowStart: $fertileWindowStart, ')
          ..write('fertileWindowEnd: $fertileWindowEnd, ')
          ..write('ovulationDate: $ovulationDate, ')
          ..write('nextPeriodStart: $nextPeriodStart, ')
          ..write('nextPeriodEnd: $nextPeriodEnd')
          ..write(')'))
        .toString();
  }
}

class $DailyCheckinStateTable extends DailyCheckinState
    with TableInfo<$DailyCheckinStateTable, DailyCheckinStateData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailyCheckinStateTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _logDateMeta = const VerificationMeta(
    'logDate',
  );
  @override
  late final GeneratedColumn<DateTime> logDate = GeneratedColumn<DateTime>(
    'log_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _skippedMeta = const VerificationMeta(
    'skipped',
  );
  @override
  late final GeneratedColumn<bool> skipped = GeneratedColumn<bool>(
    'skipped',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("skipped" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _promptShownMeta = const VerificationMeta(
    'promptShown',
  );
  @override
  late final GeneratedColumn<bool> promptShown = GeneratedColumn<bool>(
    'prompt_shown',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("prompt_shown" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    logDate,
    startedAt,
    completedAt,
    skipped,
    promptShown,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_checkin_state';
  @override
  VerificationContext validateIntegrity(
    Insertable<DailyCheckinStateData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('log_date')) {
      context.handle(
        _logDateMeta,
        logDate.isAcceptableOrUnknown(data['log_date']!, _logDateMeta),
      );
    } else if (isInserting) {
      context.missing(_logDateMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    if (data.containsKey('skipped')) {
      context.handle(
        _skippedMeta,
        skipped.isAcceptableOrUnknown(data['skipped']!, _skippedMeta),
      );
    }
    if (data.containsKey('prompt_shown')) {
      context.handle(
        _promptShownMeta,
        promptShown.isAcceptableOrUnknown(
          data['prompt_shown']!,
          _promptShownMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {logDate};
  @override
  DailyCheckinStateData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailyCheckinStateData(
      logDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}log_date'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      ),
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      ),
      skipped: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}skipped'],
      )!,
      promptShown: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}prompt_shown'],
      )!,
    );
  }

  @override
  $DailyCheckinStateTable createAlias(String alias) {
    return $DailyCheckinStateTable(attachedDatabase, alias);
  }
}

class DailyCheckinStateData extends DataClass
    implements Insertable<DailyCheckinStateData> {
  final DateTime logDate;
  final DateTime? startedAt;
  final DateTime? completedAt;
  final bool skipped;
  final bool promptShown;
  const DailyCheckinStateData({
    required this.logDate,
    this.startedAt,
    this.completedAt,
    required this.skipped,
    required this.promptShown,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['log_date'] = Variable<DateTime>(logDate);
    if (!nullToAbsent || startedAt != null) {
      map['started_at'] = Variable<DateTime>(startedAt);
    }
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    map['skipped'] = Variable<bool>(skipped);
    map['prompt_shown'] = Variable<bool>(promptShown);
    return map;
  }

  DailyCheckinStateCompanion toCompanion(bool nullToAbsent) {
    return DailyCheckinStateCompanion(
      logDate: Value(logDate),
      startedAt: startedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(startedAt),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
      skipped: Value(skipped),
      promptShown: Value(promptShown),
    );
  }

  factory DailyCheckinStateData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailyCheckinStateData(
      logDate: serializer.fromJson<DateTime>(json['logDate']),
      startedAt: serializer.fromJson<DateTime?>(json['startedAt']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
      skipped: serializer.fromJson<bool>(json['skipped']),
      promptShown: serializer.fromJson<bool>(json['promptShown']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'logDate': serializer.toJson<DateTime>(logDate),
      'startedAt': serializer.toJson<DateTime?>(startedAt),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
      'skipped': serializer.toJson<bool>(skipped),
      'promptShown': serializer.toJson<bool>(promptShown),
    };
  }

  DailyCheckinStateData copyWith({
    DateTime? logDate,
    Value<DateTime?> startedAt = const Value.absent(),
    Value<DateTime?> completedAt = const Value.absent(),
    bool? skipped,
    bool? promptShown,
  }) => DailyCheckinStateData(
    logDate: logDate ?? this.logDate,
    startedAt: startedAt.present ? startedAt.value : this.startedAt,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
    skipped: skipped ?? this.skipped,
    promptShown: promptShown ?? this.promptShown,
  );
  DailyCheckinStateData copyWithCompanion(DailyCheckinStateCompanion data) {
    return DailyCheckinStateData(
      logDate: data.logDate.present ? data.logDate.value : this.logDate,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
      skipped: data.skipped.present ? data.skipped.value : this.skipped,
      promptShown: data.promptShown.present
          ? data.promptShown.value
          : this.promptShown,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailyCheckinStateData(')
          ..write('logDate: $logDate, ')
          ..write('startedAt: $startedAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('skipped: $skipped, ')
          ..write('promptShown: $promptShown')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(logDate, startedAt, completedAt, skipped, promptShown);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailyCheckinStateData &&
          other.logDate == this.logDate &&
          other.startedAt == this.startedAt &&
          other.completedAt == this.completedAt &&
          other.skipped == this.skipped &&
          other.promptShown == this.promptShown);
}

class DailyCheckinStateCompanion
    extends UpdateCompanion<DailyCheckinStateData> {
  final Value<DateTime> logDate;
  final Value<DateTime?> startedAt;
  final Value<DateTime?> completedAt;
  final Value<bool> skipped;
  final Value<bool> promptShown;
  final Value<int> rowid;
  const DailyCheckinStateCompanion({
    this.logDate = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.skipped = const Value.absent(),
    this.promptShown = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DailyCheckinStateCompanion.insert({
    required DateTime logDate,
    this.startedAt = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.skipped = const Value.absent(),
    this.promptShown = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : logDate = Value(logDate);
  static Insertable<DailyCheckinStateData> custom({
    Expression<DateTime>? logDate,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? completedAt,
    Expression<bool>? skipped,
    Expression<bool>? promptShown,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (logDate != null) 'log_date': logDate,
      if (startedAt != null) 'started_at': startedAt,
      if (completedAt != null) 'completed_at': completedAt,
      if (skipped != null) 'skipped': skipped,
      if (promptShown != null) 'prompt_shown': promptShown,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DailyCheckinStateCompanion copyWith({
    Value<DateTime>? logDate,
    Value<DateTime?>? startedAt,
    Value<DateTime?>? completedAt,
    Value<bool>? skipped,
    Value<bool>? promptShown,
    Value<int>? rowid,
  }) {
    return DailyCheckinStateCompanion(
      logDate: logDate ?? this.logDate,
      startedAt: startedAt ?? this.startedAt,
      completedAt: completedAt ?? this.completedAt,
      skipped: skipped ?? this.skipped,
      promptShown: promptShown ?? this.promptShown,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (logDate.present) {
      map['log_date'] = Variable<DateTime>(logDate.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (skipped.present) {
      map['skipped'] = Variable<bool>(skipped.value);
    }
    if (promptShown.present) {
      map['prompt_shown'] = Variable<bool>(promptShown.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailyCheckinStateCompanion(')
          ..write('logDate: $logDate, ')
          ..write('startedAt: $startedAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('skipped: $skipped, ')
          ..write('promptShown: $promptShown, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $IntelligenceCardsTable extends IntelligenceCards
    with TableInfo<$IntelligenceCardsTable, IntelligenceCardData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $IntelligenceCardsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _cardKeyMeta = const VerificationMeta(
    'cardKey',
  );
  @override
  late final GeneratedColumn<String> cardKey = GeneratedColumn<String>(
    'card_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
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
  static const VerificationMeta _subtitleMeta = const VerificationMeta(
    'subtitle',
  );
  @override
  late final GeneratedColumn<String> subtitle = GeneratedColumn<String>(
    'subtitle',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bodyTextMeta = const VerificationMeta(
    'bodyText',
  );
  @override
  late final GeneratedColumn<String> bodyText = GeneratedColumn<String>(
    'body_text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cardTypeMeta = const VerificationMeta(
    'cardType',
  );
  @override
  late final GeneratedColumn<String> cardType = GeneratedColumn<String>(
    'card_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _trackingModesMeta = const VerificationMeta(
    'trackingModes',
  );
  @override
  late final GeneratedColumn<String> trackingModes = GeneratedColumn<String>(
    'tracking_modes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phasesMeta = const VerificationMeta('phases');
  @override
  late final GeneratedColumn<String> phases = GeneratedColumn<String>(
    'phases',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _requiresFlagsMeta = const VerificationMeta(
    'requiresFlags',
  );
  @override
  late final GeneratedColumn<String> requiresFlags = GeneratedColumn<String>(
    'requires_flags',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _excludesFlagsMeta = const VerificationMeta(
    'excludesFlags',
  );
  @override
  late final GeneratedColumn<String> excludesFlags = GeneratedColumn<String>(
    'excludes_flags',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _minCyclesLoggedMeta = const VerificationMeta(
    'minCyclesLogged',
  );
  @override
  late final GeneratedColumn<int> minCyclesLogged = GeneratedColumn<int>(
    'min_cycles_logged',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _priorityMeta = const VerificationMeta(
    'priority',
  );
  @override
  late final GeneratedColumn<int> priority = GeneratedColumn<int>(
    'priority',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(50),
  );
  static const VerificationMeta _imageAssetMeta = const VerificationMeta(
    'imageAsset',
  );
  @override
  late final GeneratedColumn<String> imageAsset = GeneratedColumn<String>(
    'image_asset',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _actionRouteMeta = const VerificationMeta(
    'actionRoute',
  );
  @override
  late final GeneratedColumn<String> actionRoute = GeneratedColumn<String>(
    'action_route',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    cardKey,
    title,
    subtitle,
    bodyText,
    cardType,
    trackingModes,
    phases,
    requiresFlags,
    excludesFlags,
    minCyclesLogged,
    priority,
    imageAsset,
    actionRoute,
    isActive,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'intelligence_cards';
  @override
  VerificationContext validateIntegrity(
    Insertable<IntelligenceCardData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('card_key')) {
      context.handle(
        _cardKeyMeta,
        cardKey.isAcceptableOrUnknown(data['card_key']!, _cardKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_cardKeyMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('subtitle')) {
      context.handle(
        _subtitleMeta,
        subtitle.isAcceptableOrUnknown(data['subtitle']!, _subtitleMeta),
      );
    }
    if (data.containsKey('body_text')) {
      context.handle(
        _bodyTextMeta,
        bodyText.isAcceptableOrUnknown(data['body_text']!, _bodyTextMeta),
      );
    }
    if (data.containsKey('card_type')) {
      context.handle(
        _cardTypeMeta,
        cardType.isAcceptableOrUnknown(data['card_type']!, _cardTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_cardTypeMeta);
    }
    if (data.containsKey('tracking_modes')) {
      context.handle(
        _trackingModesMeta,
        trackingModes.isAcceptableOrUnknown(
          data['tracking_modes']!,
          _trackingModesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_trackingModesMeta);
    }
    if (data.containsKey('phases')) {
      context.handle(
        _phasesMeta,
        phases.isAcceptableOrUnknown(data['phases']!, _phasesMeta),
      );
    }
    if (data.containsKey('requires_flags')) {
      context.handle(
        _requiresFlagsMeta,
        requiresFlags.isAcceptableOrUnknown(
          data['requires_flags']!,
          _requiresFlagsMeta,
        ),
      );
    }
    if (data.containsKey('excludes_flags')) {
      context.handle(
        _excludesFlagsMeta,
        excludesFlags.isAcceptableOrUnknown(
          data['excludes_flags']!,
          _excludesFlagsMeta,
        ),
      );
    }
    if (data.containsKey('min_cycles_logged')) {
      context.handle(
        _minCyclesLoggedMeta,
        minCyclesLogged.isAcceptableOrUnknown(
          data['min_cycles_logged']!,
          _minCyclesLoggedMeta,
        ),
      );
    }
    if (data.containsKey('priority')) {
      context.handle(
        _priorityMeta,
        priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta),
      );
    }
    if (data.containsKey('image_asset')) {
      context.handle(
        _imageAssetMeta,
        imageAsset.isAcceptableOrUnknown(data['image_asset']!, _imageAssetMeta),
      );
    }
    if (data.containsKey('action_route')) {
      context.handle(
        _actionRouteMeta,
        actionRoute.isAcceptableOrUnknown(
          data['action_route']!,
          _actionRouteMeta,
        ),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  IntelligenceCardData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return IntelligenceCardData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      cardKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}card_key'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      subtitle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subtitle'],
      ),
      bodyText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body_text'],
      ),
      cardType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}card_type'],
      )!,
      trackingModes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tracking_modes'],
      )!,
      phases: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phases'],
      ),
      requiresFlags: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}requires_flags'],
      ),
      excludesFlags: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}excludes_flags'],
      ),
      minCyclesLogged: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}min_cycles_logged'],
      )!,
      priority: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}priority'],
      )!,
      imageAsset: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_asset'],
      ),
      actionRoute: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}action_route'],
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
    );
  }

  @override
  $IntelligenceCardsTable createAlias(String alias) {
    return $IntelligenceCardsTable(attachedDatabase, alias);
  }
}

class IntelligenceCardData extends DataClass
    implements Insertable<IntelligenceCardData> {
  final int id;
  final String cardKey;
  final String title;
  final String? subtitle;
  final String? bodyText;
  final String cardType;

  /// JSON array of tracking mode strings
  final String trackingModes;

  /// JSON array of phase strings — nullable means "all phases"
  final String? phases;

  /// JSON array of required feature flag strings
  final String? requiresFlags;

  /// JSON array of excluded feature flag strings
  final String? excludesFlags;
  final int minCyclesLogged;
  final int priority;
  final String? imageAsset;
  final String? actionRoute;
  final bool isActive;
  const IntelligenceCardData({
    required this.id,
    required this.cardKey,
    required this.title,
    this.subtitle,
    this.bodyText,
    required this.cardType,
    required this.trackingModes,
    this.phases,
    this.requiresFlags,
    this.excludesFlags,
    required this.minCyclesLogged,
    required this.priority,
    this.imageAsset,
    this.actionRoute,
    required this.isActive,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['card_key'] = Variable<String>(cardKey);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || subtitle != null) {
      map['subtitle'] = Variable<String>(subtitle);
    }
    if (!nullToAbsent || bodyText != null) {
      map['body_text'] = Variable<String>(bodyText);
    }
    map['card_type'] = Variable<String>(cardType);
    map['tracking_modes'] = Variable<String>(trackingModes);
    if (!nullToAbsent || phases != null) {
      map['phases'] = Variable<String>(phases);
    }
    if (!nullToAbsent || requiresFlags != null) {
      map['requires_flags'] = Variable<String>(requiresFlags);
    }
    if (!nullToAbsent || excludesFlags != null) {
      map['excludes_flags'] = Variable<String>(excludesFlags);
    }
    map['min_cycles_logged'] = Variable<int>(minCyclesLogged);
    map['priority'] = Variable<int>(priority);
    if (!nullToAbsent || imageAsset != null) {
      map['image_asset'] = Variable<String>(imageAsset);
    }
    if (!nullToAbsent || actionRoute != null) {
      map['action_route'] = Variable<String>(actionRoute);
    }
    map['is_active'] = Variable<bool>(isActive);
    return map;
  }

  IntelligenceCardsCompanion toCompanion(bool nullToAbsent) {
    return IntelligenceCardsCompanion(
      id: Value(id),
      cardKey: Value(cardKey),
      title: Value(title),
      subtitle: subtitle == null && nullToAbsent
          ? const Value.absent()
          : Value(subtitle),
      bodyText: bodyText == null && nullToAbsent
          ? const Value.absent()
          : Value(bodyText),
      cardType: Value(cardType),
      trackingModes: Value(trackingModes),
      phases: phases == null && nullToAbsent
          ? const Value.absent()
          : Value(phases),
      requiresFlags: requiresFlags == null && nullToAbsent
          ? const Value.absent()
          : Value(requiresFlags),
      excludesFlags: excludesFlags == null && nullToAbsent
          ? const Value.absent()
          : Value(excludesFlags),
      minCyclesLogged: Value(minCyclesLogged),
      priority: Value(priority),
      imageAsset: imageAsset == null && nullToAbsent
          ? const Value.absent()
          : Value(imageAsset),
      actionRoute: actionRoute == null && nullToAbsent
          ? const Value.absent()
          : Value(actionRoute),
      isActive: Value(isActive),
    );
  }

  factory IntelligenceCardData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return IntelligenceCardData(
      id: serializer.fromJson<int>(json['id']),
      cardKey: serializer.fromJson<String>(json['cardKey']),
      title: serializer.fromJson<String>(json['title']),
      subtitle: serializer.fromJson<String?>(json['subtitle']),
      bodyText: serializer.fromJson<String?>(json['bodyText']),
      cardType: serializer.fromJson<String>(json['cardType']),
      trackingModes: serializer.fromJson<String>(json['trackingModes']),
      phases: serializer.fromJson<String?>(json['phases']),
      requiresFlags: serializer.fromJson<String?>(json['requiresFlags']),
      excludesFlags: serializer.fromJson<String?>(json['excludesFlags']),
      minCyclesLogged: serializer.fromJson<int>(json['minCyclesLogged']),
      priority: serializer.fromJson<int>(json['priority']),
      imageAsset: serializer.fromJson<String?>(json['imageAsset']),
      actionRoute: serializer.fromJson<String?>(json['actionRoute']),
      isActive: serializer.fromJson<bool>(json['isActive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'cardKey': serializer.toJson<String>(cardKey),
      'title': serializer.toJson<String>(title),
      'subtitle': serializer.toJson<String?>(subtitle),
      'bodyText': serializer.toJson<String?>(bodyText),
      'cardType': serializer.toJson<String>(cardType),
      'trackingModes': serializer.toJson<String>(trackingModes),
      'phases': serializer.toJson<String?>(phases),
      'requiresFlags': serializer.toJson<String?>(requiresFlags),
      'excludesFlags': serializer.toJson<String?>(excludesFlags),
      'minCyclesLogged': serializer.toJson<int>(minCyclesLogged),
      'priority': serializer.toJson<int>(priority),
      'imageAsset': serializer.toJson<String?>(imageAsset),
      'actionRoute': serializer.toJson<String?>(actionRoute),
      'isActive': serializer.toJson<bool>(isActive),
    };
  }

  IntelligenceCardData copyWith({
    int? id,
    String? cardKey,
    String? title,
    Value<String?> subtitle = const Value.absent(),
    Value<String?> bodyText = const Value.absent(),
    String? cardType,
    String? trackingModes,
    Value<String?> phases = const Value.absent(),
    Value<String?> requiresFlags = const Value.absent(),
    Value<String?> excludesFlags = const Value.absent(),
    int? minCyclesLogged,
    int? priority,
    Value<String?> imageAsset = const Value.absent(),
    Value<String?> actionRoute = const Value.absent(),
    bool? isActive,
  }) => IntelligenceCardData(
    id: id ?? this.id,
    cardKey: cardKey ?? this.cardKey,
    title: title ?? this.title,
    subtitle: subtitle.present ? subtitle.value : this.subtitle,
    bodyText: bodyText.present ? bodyText.value : this.bodyText,
    cardType: cardType ?? this.cardType,
    trackingModes: trackingModes ?? this.trackingModes,
    phases: phases.present ? phases.value : this.phases,
    requiresFlags: requiresFlags.present
        ? requiresFlags.value
        : this.requiresFlags,
    excludesFlags: excludesFlags.present
        ? excludesFlags.value
        : this.excludesFlags,
    minCyclesLogged: minCyclesLogged ?? this.minCyclesLogged,
    priority: priority ?? this.priority,
    imageAsset: imageAsset.present ? imageAsset.value : this.imageAsset,
    actionRoute: actionRoute.present ? actionRoute.value : this.actionRoute,
    isActive: isActive ?? this.isActive,
  );
  IntelligenceCardData copyWithCompanion(IntelligenceCardsCompanion data) {
    return IntelligenceCardData(
      id: data.id.present ? data.id.value : this.id,
      cardKey: data.cardKey.present ? data.cardKey.value : this.cardKey,
      title: data.title.present ? data.title.value : this.title,
      subtitle: data.subtitle.present ? data.subtitle.value : this.subtitle,
      bodyText: data.bodyText.present ? data.bodyText.value : this.bodyText,
      cardType: data.cardType.present ? data.cardType.value : this.cardType,
      trackingModes: data.trackingModes.present
          ? data.trackingModes.value
          : this.trackingModes,
      phases: data.phases.present ? data.phases.value : this.phases,
      requiresFlags: data.requiresFlags.present
          ? data.requiresFlags.value
          : this.requiresFlags,
      excludesFlags: data.excludesFlags.present
          ? data.excludesFlags.value
          : this.excludesFlags,
      minCyclesLogged: data.minCyclesLogged.present
          ? data.minCyclesLogged.value
          : this.minCyclesLogged,
      priority: data.priority.present ? data.priority.value : this.priority,
      imageAsset: data.imageAsset.present
          ? data.imageAsset.value
          : this.imageAsset,
      actionRoute: data.actionRoute.present
          ? data.actionRoute.value
          : this.actionRoute,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('IntelligenceCardData(')
          ..write('id: $id, ')
          ..write('cardKey: $cardKey, ')
          ..write('title: $title, ')
          ..write('subtitle: $subtitle, ')
          ..write('bodyText: $bodyText, ')
          ..write('cardType: $cardType, ')
          ..write('trackingModes: $trackingModes, ')
          ..write('phases: $phases, ')
          ..write('requiresFlags: $requiresFlags, ')
          ..write('excludesFlags: $excludesFlags, ')
          ..write('minCyclesLogged: $minCyclesLogged, ')
          ..write('priority: $priority, ')
          ..write('imageAsset: $imageAsset, ')
          ..write('actionRoute: $actionRoute, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    cardKey,
    title,
    subtitle,
    bodyText,
    cardType,
    trackingModes,
    phases,
    requiresFlags,
    excludesFlags,
    minCyclesLogged,
    priority,
    imageAsset,
    actionRoute,
    isActive,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IntelligenceCardData &&
          other.id == this.id &&
          other.cardKey == this.cardKey &&
          other.title == this.title &&
          other.subtitle == this.subtitle &&
          other.bodyText == this.bodyText &&
          other.cardType == this.cardType &&
          other.trackingModes == this.trackingModes &&
          other.phases == this.phases &&
          other.requiresFlags == this.requiresFlags &&
          other.excludesFlags == this.excludesFlags &&
          other.minCyclesLogged == this.minCyclesLogged &&
          other.priority == this.priority &&
          other.imageAsset == this.imageAsset &&
          other.actionRoute == this.actionRoute &&
          other.isActive == this.isActive);
}

class IntelligenceCardsCompanion extends UpdateCompanion<IntelligenceCardData> {
  final Value<int> id;
  final Value<String> cardKey;
  final Value<String> title;
  final Value<String?> subtitle;
  final Value<String?> bodyText;
  final Value<String> cardType;
  final Value<String> trackingModes;
  final Value<String?> phases;
  final Value<String?> requiresFlags;
  final Value<String?> excludesFlags;
  final Value<int> minCyclesLogged;
  final Value<int> priority;
  final Value<String?> imageAsset;
  final Value<String?> actionRoute;
  final Value<bool> isActive;
  const IntelligenceCardsCompanion({
    this.id = const Value.absent(),
    this.cardKey = const Value.absent(),
    this.title = const Value.absent(),
    this.subtitle = const Value.absent(),
    this.bodyText = const Value.absent(),
    this.cardType = const Value.absent(),
    this.trackingModes = const Value.absent(),
    this.phases = const Value.absent(),
    this.requiresFlags = const Value.absent(),
    this.excludesFlags = const Value.absent(),
    this.minCyclesLogged = const Value.absent(),
    this.priority = const Value.absent(),
    this.imageAsset = const Value.absent(),
    this.actionRoute = const Value.absent(),
    this.isActive = const Value.absent(),
  });
  IntelligenceCardsCompanion.insert({
    this.id = const Value.absent(),
    required String cardKey,
    required String title,
    this.subtitle = const Value.absent(),
    this.bodyText = const Value.absent(),
    required String cardType,
    required String trackingModes,
    this.phases = const Value.absent(),
    this.requiresFlags = const Value.absent(),
    this.excludesFlags = const Value.absent(),
    this.minCyclesLogged = const Value.absent(),
    this.priority = const Value.absent(),
    this.imageAsset = const Value.absent(),
    this.actionRoute = const Value.absent(),
    this.isActive = const Value.absent(),
  }) : cardKey = Value(cardKey),
       title = Value(title),
       cardType = Value(cardType),
       trackingModes = Value(trackingModes);
  static Insertable<IntelligenceCardData> custom({
    Expression<int>? id,
    Expression<String>? cardKey,
    Expression<String>? title,
    Expression<String>? subtitle,
    Expression<String>? bodyText,
    Expression<String>? cardType,
    Expression<String>? trackingModes,
    Expression<String>? phases,
    Expression<String>? requiresFlags,
    Expression<String>? excludesFlags,
    Expression<int>? minCyclesLogged,
    Expression<int>? priority,
    Expression<String>? imageAsset,
    Expression<String>? actionRoute,
    Expression<bool>? isActive,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (cardKey != null) 'card_key': cardKey,
      if (title != null) 'title': title,
      if (subtitle != null) 'subtitle': subtitle,
      if (bodyText != null) 'body_text': bodyText,
      if (cardType != null) 'card_type': cardType,
      if (trackingModes != null) 'tracking_modes': trackingModes,
      if (phases != null) 'phases': phases,
      if (requiresFlags != null) 'requires_flags': requiresFlags,
      if (excludesFlags != null) 'excludes_flags': excludesFlags,
      if (minCyclesLogged != null) 'min_cycles_logged': minCyclesLogged,
      if (priority != null) 'priority': priority,
      if (imageAsset != null) 'image_asset': imageAsset,
      if (actionRoute != null) 'action_route': actionRoute,
      if (isActive != null) 'is_active': isActive,
    });
  }

  IntelligenceCardsCompanion copyWith({
    Value<int>? id,
    Value<String>? cardKey,
    Value<String>? title,
    Value<String?>? subtitle,
    Value<String?>? bodyText,
    Value<String>? cardType,
    Value<String>? trackingModes,
    Value<String?>? phases,
    Value<String?>? requiresFlags,
    Value<String?>? excludesFlags,
    Value<int>? minCyclesLogged,
    Value<int>? priority,
    Value<String?>? imageAsset,
    Value<String?>? actionRoute,
    Value<bool>? isActive,
  }) {
    return IntelligenceCardsCompanion(
      id: id ?? this.id,
      cardKey: cardKey ?? this.cardKey,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      bodyText: bodyText ?? this.bodyText,
      cardType: cardType ?? this.cardType,
      trackingModes: trackingModes ?? this.trackingModes,
      phases: phases ?? this.phases,
      requiresFlags: requiresFlags ?? this.requiresFlags,
      excludesFlags: excludesFlags ?? this.excludesFlags,
      minCyclesLogged: minCyclesLogged ?? this.minCyclesLogged,
      priority: priority ?? this.priority,
      imageAsset: imageAsset ?? this.imageAsset,
      actionRoute: actionRoute ?? this.actionRoute,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (cardKey.present) {
      map['card_key'] = Variable<String>(cardKey.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (subtitle.present) {
      map['subtitle'] = Variable<String>(subtitle.value);
    }
    if (bodyText.present) {
      map['body_text'] = Variable<String>(bodyText.value);
    }
    if (cardType.present) {
      map['card_type'] = Variable<String>(cardType.value);
    }
    if (trackingModes.present) {
      map['tracking_modes'] = Variable<String>(trackingModes.value);
    }
    if (phases.present) {
      map['phases'] = Variable<String>(phases.value);
    }
    if (requiresFlags.present) {
      map['requires_flags'] = Variable<String>(requiresFlags.value);
    }
    if (excludesFlags.present) {
      map['excludes_flags'] = Variable<String>(excludesFlags.value);
    }
    if (minCyclesLogged.present) {
      map['min_cycles_logged'] = Variable<int>(minCyclesLogged.value);
    }
    if (priority.present) {
      map['priority'] = Variable<int>(priority.value);
    }
    if (imageAsset.present) {
      map['image_asset'] = Variable<String>(imageAsset.value);
    }
    if (actionRoute.present) {
      map['action_route'] = Variable<String>(actionRoute.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('IntelligenceCardsCompanion(')
          ..write('id: $id, ')
          ..write('cardKey: $cardKey, ')
          ..write('title: $title, ')
          ..write('subtitle: $subtitle, ')
          ..write('bodyText: $bodyText, ')
          ..write('cardType: $cardType, ')
          ..write('trackingModes: $trackingModes, ')
          ..write('phases: $phases, ')
          ..write('requiresFlags: $requiresFlags, ')
          ..write('excludesFlags: $excludesFlags, ')
          ..write('minCyclesLogged: $minCyclesLogged, ')
          ..write('priority: $priority, ')
          ..write('imageAsset: $imageAsset, ')
          ..write('actionRoute: $actionRoute, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }
}

class $DashboardCardFeedTable extends DashboardCardFeed
    with TableInfo<$DashboardCardFeedTable, DashboardCardFeedData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DashboardCardFeedTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _feedDateMeta = const VerificationMeta(
    'feedDate',
  );
  @override
  late final GeneratedColumn<DateTime> feedDate = GeneratedColumn<DateTime>(
    'feed_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cardKeyMeta = const VerificationMeta(
    'cardKey',
  );
  @override
  late final GeneratedColumn<String> cardKey = GeneratedColumn<String>(
    'card_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES intelligence_cards (card_key)',
    ),
  );
  static const VerificationMeta _displayRankMeta = const VerificationMeta(
    'displayRank',
  );
  @override
  late final GeneratedColumn<int> displayRank = GeneratedColumn<int>(
    'display_rank',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sectionMeta = const VerificationMeta(
    'section',
  );
  @override
  late final GeneratedColumn<String> section = GeneratedColumn<String>(
    'section',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dismissedMeta = const VerificationMeta(
    'dismissed',
  );
  @override
  late final GeneratedColumn<bool> dismissed = GeneratedColumn<bool>(
    'dismissed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("dismissed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _tappedMeta = const VerificationMeta('tapped');
  @override
  late final GeneratedColumn<bool> tapped = GeneratedColumn<bool>(
    'tapped',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("tapped" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _generatedAtMeta = const VerificationMeta(
    'generatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> generatedAt = GeneratedColumn<DateTime>(
    'generated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    feedDate,
    cardKey,
    displayRank,
    section,
    dismissed,
    tapped,
    generatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'dashboard_card_feed';
  @override
  VerificationContext validateIntegrity(
    Insertable<DashboardCardFeedData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('feed_date')) {
      context.handle(
        _feedDateMeta,
        feedDate.isAcceptableOrUnknown(data['feed_date']!, _feedDateMeta),
      );
    } else if (isInserting) {
      context.missing(_feedDateMeta);
    }
    if (data.containsKey('card_key')) {
      context.handle(
        _cardKeyMeta,
        cardKey.isAcceptableOrUnknown(data['card_key']!, _cardKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_cardKeyMeta);
    }
    if (data.containsKey('display_rank')) {
      context.handle(
        _displayRankMeta,
        displayRank.isAcceptableOrUnknown(
          data['display_rank']!,
          _displayRankMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_displayRankMeta);
    }
    if (data.containsKey('section')) {
      context.handle(
        _sectionMeta,
        section.isAcceptableOrUnknown(data['section']!, _sectionMeta),
      );
    } else if (isInserting) {
      context.missing(_sectionMeta);
    }
    if (data.containsKey('dismissed')) {
      context.handle(
        _dismissedMeta,
        dismissed.isAcceptableOrUnknown(data['dismissed']!, _dismissedMeta),
      );
    }
    if (data.containsKey('tapped')) {
      context.handle(
        _tappedMeta,
        tapped.isAcceptableOrUnknown(data['tapped']!, _tappedMeta),
      );
    }
    if (data.containsKey('generated_at')) {
      context.handle(
        _generatedAtMeta,
        generatedAt.isAcceptableOrUnknown(
          data['generated_at']!,
          _generatedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {feedDate, cardKey},
  ];
  @override
  DashboardCardFeedData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DashboardCardFeedData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      feedDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}feed_date'],
      )!,
      cardKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}card_key'],
      )!,
      displayRank: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}display_rank'],
      )!,
      section: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}section'],
      )!,
      dismissed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}dismissed'],
      )!,
      tapped: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}tapped'],
      )!,
      generatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}generated_at'],
      )!,
    );
  }

  @override
  $DashboardCardFeedTable createAlias(String alias) {
    return $DashboardCardFeedTable(attachedDatabase, alias);
  }
}

class DashboardCardFeedData extends DataClass
    implements Insertable<DashboardCardFeedData> {
  final int id;
  final DateTime feedDate;
  final String cardKey;
  final int displayRank;
  final String section;
  final bool dismissed;
  final bool tapped;
  final DateTime generatedAt;
  const DashboardCardFeedData({
    required this.id,
    required this.feedDate,
    required this.cardKey,
    required this.displayRank,
    required this.section,
    required this.dismissed,
    required this.tapped,
    required this.generatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['feed_date'] = Variable<DateTime>(feedDate);
    map['card_key'] = Variable<String>(cardKey);
    map['display_rank'] = Variable<int>(displayRank);
    map['section'] = Variable<String>(section);
    map['dismissed'] = Variable<bool>(dismissed);
    map['tapped'] = Variable<bool>(tapped);
    map['generated_at'] = Variable<DateTime>(generatedAt);
    return map;
  }

  DashboardCardFeedCompanion toCompanion(bool nullToAbsent) {
    return DashboardCardFeedCompanion(
      id: Value(id),
      feedDate: Value(feedDate),
      cardKey: Value(cardKey),
      displayRank: Value(displayRank),
      section: Value(section),
      dismissed: Value(dismissed),
      tapped: Value(tapped),
      generatedAt: Value(generatedAt),
    );
  }

  factory DashboardCardFeedData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DashboardCardFeedData(
      id: serializer.fromJson<int>(json['id']),
      feedDate: serializer.fromJson<DateTime>(json['feedDate']),
      cardKey: serializer.fromJson<String>(json['cardKey']),
      displayRank: serializer.fromJson<int>(json['displayRank']),
      section: serializer.fromJson<String>(json['section']),
      dismissed: serializer.fromJson<bool>(json['dismissed']),
      tapped: serializer.fromJson<bool>(json['tapped']),
      generatedAt: serializer.fromJson<DateTime>(json['generatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'feedDate': serializer.toJson<DateTime>(feedDate),
      'cardKey': serializer.toJson<String>(cardKey),
      'displayRank': serializer.toJson<int>(displayRank),
      'section': serializer.toJson<String>(section),
      'dismissed': serializer.toJson<bool>(dismissed),
      'tapped': serializer.toJson<bool>(tapped),
      'generatedAt': serializer.toJson<DateTime>(generatedAt),
    };
  }

  DashboardCardFeedData copyWith({
    int? id,
    DateTime? feedDate,
    String? cardKey,
    int? displayRank,
    String? section,
    bool? dismissed,
    bool? tapped,
    DateTime? generatedAt,
  }) => DashboardCardFeedData(
    id: id ?? this.id,
    feedDate: feedDate ?? this.feedDate,
    cardKey: cardKey ?? this.cardKey,
    displayRank: displayRank ?? this.displayRank,
    section: section ?? this.section,
    dismissed: dismissed ?? this.dismissed,
    tapped: tapped ?? this.tapped,
    generatedAt: generatedAt ?? this.generatedAt,
  );
  DashboardCardFeedData copyWithCompanion(DashboardCardFeedCompanion data) {
    return DashboardCardFeedData(
      id: data.id.present ? data.id.value : this.id,
      feedDate: data.feedDate.present ? data.feedDate.value : this.feedDate,
      cardKey: data.cardKey.present ? data.cardKey.value : this.cardKey,
      displayRank: data.displayRank.present
          ? data.displayRank.value
          : this.displayRank,
      section: data.section.present ? data.section.value : this.section,
      dismissed: data.dismissed.present ? data.dismissed.value : this.dismissed,
      tapped: data.tapped.present ? data.tapped.value : this.tapped,
      generatedAt: data.generatedAt.present
          ? data.generatedAt.value
          : this.generatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DashboardCardFeedData(')
          ..write('id: $id, ')
          ..write('feedDate: $feedDate, ')
          ..write('cardKey: $cardKey, ')
          ..write('displayRank: $displayRank, ')
          ..write('section: $section, ')
          ..write('dismissed: $dismissed, ')
          ..write('tapped: $tapped, ')
          ..write('generatedAt: $generatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    feedDate,
    cardKey,
    displayRank,
    section,
    dismissed,
    tapped,
    generatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DashboardCardFeedData &&
          other.id == this.id &&
          other.feedDate == this.feedDate &&
          other.cardKey == this.cardKey &&
          other.displayRank == this.displayRank &&
          other.section == this.section &&
          other.dismissed == this.dismissed &&
          other.tapped == this.tapped &&
          other.generatedAt == this.generatedAt);
}

class DashboardCardFeedCompanion
    extends UpdateCompanion<DashboardCardFeedData> {
  final Value<int> id;
  final Value<DateTime> feedDate;
  final Value<String> cardKey;
  final Value<int> displayRank;
  final Value<String> section;
  final Value<bool> dismissed;
  final Value<bool> tapped;
  final Value<DateTime> generatedAt;
  const DashboardCardFeedCompanion({
    this.id = const Value.absent(),
    this.feedDate = const Value.absent(),
    this.cardKey = const Value.absent(),
    this.displayRank = const Value.absent(),
    this.section = const Value.absent(),
    this.dismissed = const Value.absent(),
    this.tapped = const Value.absent(),
    this.generatedAt = const Value.absent(),
  });
  DashboardCardFeedCompanion.insert({
    this.id = const Value.absent(),
    required DateTime feedDate,
    required String cardKey,
    required int displayRank,
    required String section,
    this.dismissed = const Value.absent(),
    this.tapped = const Value.absent(),
    this.generatedAt = const Value.absent(),
  }) : feedDate = Value(feedDate),
       cardKey = Value(cardKey),
       displayRank = Value(displayRank),
       section = Value(section);
  static Insertable<DashboardCardFeedData> custom({
    Expression<int>? id,
    Expression<DateTime>? feedDate,
    Expression<String>? cardKey,
    Expression<int>? displayRank,
    Expression<String>? section,
    Expression<bool>? dismissed,
    Expression<bool>? tapped,
    Expression<DateTime>? generatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (feedDate != null) 'feed_date': feedDate,
      if (cardKey != null) 'card_key': cardKey,
      if (displayRank != null) 'display_rank': displayRank,
      if (section != null) 'section': section,
      if (dismissed != null) 'dismissed': dismissed,
      if (tapped != null) 'tapped': tapped,
      if (generatedAt != null) 'generated_at': generatedAt,
    });
  }

  DashboardCardFeedCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? feedDate,
    Value<String>? cardKey,
    Value<int>? displayRank,
    Value<String>? section,
    Value<bool>? dismissed,
    Value<bool>? tapped,
    Value<DateTime>? generatedAt,
  }) {
    return DashboardCardFeedCompanion(
      id: id ?? this.id,
      feedDate: feedDate ?? this.feedDate,
      cardKey: cardKey ?? this.cardKey,
      displayRank: displayRank ?? this.displayRank,
      section: section ?? this.section,
      dismissed: dismissed ?? this.dismissed,
      tapped: tapped ?? this.tapped,
      generatedAt: generatedAt ?? this.generatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (feedDate.present) {
      map['feed_date'] = Variable<DateTime>(feedDate.value);
    }
    if (cardKey.present) {
      map['card_key'] = Variable<String>(cardKey.value);
    }
    if (displayRank.present) {
      map['display_rank'] = Variable<int>(displayRank.value);
    }
    if (section.present) {
      map['section'] = Variable<String>(section.value);
    }
    if (dismissed.present) {
      map['dismissed'] = Variable<bool>(dismissed.value);
    }
    if (tapped.present) {
      map['tapped'] = Variable<bool>(tapped.value);
    }
    if (generatedAt.present) {
      map['generated_at'] = Variable<DateTime>(generatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DashboardCardFeedCompanion(')
          ..write('id: $id, ')
          ..write('feedDate: $feedDate, ')
          ..write('cardKey: $cardKey, ')
          ..write('displayRank: $displayRank, ')
          ..write('section: $section, ')
          ..write('dismissed: $dismissed, ')
          ..write('tapped: $tapped, ')
          ..write('generatedAt: $generatedAt')
          ..write(')'))
        .toString();
  }
}

class $InsightsCacheTable extends InsightsCache
    with TableInfo<$InsightsCacheTable, InsightsCacheData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InsightsCacheTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _computedAtMeta = const VerificationMeta(
    'computedAt',
  );
  @override
  late final GeneratedColumn<DateTime> computedAt = GeneratedColumn<DateTime>(
    'computed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cyclesAnalyzedMeta = const VerificationMeta(
    'cyclesAnalyzed',
  );
  @override
  late final GeneratedColumn<int> cyclesAnalyzed = GeneratedColumn<int>(
    'cycles_analyzed',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _avgCycleLengthMeta = const VerificationMeta(
    'avgCycleLength',
  );
  @override
  late final GeneratedColumn<double> avgCycleLength = GeneratedColumn<double>(
    'avg_cycle_length',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _avgPeriodLengthMeta = const VerificationMeta(
    'avgPeriodLength',
  );
  @override
  late final GeneratedColumn<double> avgPeriodLength = GeneratedColumn<double>(
    'avg_period_length',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cycleLengthTrendMeta = const VerificationMeta(
    'cycleLengthTrend',
  );
  @override
  late final GeneratedColumn<String> cycleLengthTrend = GeneratedColumn<String>(
    'cycle_length_trend',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _periodLengthTrendMeta = const VerificationMeta(
    'periodLengthTrend',
  );
  @override
  late final GeneratedColumn<String> periodLengthTrend =
      GeneratedColumn<String>(
        'period_length_trend',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _topSymptomsJsonMeta = const VerificationMeta(
    'topSymptomsJson',
  );
  @override
  late final GeneratedColumn<String> topSymptomsJson = GeneratedColumn<String>(
    'top_symptoms_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _symptomPhaseMapJsonMeta =
      const VerificationMeta('symptomPhaseMapJson');
  @override
  late final GeneratedColumn<String> symptomPhaseMapJson =
      GeneratedColumn<String>(
        'symptom_phase_map_json',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _moodDistributionJsonMeta =
      const VerificationMeta('moodDistributionJson');
  @override
  late final GeneratedColumn<String> moodDistributionJson =
      GeneratedColumn<String>(
        'mood_distribution_json',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _moodPhaseMapJsonMeta = const VerificationMeta(
    'moodPhaseMapJson',
  );
  @override
  late final GeneratedColumn<String> moodPhaseMapJson = GeneratedColumn<String>(
    'mood_phase_map_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pmsPatternDetectedMeta =
      const VerificationMeta('pmsPatternDetected');
  @override
  late final GeneratedColumn<bool> pmsPatternDetected = GeneratedColumn<bool>(
    'pms_pattern_detected',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("pms_pattern_detected" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _pmsPatternTextMeta = const VerificationMeta(
    'pmsPatternText',
  );
  @override
  late final GeneratedColumn<String> pmsPatternText = GeneratedColumn<String>(
    'pms_pattern_text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _irregularCyclesCountMeta =
      const VerificationMeta('irregularCyclesCount');
  @override
  late final GeneratedColumn<int> irregularCyclesCount = GeneratedColumn<int>(
    'irregular_cycles_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _validUntilMeta = const VerificationMeta(
    'validUntil',
  );
  @override
  late final GeneratedColumn<DateTime> validUntil = GeneratedColumn<DateTime>(
    'valid_until',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    computedAt,
    cyclesAnalyzed,
    avgCycleLength,
    avgPeriodLength,
    cycleLengthTrend,
    periodLengthTrend,
    topSymptomsJson,
    symptomPhaseMapJson,
    moodDistributionJson,
    moodPhaseMapJson,
    pmsPatternDetected,
    pmsPatternText,
    irregularCyclesCount,
    validUntil,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'insights_cache';
  @override
  VerificationContext validateIntegrity(
    Insertable<InsightsCacheData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('computed_at')) {
      context.handle(
        _computedAtMeta,
        computedAt.isAcceptableOrUnknown(data['computed_at']!, _computedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_computedAtMeta);
    }
    if (data.containsKey('cycles_analyzed')) {
      context.handle(
        _cyclesAnalyzedMeta,
        cyclesAnalyzed.isAcceptableOrUnknown(
          data['cycles_analyzed']!,
          _cyclesAnalyzedMeta,
        ),
      );
    }
    if (data.containsKey('avg_cycle_length')) {
      context.handle(
        _avgCycleLengthMeta,
        avgCycleLength.isAcceptableOrUnknown(
          data['avg_cycle_length']!,
          _avgCycleLengthMeta,
        ),
      );
    }
    if (data.containsKey('avg_period_length')) {
      context.handle(
        _avgPeriodLengthMeta,
        avgPeriodLength.isAcceptableOrUnknown(
          data['avg_period_length']!,
          _avgPeriodLengthMeta,
        ),
      );
    }
    if (data.containsKey('cycle_length_trend')) {
      context.handle(
        _cycleLengthTrendMeta,
        cycleLengthTrend.isAcceptableOrUnknown(
          data['cycle_length_trend']!,
          _cycleLengthTrendMeta,
        ),
      );
    }
    if (data.containsKey('period_length_trend')) {
      context.handle(
        _periodLengthTrendMeta,
        periodLengthTrend.isAcceptableOrUnknown(
          data['period_length_trend']!,
          _periodLengthTrendMeta,
        ),
      );
    }
    if (data.containsKey('top_symptoms_json')) {
      context.handle(
        _topSymptomsJsonMeta,
        topSymptomsJson.isAcceptableOrUnknown(
          data['top_symptoms_json']!,
          _topSymptomsJsonMeta,
        ),
      );
    }
    if (data.containsKey('symptom_phase_map_json')) {
      context.handle(
        _symptomPhaseMapJsonMeta,
        symptomPhaseMapJson.isAcceptableOrUnknown(
          data['symptom_phase_map_json']!,
          _symptomPhaseMapJsonMeta,
        ),
      );
    }
    if (data.containsKey('mood_distribution_json')) {
      context.handle(
        _moodDistributionJsonMeta,
        moodDistributionJson.isAcceptableOrUnknown(
          data['mood_distribution_json']!,
          _moodDistributionJsonMeta,
        ),
      );
    }
    if (data.containsKey('mood_phase_map_json')) {
      context.handle(
        _moodPhaseMapJsonMeta,
        moodPhaseMapJson.isAcceptableOrUnknown(
          data['mood_phase_map_json']!,
          _moodPhaseMapJsonMeta,
        ),
      );
    }
    if (data.containsKey('pms_pattern_detected')) {
      context.handle(
        _pmsPatternDetectedMeta,
        pmsPatternDetected.isAcceptableOrUnknown(
          data['pms_pattern_detected']!,
          _pmsPatternDetectedMeta,
        ),
      );
    }
    if (data.containsKey('pms_pattern_text')) {
      context.handle(
        _pmsPatternTextMeta,
        pmsPatternText.isAcceptableOrUnknown(
          data['pms_pattern_text']!,
          _pmsPatternTextMeta,
        ),
      );
    }
    if (data.containsKey('irregular_cycles_count')) {
      context.handle(
        _irregularCyclesCountMeta,
        irregularCyclesCount.isAcceptableOrUnknown(
          data['irregular_cycles_count']!,
          _irregularCyclesCountMeta,
        ),
      );
    }
    if (data.containsKey('valid_until')) {
      context.handle(
        _validUntilMeta,
        validUntil.isAcceptableOrUnknown(data['valid_until']!, _validUntilMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InsightsCacheData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InsightsCacheData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      computedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}computed_at'],
      )!,
      cyclesAnalyzed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cycles_analyzed'],
      )!,
      avgCycleLength: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}avg_cycle_length'],
      ),
      avgPeriodLength: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}avg_period_length'],
      ),
      cycleLengthTrend: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cycle_length_trend'],
      ),
      periodLengthTrend: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}period_length_trend'],
      ),
      topSymptomsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}top_symptoms_json'],
      ),
      symptomPhaseMapJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}symptom_phase_map_json'],
      ),
      moodDistributionJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mood_distribution_json'],
      ),
      moodPhaseMapJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mood_phase_map_json'],
      ),
      pmsPatternDetected: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}pms_pattern_detected'],
      )!,
      pmsPatternText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pms_pattern_text'],
      ),
      irregularCyclesCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}irregular_cycles_count'],
      )!,
      validUntil: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}valid_until'],
      ),
    );
  }

  @override
  $InsightsCacheTable createAlias(String alias) {
    return $InsightsCacheTable(attachedDatabase, alias);
  }
}

class InsightsCacheData extends DataClass
    implements Insertable<InsightsCacheData> {
  final int id;
  final DateTime computedAt;
  final int cyclesAnalyzed;
  final double? avgCycleLength;
  final double? avgPeriodLength;
  final String? cycleLengthTrend;
  final String? periodLengthTrend;
  final String? topSymptomsJson;
  final String? symptomPhaseMapJson;
  final String? moodDistributionJson;
  final String? moodPhaseMapJson;
  final bool pmsPatternDetected;
  final String? pmsPatternText;
  final int irregularCyclesCount;
  final DateTime? validUntil;
  const InsightsCacheData({
    required this.id,
    required this.computedAt,
    required this.cyclesAnalyzed,
    this.avgCycleLength,
    this.avgPeriodLength,
    this.cycleLengthTrend,
    this.periodLengthTrend,
    this.topSymptomsJson,
    this.symptomPhaseMapJson,
    this.moodDistributionJson,
    this.moodPhaseMapJson,
    required this.pmsPatternDetected,
    this.pmsPatternText,
    required this.irregularCyclesCount,
    this.validUntil,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['computed_at'] = Variable<DateTime>(computedAt);
    map['cycles_analyzed'] = Variable<int>(cyclesAnalyzed);
    if (!nullToAbsent || avgCycleLength != null) {
      map['avg_cycle_length'] = Variable<double>(avgCycleLength);
    }
    if (!nullToAbsent || avgPeriodLength != null) {
      map['avg_period_length'] = Variable<double>(avgPeriodLength);
    }
    if (!nullToAbsent || cycleLengthTrend != null) {
      map['cycle_length_trend'] = Variable<String>(cycleLengthTrend);
    }
    if (!nullToAbsent || periodLengthTrend != null) {
      map['period_length_trend'] = Variable<String>(periodLengthTrend);
    }
    if (!nullToAbsent || topSymptomsJson != null) {
      map['top_symptoms_json'] = Variable<String>(topSymptomsJson);
    }
    if (!nullToAbsent || symptomPhaseMapJson != null) {
      map['symptom_phase_map_json'] = Variable<String>(symptomPhaseMapJson);
    }
    if (!nullToAbsent || moodDistributionJson != null) {
      map['mood_distribution_json'] = Variable<String>(moodDistributionJson);
    }
    if (!nullToAbsent || moodPhaseMapJson != null) {
      map['mood_phase_map_json'] = Variable<String>(moodPhaseMapJson);
    }
    map['pms_pattern_detected'] = Variable<bool>(pmsPatternDetected);
    if (!nullToAbsent || pmsPatternText != null) {
      map['pms_pattern_text'] = Variable<String>(pmsPatternText);
    }
    map['irregular_cycles_count'] = Variable<int>(irregularCyclesCount);
    if (!nullToAbsent || validUntil != null) {
      map['valid_until'] = Variable<DateTime>(validUntil);
    }
    return map;
  }

  InsightsCacheCompanion toCompanion(bool nullToAbsent) {
    return InsightsCacheCompanion(
      id: Value(id),
      computedAt: Value(computedAt),
      cyclesAnalyzed: Value(cyclesAnalyzed),
      avgCycleLength: avgCycleLength == null && nullToAbsent
          ? const Value.absent()
          : Value(avgCycleLength),
      avgPeriodLength: avgPeriodLength == null && nullToAbsent
          ? const Value.absent()
          : Value(avgPeriodLength),
      cycleLengthTrend: cycleLengthTrend == null && nullToAbsent
          ? const Value.absent()
          : Value(cycleLengthTrend),
      periodLengthTrend: periodLengthTrend == null && nullToAbsent
          ? const Value.absent()
          : Value(periodLengthTrend),
      topSymptomsJson: topSymptomsJson == null && nullToAbsent
          ? const Value.absent()
          : Value(topSymptomsJson),
      symptomPhaseMapJson: symptomPhaseMapJson == null && nullToAbsent
          ? const Value.absent()
          : Value(symptomPhaseMapJson),
      moodDistributionJson: moodDistributionJson == null && nullToAbsent
          ? const Value.absent()
          : Value(moodDistributionJson),
      moodPhaseMapJson: moodPhaseMapJson == null && nullToAbsent
          ? const Value.absent()
          : Value(moodPhaseMapJson),
      pmsPatternDetected: Value(pmsPatternDetected),
      pmsPatternText: pmsPatternText == null && nullToAbsent
          ? const Value.absent()
          : Value(pmsPatternText),
      irregularCyclesCount: Value(irregularCyclesCount),
      validUntil: validUntil == null && nullToAbsent
          ? const Value.absent()
          : Value(validUntil),
    );
  }

  factory InsightsCacheData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InsightsCacheData(
      id: serializer.fromJson<int>(json['id']),
      computedAt: serializer.fromJson<DateTime>(json['computedAt']),
      cyclesAnalyzed: serializer.fromJson<int>(json['cyclesAnalyzed']),
      avgCycleLength: serializer.fromJson<double?>(json['avgCycleLength']),
      avgPeriodLength: serializer.fromJson<double?>(json['avgPeriodLength']),
      cycleLengthTrend: serializer.fromJson<String?>(json['cycleLengthTrend']),
      periodLengthTrend: serializer.fromJson<String?>(
        json['periodLengthTrend'],
      ),
      topSymptomsJson: serializer.fromJson<String?>(json['topSymptomsJson']),
      symptomPhaseMapJson: serializer.fromJson<String?>(
        json['symptomPhaseMapJson'],
      ),
      moodDistributionJson: serializer.fromJson<String?>(
        json['moodDistributionJson'],
      ),
      moodPhaseMapJson: serializer.fromJson<String?>(json['moodPhaseMapJson']),
      pmsPatternDetected: serializer.fromJson<bool>(json['pmsPatternDetected']),
      pmsPatternText: serializer.fromJson<String?>(json['pmsPatternText']),
      irregularCyclesCount: serializer.fromJson<int>(
        json['irregularCyclesCount'],
      ),
      validUntil: serializer.fromJson<DateTime?>(json['validUntil']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'computedAt': serializer.toJson<DateTime>(computedAt),
      'cyclesAnalyzed': serializer.toJson<int>(cyclesAnalyzed),
      'avgCycleLength': serializer.toJson<double?>(avgCycleLength),
      'avgPeriodLength': serializer.toJson<double?>(avgPeriodLength),
      'cycleLengthTrend': serializer.toJson<String?>(cycleLengthTrend),
      'periodLengthTrend': serializer.toJson<String?>(periodLengthTrend),
      'topSymptomsJson': serializer.toJson<String?>(topSymptomsJson),
      'symptomPhaseMapJson': serializer.toJson<String?>(symptomPhaseMapJson),
      'moodDistributionJson': serializer.toJson<String?>(moodDistributionJson),
      'moodPhaseMapJson': serializer.toJson<String?>(moodPhaseMapJson),
      'pmsPatternDetected': serializer.toJson<bool>(pmsPatternDetected),
      'pmsPatternText': serializer.toJson<String?>(pmsPatternText),
      'irregularCyclesCount': serializer.toJson<int>(irregularCyclesCount),
      'validUntil': serializer.toJson<DateTime?>(validUntil),
    };
  }

  InsightsCacheData copyWith({
    int? id,
    DateTime? computedAt,
    int? cyclesAnalyzed,
    Value<double?> avgCycleLength = const Value.absent(),
    Value<double?> avgPeriodLength = const Value.absent(),
    Value<String?> cycleLengthTrend = const Value.absent(),
    Value<String?> periodLengthTrend = const Value.absent(),
    Value<String?> topSymptomsJson = const Value.absent(),
    Value<String?> symptomPhaseMapJson = const Value.absent(),
    Value<String?> moodDistributionJson = const Value.absent(),
    Value<String?> moodPhaseMapJson = const Value.absent(),
    bool? pmsPatternDetected,
    Value<String?> pmsPatternText = const Value.absent(),
    int? irregularCyclesCount,
    Value<DateTime?> validUntil = const Value.absent(),
  }) => InsightsCacheData(
    id: id ?? this.id,
    computedAt: computedAt ?? this.computedAt,
    cyclesAnalyzed: cyclesAnalyzed ?? this.cyclesAnalyzed,
    avgCycleLength: avgCycleLength.present
        ? avgCycleLength.value
        : this.avgCycleLength,
    avgPeriodLength: avgPeriodLength.present
        ? avgPeriodLength.value
        : this.avgPeriodLength,
    cycleLengthTrend: cycleLengthTrend.present
        ? cycleLengthTrend.value
        : this.cycleLengthTrend,
    periodLengthTrend: periodLengthTrend.present
        ? periodLengthTrend.value
        : this.periodLengthTrend,
    topSymptomsJson: topSymptomsJson.present
        ? topSymptomsJson.value
        : this.topSymptomsJson,
    symptomPhaseMapJson: symptomPhaseMapJson.present
        ? symptomPhaseMapJson.value
        : this.symptomPhaseMapJson,
    moodDistributionJson: moodDistributionJson.present
        ? moodDistributionJson.value
        : this.moodDistributionJson,
    moodPhaseMapJson: moodPhaseMapJson.present
        ? moodPhaseMapJson.value
        : this.moodPhaseMapJson,
    pmsPatternDetected: pmsPatternDetected ?? this.pmsPatternDetected,
    pmsPatternText: pmsPatternText.present
        ? pmsPatternText.value
        : this.pmsPatternText,
    irregularCyclesCount: irregularCyclesCount ?? this.irregularCyclesCount,
    validUntil: validUntil.present ? validUntil.value : this.validUntil,
  );
  InsightsCacheData copyWithCompanion(InsightsCacheCompanion data) {
    return InsightsCacheData(
      id: data.id.present ? data.id.value : this.id,
      computedAt: data.computedAt.present
          ? data.computedAt.value
          : this.computedAt,
      cyclesAnalyzed: data.cyclesAnalyzed.present
          ? data.cyclesAnalyzed.value
          : this.cyclesAnalyzed,
      avgCycleLength: data.avgCycleLength.present
          ? data.avgCycleLength.value
          : this.avgCycleLength,
      avgPeriodLength: data.avgPeriodLength.present
          ? data.avgPeriodLength.value
          : this.avgPeriodLength,
      cycleLengthTrend: data.cycleLengthTrend.present
          ? data.cycleLengthTrend.value
          : this.cycleLengthTrend,
      periodLengthTrend: data.periodLengthTrend.present
          ? data.periodLengthTrend.value
          : this.periodLengthTrend,
      topSymptomsJson: data.topSymptomsJson.present
          ? data.topSymptomsJson.value
          : this.topSymptomsJson,
      symptomPhaseMapJson: data.symptomPhaseMapJson.present
          ? data.symptomPhaseMapJson.value
          : this.symptomPhaseMapJson,
      moodDistributionJson: data.moodDistributionJson.present
          ? data.moodDistributionJson.value
          : this.moodDistributionJson,
      moodPhaseMapJson: data.moodPhaseMapJson.present
          ? data.moodPhaseMapJson.value
          : this.moodPhaseMapJson,
      pmsPatternDetected: data.pmsPatternDetected.present
          ? data.pmsPatternDetected.value
          : this.pmsPatternDetected,
      pmsPatternText: data.pmsPatternText.present
          ? data.pmsPatternText.value
          : this.pmsPatternText,
      irregularCyclesCount: data.irregularCyclesCount.present
          ? data.irregularCyclesCount.value
          : this.irregularCyclesCount,
      validUntil: data.validUntil.present
          ? data.validUntil.value
          : this.validUntil,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InsightsCacheData(')
          ..write('id: $id, ')
          ..write('computedAt: $computedAt, ')
          ..write('cyclesAnalyzed: $cyclesAnalyzed, ')
          ..write('avgCycleLength: $avgCycleLength, ')
          ..write('avgPeriodLength: $avgPeriodLength, ')
          ..write('cycleLengthTrend: $cycleLengthTrend, ')
          ..write('periodLengthTrend: $periodLengthTrend, ')
          ..write('topSymptomsJson: $topSymptomsJson, ')
          ..write('symptomPhaseMapJson: $symptomPhaseMapJson, ')
          ..write('moodDistributionJson: $moodDistributionJson, ')
          ..write('moodPhaseMapJson: $moodPhaseMapJson, ')
          ..write('pmsPatternDetected: $pmsPatternDetected, ')
          ..write('pmsPatternText: $pmsPatternText, ')
          ..write('irregularCyclesCount: $irregularCyclesCount, ')
          ..write('validUntil: $validUntil')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    computedAt,
    cyclesAnalyzed,
    avgCycleLength,
    avgPeriodLength,
    cycleLengthTrend,
    periodLengthTrend,
    topSymptomsJson,
    symptomPhaseMapJson,
    moodDistributionJson,
    moodPhaseMapJson,
    pmsPatternDetected,
    pmsPatternText,
    irregularCyclesCount,
    validUntil,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InsightsCacheData &&
          other.id == this.id &&
          other.computedAt == this.computedAt &&
          other.cyclesAnalyzed == this.cyclesAnalyzed &&
          other.avgCycleLength == this.avgCycleLength &&
          other.avgPeriodLength == this.avgPeriodLength &&
          other.cycleLengthTrend == this.cycleLengthTrend &&
          other.periodLengthTrend == this.periodLengthTrend &&
          other.topSymptomsJson == this.topSymptomsJson &&
          other.symptomPhaseMapJson == this.symptomPhaseMapJson &&
          other.moodDistributionJson == this.moodDistributionJson &&
          other.moodPhaseMapJson == this.moodPhaseMapJson &&
          other.pmsPatternDetected == this.pmsPatternDetected &&
          other.pmsPatternText == this.pmsPatternText &&
          other.irregularCyclesCount == this.irregularCyclesCount &&
          other.validUntil == this.validUntil);
}

class InsightsCacheCompanion extends UpdateCompanion<InsightsCacheData> {
  final Value<int> id;
  final Value<DateTime> computedAt;
  final Value<int> cyclesAnalyzed;
  final Value<double?> avgCycleLength;
  final Value<double?> avgPeriodLength;
  final Value<String?> cycleLengthTrend;
  final Value<String?> periodLengthTrend;
  final Value<String?> topSymptomsJson;
  final Value<String?> symptomPhaseMapJson;
  final Value<String?> moodDistributionJson;
  final Value<String?> moodPhaseMapJson;
  final Value<bool> pmsPatternDetected;
  final Value<String?> pmsPatternText;
  final Value<int> irregularCyclesCount;
  final Value<DateTime?> validUntil;
  const InsightsCacheCompanion({
    this.id = const Value.absent(),
    this.computedAt = const Value.absent(),
    this.cyclesAnalyzed = const Value.absent(),
    this.avgCycleLength = const Value.absent(),
    this.avgPeriodLength = const Value.absent(),
    this.cycleLengthTrend = const Value.absent(),
    this.periodLengthTrend = const Value.absent(),
    this.topSymptomsJson = const Value.absent(),
    this.symptomPhaseMapJson = const Value.absent(),
    this.moodDistributionJson = const Value.absent(),
    this.moodPhaseMapJson = const Value.absent(),
    this.pmsPatternDetected = const Value.absent(),
    this.pmsPatternText = const Value.absent(),
    this.irregularCyclesCount = const Value.absent(),
    this.validUntil = const Value.absent(),
  });
  InsightsCacheCompanion.insert({
    this.id = const Value.absent(),
    required DateTime computedAt,
    this.cyclesAnalyzed = const Value.absent(),
    this.avgCycleLength = const Value.absent(),
    this.avgPeriodLength = const Value.absent(),
    this.cycleLengthTrend = const Value.absent(),
    this.periodLengthTrend = const Value.absent(),
    this.topSymptomsJson = const Value.absent(),
    this.symptomPhaseMapJson = const Value.absent(),
    this.moodDistributionJson = const Value.absent(),
    this.moodPhaseMapJson = const Value.absent(),
    this.pmsPatternDetected = const Value.absent(),
    this.pmsPatternText = const Value.absent(),
    this.irregularCyclesCount = const Value.absent(),
    this.validUntil = const Value.absent(),
  }) : computedAt = Value(computedAt);
  static Insertable<InsightsCacheData> custom({
    Expression<int>? id,
    Expression<DateTime>? computedAt,
    Expression<int>? cyclesAnalyzed,
    Expression<double>? avgCycleLength,
    Expression<double>? avgPeriodLength,
    Expression<String>? cycleLengthTrend,
    Expression<String>? periodLengthTrend,
    Expression<String>? topSymptomsJson,
    Expression<String>? symptomPhaseMapJson,
    Expression<String>? moodDistributionJson,
    Expression<String>? moodPhaseMapJson,
    Expression<bool>? pmsPatternDetected,
    Expression<String>? pmsPatternText,
    Expression<int>? irregularCyclesCount,
    Expression<DateTime>? validUntil,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (computedAt != null) 'computed_at': computedAt,
      if (cyclesAnalyzed != null) 'cycles_analyzed': cyclesAnalyzed,
      if (avgCycleLength != null) 'avg_cycle_length': avgCycleLength,
      if (avgPeriodLength != null) 'avg_period_length': avgPeriodLength,
      if (cycleLengthTrend != null) 'cycle_length_trend': cycleLengthTrend,
      if (periodLengthTrend != null) 'period_length_trend': periodLengthTrend,
      if (topSymptomsJson != null) 'top_symptoms_json': topSymptomsJson,
      if (symptomPhaseMapJson != null)
        'symptom_phase_map_json': symptomPhaseMapJson,
      if (moodDistributionJson != null)
        'mood_distribution_json': moodDistributionJson,
      if (moodPhaseMapJson != null) 'mood_phase_map_json': moodPhaseMapJson,
      if (pmsPatternDetected != null)
        'pms_pattern_detected': pmsPatternDetected,
      if (pmsPatternText != null) 'pms_pattern_text': pmsPatternText,
      if (irregularCyclesCount != null)
        'irregular_cycles_count': irregularCyclesCount,
      if (validUntil != null) 'valid_until': validUntil,
    });
  }

  InsightsCacheCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? computedAt,
    Value<int>? cyclesAnalyzed,
    Value<double?>? avgCycleLength,
    Value<double?>? avgPeriodLength,
    Value<String?>? cycleLengthTrend,
    Value<String?>? periodLengthTrend,
    Value<String?>? topSymptomsJson,
    Value<String?>? symptomPhaseMapJson,
    Value<String?>? moodDistributionJson,
    Value<String?>? moodPhaseMapJson,
    Value<bool>? pmsPatternDetected,
    Value<String?>? pmsPatternText,
    Value<int>? irregularCyclesCount,
    Value<DateTime?>? validUntil,
  }) {
    return InsightsCacheCompanion(
      id: id ?? this.id,
      computedAt: computedAt ?? this.computedAt,
      cyclesAnalyzed: cyclesAnalyzed ?? this.cyclesAnalyzed,
      avgCycleLength: avgCycleLength ?? this.avgCycleLength,
      avgPeriodLength: avgPeriodLength ?? this.avgPeriodLength,
      cycleLengthTrend: cycleLengthTrend ?? this.cycleLengthTrend,
      periodLengthTrend: periodLengthTrend ?? this.periodLengthTrend,
      topSymptomsJson: topSymptomsJson ?? this.topSymptomsJson,
      symptomPhaseMapJson: symptomPhaseMapJson ?? this.symptomPhaseMapJson,
      moodDistributionJson: moodDistributionJson ?? this.moodDistributionJson,
      moodPhaseMapJson: moodPhaseMapJson ?? this.moodPhaseMapJson,
      pmsPatternDetected: pmsPatternDetected ?? this.pmsPatternDetected,
      pmsPatternText: pmsPatternText ?? this.pmsPatternText,
      irregularCyclesCount: irregularCyclesCount ?? this.irregularCyclesCount,
      validUntil: validUntil ?? this.validUntil,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (computedAt.present) {
      map['computed_at'] = Variable<DateTime>(computedAt.value);
    }
    if (cyclesAnalyzed.present) {
      map['cycles_analyzed'] = Variable<int>(cyclesAnalyzed.value);
    }
    if (avgCycleLength.present) {
      map['avg_cycle_length'] = Variable<double>(avgCycleLength.value);
    }
    if (avgPeriodLength.present) {
      map['avg_period_length'] = Variable<double>(avgPeriodLength.value);
    }
    if (cycleLengthTrend.present) {
      map['cycle_length_trend'] = Variable<String>(cycleLengthTrend.value);
    }
    if (periodLengthTrend.present) {
      map['period_length_trend'] = Variable<String>(periodLengthTrend.value);
    }
    if (topSymptomsJson.present) {
      map['top_symptoms_json'] = Variable<String>(topSymptomsJson.value);
    }
    if (symptomPhaseMapJson.present) {
      map['symptom_phase_map_json'] = Variable<String>(
        symptomPhaseMapJson.value,
      );
    }
    if (moodDistributionJson.present) {
      map['mood_distribution_json'] = Variable<String>(
        moodDistributionJson.value,
      );
    }
    if (moodPhaseMapJson.present) {
      map['mood_phase_map_json'] = Variable<String>(moodPhaseMapJson.value);
    }
    if (pmsPatternDetected.present) {
      map['pms_pattern_detected'] = Variable<bool>(pmsPatternDetected.value);
    }
    if (pmsPatternText.present) {
      map['pms_pattern_text'] = Variable<String>(pmsPatternText.value);
    }
    if (irregularCyclesCount.present) {
      map['irregular_cycles_count'] = Variable<int>(irregularCyclesCount.value);
    }
    if (validUntil.present) {
      map['valid_until'] = Variable<DateTime>(validUntil.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InsightsCacheCompanion(')
          ..write('id: $id, ')
          ..write('computedAt: $computedAt, ')
          ..write('cyclesAnalyzed: $cyclesAnalyzed, ')
          ..write('avgCycleLength: $avgCycleLength, ')
          ..write('avgPeriodLength: $avgPeriodLength, ')
          ..write('cycleLengthTrend: $cycleLengthTrend, ')
          ..write('periodLengthTrend: $periodLengthTrend, ')
          ..write('topSymptomsJson: $topSymptomsJson, ')
          ..write('symptomPhaseMapJson: $symptomPhaseMapJson, ')
          ..write('moodDistributionJson: $moodDistributionJson, ')
          ..write('moodPhaseMapJson: $moodPhaseMapJson, ')
          ..write('pmsPatternDetected: $pmsPatternDetected, ')
          ..write('pmsPatternText: $pmsPatternText, ')
          ..write('irregularCyclesCount: $irregularCyclesCount, ')
          ..write('validUntil: $validUntil')
          ..write(')'))
        .toString();
  }
}

class $ScheduledNotificationsTable extends ScheduledNotifications
    with TableInfo<$ScheduledNotificationsTable, ScheduledNotificationData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ScheduledNotificationsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _osNotificationIdMeta = const VerificationMeta(
    'osNotificationId',
  );
  @override
  late final GeneratedColumn<int> osNotificationId = GeneratedColumn<int>(
    'os_notification_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _reminderIdMeta = const VerificationMeta(
    'reminderId',
  );
  @override
  late final GeneratedColumn<int> reminderId = GeneratedColumn<int>(
    'reminder_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES reminders (id)',
    ),
  );
  static const VerificationMeta _firesAtMeta = const VerificationMeta(
    'firesAt',
  );
  @override
  late final GeneratedColumn<DateTime> firesAt = GeneratedColumn<DateTime>(
    'fires_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deliveredMeta = const VerificationMeta(
    'delivered',
  );
  @override
  late final GeneratedColumn<bool> delivered = GeneratedColumn<bool>(
    'delivered',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("delivered" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _cancelledMeta = const VerificationMeta(
    'cancelled',
  );
  @override
  late final GeneratedColumn<bool> cancelled = GeneratedColumn<bool>(
    'cancelled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("cancelled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    osNotificationId,
    reminderId,
    firesAt,
    payloadJson,
    delivered,
    cancelled,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'scheduled_notifications';
  @override
  VerificationContext validateIntegrity(
    Insertable<ScheduledNotificationData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('os_notification_id')) {
      context.handle(
        _osNotificationIdMeta,
        osNotificationId.isAcceptableOrUnknown(
          data['os_notification_id']!,
          _osNotificationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_osNotificationIdMeta);
    }
    if (data.containsKey('reminder_id')) {
      context.handle(
        _reminderIdMeta,
        reminderId.isAcceptableOrUnknown(data['reminder_id']!, _reminderIdMeta),
      );
    } else if (isInserting) {
      context.missing(_reminderIdMeta);
    }
    if (data.containsKey('fires_at')) {
      context.handle(
        _firesAtMeta,
        firesAt.isAcceptableOrUnknown(data['fires_at']!, _firesAtMeta),
      );
    } else if (isInserting) {
      context.missing(_firesAtMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    }
    if (data.containsKey('delivered')) {
      context.handle(
        _deliveredMeta,
        delivered.isAcceptableOrUnknown(data['delivered']!, _deliveredMeta),
      );
    }
    if (data.containsKey('cancelled')) {
      context.handle(
        _cancelledMeta,
        cancelled.isAcceptableOrUnknown(data['cancelled']!, _cancelledMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ScheduledNotificationData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ScheduledNotificationData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      osNotificationId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}os_notification_id'],
      )!,
      reminderId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminder_id'],
      )!,
      firesAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fires_at'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      ),
      delivered: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}delivered'],
      )!,
      cancelled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}cancelled'],
      )!,
    );
  }

  @override
  $ScheduledNotificationsTable createAlias(String alias) {
    return $ScheduledNotificationsTable(attachedDatabase, alias);
  }
}

class ScheduledNotificationData extends DataClass
    implements Insertable<ScheduledNotificationData> {
  final int id;
  final int osNotificationId;
  final int reminderId;
  final DateTime firesAt;
  final String? payloadJson;
  final bool delivered;
  final bool cancelled;
  const ScheduledNotificationData({
    required this.id,
    required this.osNotificationId,
    required this.reminderId,
    required this.firesAt,
    this.payloadJson,
    required this.delivered,
    required this.cancelled,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['os_notification_id'] = Variable<int>(osNotificationId);
    map['reminder_id'] = Variable<int>(reminderId);
    map['fires_at'] = Variable<DateTime>(firesAt);
    if (!nullToAbsent || payloadJson != null) {
      map['payload_json'] = Variable<String>(payloadJson);
    }
    map['delivered'] = Variable<bool>(delivered);
    map['cancelled'] = Variable<bool>(cancelled);
    return map;
  }

  ScheduledNotificationsCompanion toCompanion(bool nullToAbsent) {
    return ScheduledNotificationsCompanion(
      id: Value(id),
      osNotificationId: Value(osNotificationId),
      reminderId: Value(reminderId),
      firesAt: Value(firesAt),
      payloadJson: payloadJson == null && nullToAbsent
          ? const Value.absent()
          : Value(payloadJson),
      delivered: Value(delivered),
      cancelled: Value(cancelled),
    );
  }

  factory ScheduledNotificationData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ScheduledNotificationData(
      id: serializer.fromJson<int>(json['id']),
      osNotificationId: serializer.fromJson<int>(json['osNotificationId']),
      reminderId: serializer.fromJson<int>(json['reminderId']),
      firesAt: serializer.fromJson<DateTime>(json['firesAt']),
      payloadJson: serializer.fromJson<String?>(json['payloadJson']),
      delivered: serializer.fromJson<bool>(json['delivered']),
      cancelled: serializer.fromJson<bool>(json['cancelled']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'osNotificationId': serializer.toJson<int>(osNotificationId),
      'reminderId': serializer.toJson<int>(reminderId),
      'firesAt': serializer.toJson<DateTime>(firesAt),
      'payloadJson': serializer.toJson<String?>(payloadJson),
      'delivered': serializer.toJson<bool>(delivered),
      'cancelled': serializer.toJson<bool>(cancelled),
    };
  }

  ScheduledNotificationData copyWith({
    int? id,
    int? osNotificationId,
    int? reminderId,
    DateTime? firesAt,
    Value<String?> payloadJson = const Value.absent(),
    bool? delivered,
    bool? cancelled,
  }) => ScheduledNotificationData(
    id: id ?? this.id,
    osNotificationId: osNotificationId ?? this.osNotificationId,
    reminderId: reminderId ?? this.reminderId,
    firesAt: firesAt ?? this.firesAt,
    payloadJson: payloadJson.present ? payloadJson.value : this.payloadJson,
    delivered: delivered ?? this.delivered,
    cancelled: cancelled ?? this.cancelled,
  );
  ScheduledNotificationData copyWithCompanion(
    ScheduledNotificationsCompanion data,
  ) {
    return ScheduledNotificationData(
      id: data.id.present ? data.id.value : this.id,
      osNotificationId: data.osNotificationId.present
          ? data.osNotificationId.value
          : this.osNotificationId,
      reminderId: data.reminderId.present
          ? data.reminderId.value
          : this.reminderId,
      firesAt: data.firesAt.present ? data.firesAt.value : this.firesAt,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      delivered: data.delivered.present ? data.delivered.value : this.delivered,
      cancelled: data.cancelled.present ? data.cancelled.value : this.cancelled,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ScheduledNotificationData(')
          ..write('id: $id, ')
          ..write('osNotificationId: $osNotificationId, ')
          ..write('reminderId: $reminderId, ')
          ..write('firesAt: $firesAt, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('delivered: $delivered, ')
          ..write('cancelled: $cancelled')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    osNotificationId,
    reminderId,
    firesAt,
    payloadJson,
    delivered,
    cancelled,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ScheduledNotificationData &&
          other.id == this.id &&
          other.osNotificationId == this.osNotificationId &&
          other.reminderId == this.reminderId &&
          other.firesAt == this.firesAt &&
          other.payloadJson == this.payloadJson &&
          other.delivered == this.delivered &&
          other.cancelled == this.cancelled);
}

class ScheduledNotificationsCompanion
    extends UpdateCompanion<ScheduledNotificationData> {
  final Value<int> id;
  final Value<int> osNotificationId;
  final Value<int> reminderId;
  final Value<DateTime> firesAt;
  final Value<String?> payloadJson;
  final Value<bool> delivered;
  final Value<bool> cancelled;
  const ScheduledNotificationsCompanion({
    this.id = const Value.absent(),
    this.osNotificationId = const Value.absent(),
    this.reminderId = const Value.absent(),
    this.firesAt = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.delivered = const Value.absent(),
    this.cancelled = const Value.absent(),
  });
  ScheduledNotificationsCompanion.insert({
    this.id = const Value.absent(),
    required int osNotificationId,
    required int reminderId,
    required DateTime firesAt,
    this.payloadJson = const Value.absent(),
    this.delivered = const Value.absent(),
    this.cancelled = const Value.absent(),
  }) : osNotificationId = Value(osNotificationId),
       reminderId = Value(reminderId),
       firesAt = Value(firesAt);
  static Insertable<ScheduledNotificationData> custom({
    Expression<int>? id,
    Expression<int>? osNotificationId,
    Expression<int>? reminderId,
    Expression<DateTime>? firesAt,
    Expression<String>? payloadJson,
    Expression<bool>? delivered,
    Expression<bool>? cancelled,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (osNotificationId != null) 'os_notification_id': osNotificationId,
      if (reminderId != null) 'reminder_id': reminderId,
      if (firesAt != null) 'fires_at': firesAt,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (delivered != null) 'delivered': delivered,
      if (cancelled != null) 'cancelled': cancelled,
    });
  }

  ScheduledNotificationsCompanion copyWith({
    Value<int>? id,
    Value<int>? osNotificationId,
    Value<int>? reminderId,
    Value<DateTime>? firesAt,
    Value<String?>? payloadJson,
    Value<bool>? delivered,
    Value<bool>? cancelled,
  }) {
    return ScheduledNotificationsCompanion(
      id: id ?? this.id,
      osNotificationId: osNotificationId ?? this.osNotificationId,
      reminderId: reminderId ?? this.reminderId,
      firesAt: firesAt ?? this.firesAt,
      payloadJson: payloadJson ?? this.payloadJson,
      delivered: delivered ?? this.delivered,
      cancelled: cancelled ?? this.cancelled,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (osNotificationId.present) {
      map['os_notification_id'] = Variable<int>(osNotificationId.value);
    }
    if (reminderId.present) {
      map['reminder_id'] = Variable<int>(reminderId.value);
    }
    if (firesAt.present) {
      map['fires_at'] = Variable<DateTime>(firesAt.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (delivered.present) {
      map['delivered'] = Variable<bool>(delivered.value);
    }
    if (cancelled.present) {
      map['cancelled'] = Variable<bool>(cancelled.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ScheduledNotificationsCompanion(')
          ..write('id: $id, ')
          ..write('osNotificationId: $osNotificationId, ')
          ..write('reminderId: $reminderId, ')
          ..write('firesAt: $firesAt, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('delivered: $delivered, ')
          ..write('cancelled: $cancelled')
          ..write(')'))
        .toString();
  }
}

class $ConceptionProfilesTable extends ConceptionProfiles
    with TableInfo<$ConceptionProfilesTable, ConceptionProfileData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ConceptionProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _emotionalStateMeta = const VerificationMeta(
    'emotionalState',
  );
  @override
  late final GeneratedColumn<String> emotionalState = GeneratedColumn<String>(
    'emotional_state',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _conceptionTimelineMeta =
      const VerificationMeta('conceptionTimeline');
  @override
  late final GeneratedColumn<String> conceptionTimeline =
      GeneratedColumn<String>(
        'conception_timeline',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _tryingDurationMeta = const VerificationMeta(
    'tryingDuration',
  );
  @override
  late final GeneratedColumn<String> tryingDuration = GeneratedColumn<String>(
    'trying_duration',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tracksFertileDaysMeta = const VerificationMeta(
    'tracksFertileDays',
  );
  @override
  late final GeneratedColumn<bool> tracksFertileDays = GeneratedColumn<bool>(
    'tracks_fertile_days',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("tracks_fertile_days" IN (0, 1))',
    ),
  );
  static const VerificationMeta _knowsDischargeSignsMeta =
      const VerificationMeta('knowsDischargeSigns');
  @override
  late final GeneratedColumn<bool> knowsDischargeSigns = GeneratedColumn<bool>(
    'knows_discharge_signs',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("knows_discharge_signs" IN (0, 1))',
    ),
  );
  static const VerificationMeta _pregnancyHistoryMeta = const VerificationMeta(
    'pregnancyHistory',
  );
  @override
  late final GeneratedColumn<String> pregnancyHistory = GeneratedColumn<String>(
    'pregnancy_history',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _prenatalVitaminsMeta = const VerificationMeta(
    'prenatalVitamins',
  );
  @override
  late final GeneratedColumn<String> prenatalVitamins = GeneratedColumn<String>(
    'prenatal_vitamins',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    emotionalState,
    conceptionTimeline,
    tryingDuration,
    tracksFertileDays,
    knowsDischargeSigns,
    pregnancyHistory,
    prenatalVitamins,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'conception_profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<ConceptionProfileData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('emotional_state')) {
      context.handle(
        _emotionalStateMeta,
        emotionalState.isAcceptableOrUnknown(
          data['emotional_state']!,
          _emotionalStateMeta,
        ),
      );
    }
    if (data.containsKey('conception_timeline')) {
      context.handle(
        _conceptionTimelineMeta,
        conceptionTimeline.isAcceptableOrUnknown(
          data['conception_timeline']!,
          _conceptionTimelineMeta,
        ),
      );
    }
    if (data.containsKey('trying_duration')) {
      context.handle(
        _tryingDurationMeta,
        tryingDuration.isAcceptableOrUnknown(
          data['trying_duration']!,
          _tryingDurationMeta,
        ),
      );
    }
    if (data.containsKey('tracks_fertile_days')) {
      context.handle(
        _tracksFertileDaysMeta,
        tracksFertileDays.isAcceptableOrUnknown(
          data['tracks_fertile_days']!,
          _tracksFertileDaysMeta,
        ),
      );
    }
    if (data.containsKey('knows_discharge_signs')) {
      context.handle(
        _knowsDischargeSignsMeta,
        knowsDischargeSigns.isAcceptableOrUnknown(
          data['knows_discharge_signs']!,
          _knowsDischargeSignsMeta,
        ),
      );
    }
    if (data.containsKey('pregnancy_history')) {
      context.handle(
        _pregnancyHistoryMeta,
        pregnancyHistory.isAcceptableOrUnknown(
          data['pregnancy_history']!,
          _pregnancyHistoryMeta,
        ),
      );
    }
    if (data.containsKey('prenatal_vitamins')) {
      context.handle(
        _prenatalVitaminsMeta,
        prenatalVitamins.isAcceptableOrUnknown(
          data['prenatal_vitamins']!,
          _prenatalVitaminsMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ConceptionProfileData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ConceptionProfileData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      emotionalState: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}emotional_state'],
      ),
      conceptionTimeline: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}conception_timeline'],
      ),
      tryingDuration: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trying_duration'],
      ),
      tracksFertileDays: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}tracks_fertile_days'],
      ),
      knowsDischargeSigns: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}knows_discharge_signs'],
      ),
      pregnancyHistory: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pregnancy_history'],
      ),
      prenatalVitamins: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prenatal_vitamins'],
      ),
    );
  }

  @override
  $ConceptionProfilesTable createAlias(String alias) {
    return $ConceptionProfilesTable(attachedDatabase, alias);
  }
}

class ConceptionProfileData extends DataClass
    implements Insertable<ConceptionProfileData> {
  final int id;
  final String? emotionalState;
  final String? conceptionTimeline;
  final String? tryingDuration;
  final bool? tracksFertileDays;
  final bool? knowsDischargeSigns;
  final String? pregnancyHistory;
  final String? prenatalVitamins;
  const ConceptionProfileData({
    required this.id,
    this.emotionalState,
    this.conceptionTimeline,
    this.tryingDuration,
    this.tracksFertileDays,
    this.knowsDischargeSigns,
    this.pregnancyHistory,
    this.prenatalVitamins,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || emotionalState != null) {
      map['emotional_state'] = Variable<String>(emotionalState);
    }
    if (!nullToAbsent || conceptionTimeline != null) {
      map['conception_timeline'] = Variable<String>(conceptionTimeline);
    }
    if (!nullToAbsent || tryingDuration != null) {
      map['trying_duration'] = Variable<String>(tryingDuration);
    }
    if (!nullToAbsent || tracksFertileDays != null) {
      map['tracks_fertile_days'] = Variable<bool>(tracksFertileDays);
    }
    if (!nullToAbsent || knowsDischargeSigns != null) {
      map['knows_discharge_signs'] = Variable<bool>(knowsDischargeSigns);
    }
    if (!nullToAbsent || pregnancyHistory != null) {
      map['pregnancy_history'] = Variable<String>(pregnancyHistory);
    }
    if (!nullToAbsent || prenatalVitamins != null) {
      map['prenatal_vitamins'] = Variable<String>(prenatalVitamins);
    }
    return map;
  }

  ConceptionProfilesCompanion toCompanion(bool nullToAbsent) {
    return ConceptionProfilesCompanion(
      id: Value(id),
      emotionalState: emotionalState == null && nullToAbsent
          ? const Value.absent()
          : Value(emotionalState),
      conceptionTimeline: conceptionTimeline == null && nullToAbsent
          ? const Value.absent()
          : Value(conceptionTimeline),
      tryingDuration: tryingDuration == null && nullToAbsent
          ? const Value.absent()
          : Value(tryingDuration),
      tracksFertileDays: tracksFertileDays == null && nullToAbsent
          ? const Value.absent()
          : Value(tracksFertileDays),
      knowsDischargeSigns: knowsDischargeSigns == null && nullToAbsent
          ? const Value.absent()
          : Value(knowsDischargeSigns),
      pregnancyHistory: pregnancyHistory == null && nullToAbsent
          ? const Value.absent()
          : Value(pregnancyHistory),
      prenatalVitamins: prenatalVitamins == null && nullToAbsent
          ? const Value.absent()
          : Value(prenatalVitamins),
    );
  }

  factory ConceptionProfileData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ConceptionProfileData(
      id: serializer.fromJson<int>(json['id']),
      emotionalState: serializer.fromJson<String?>(json['emotionalState']),
      conceptionTimeline: serializer.fromJson<String?>(
        json['conceptionTimeline'],
      ),
      tryingDuration: serializer.fromJson<String?>(json['tryingDuration']),
      tracksFertileDays: serializer.fromJson<bool?>(json['tracksFertileDays']),
      knowsDischargeSigns: serializer.fromJson<bool?>(
        json['knowsDischargeSigns'],
      ),
      pregnancyHistory: serializer.fromJson<String?>(json['pregnancyHistory']),
      prenatalVitamins: serializer.fromJson<String?>(json['prenatalVitamins']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'emotionalState': serializer.toJson<String?>(emotionalState),
      'conceptionTimeline': serializer.toJson<String?>(conceptionTimeline),
      'tryingDuration': serializer.toJson<String?>(tryingDuration),
      'tracksFertileDays': serializer.toJson<bool?>(tracksFertileDays),
      'knowsDischargeSigns': serializer.toJson<bool?>(knowsDischargeSigns),
      'pregnancyHistory': serializer.toJson<String?>(pregnancyHistory),
      'prenatalVitamins': serializer.toJson<String?>(prenatalVitamins),
    };
  }

  ConceptionProfileData copyWith({
    int? id,
    Value<String?> emotionalState = const Value.absent(),
    Value<String?> conceptionTimeline = const Value.absent(),
    Value<String?> tryingDuration = const Value.absent(),
    Value<bool?> tracksFertileDays = const Value.absent(),
    Value<bool?> knowsDischargeSigns = const Value.absent(),
    Value<String?> pregnancyHistory = const Value.absent(),
    Value<String?> prenatalVitamins = const Value.absent(),
  }) => ConceptionProfileData(
    id: id ?? this.id,
    emotionalState: emotionalState.present
        ? emotionalState.value
        : this.emotionalState,
    conceptionTimeline: conceptionTimeline.present
        ? conceptionTimeline.value
        : this.conceptionTimeline,
    tryingDuration: tryingDuration.present
        ? tryingDuration.value
        : this.tryingDuration,
    tracksFertileDays: tracksFertileDays.present
        ? tracksFertileDays.value
        : this.tracksFertileDays,
    knowsDischargeSigns: knowsDischargeSigns.present
        ? knowsDischargeSigns.value
        : this.knowsDischargeSigns,
    pregnancyHistory: pregnancyHistory.present
        ? pregnancyHistory.value
        : this.pregnancyHistory,
    prenatalVitamins: prenatalVitamins.present
        ? prenatalVitamins.value
        : this.prenatalVitamins,
  );
  ConceptionProfileData copyWithCompanion(ConceptionProfilesCompanion data) {
    return ConceptionProfileData(
      id: data.id.present ? data.id.value : this.id,
      emotionalState: data.emotionalState.present
          ? data.emotionalState.value
          : this.emotionalState,
      conceptionTimeline: data.conceptionTimeline.present
          ? data.conceptionTimeline.value
          : this.conceptionTimeline,
      tryingDuration: data.tryingDuration.present
          ? data.tryingDuration.value
          : this.tryingDuration,
      tracksFertileDays: data.tracksFertileDays.present
          ? data.tracksFertileDays.value
          : this.tracksFertileDays,
      knowsDischargeSigns: data.knowsDischargeSigns.present
          ? data.knowsDischargeSigns.value
          : this.knowsDischargeSigns,
      pregnancyHistory: data.pregnancyHistory.present
          ? data.pregnancyHistory.value
          : this.pregnancyHistory,
      prenatalVitamins: data.prenatalVitamins.present
          ? data.prenatalVitamins.value
          : this.prenatalVitamins,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ConceptionProfileData(')
          ..write('id: $id, ')
          ..write('emotionalState: $emotionalState, ')
          ..write('conceptionTimeline: $conceptionTimeline, ')
          ..write('tryingDuration: $tryingDuration, ')
          ..write('tracksFertileDays: $tracksFertileDays, ')
          ..write('knowsDischargeSigns: $knowsDischargeSigns, ')
          ..write('pregnancyHistory: $pregnancyHistory, ')
          ..write('prenatalVitamins: $prenatalVitamins')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    emotionalState,
    conceptionTimeline,
    tryingDuration,
    tracksFertileDays,
    knowsDischargeSigns,
    pregnancyHistory,
    prenatalVitamins,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ConceptionProfileData &&
          other.id == this.id &&
          other.emotionalState == this.emotionalState &&
          other.conceptionTimeline == this.conceptionTimeline &&
          other.tryingDuration == this.tryingDuration &&
          other.tracksFertileDays == this.tracksFertileDays &&
          other.knowsDischargeSigns == this.knowsDischargeSigns &&
          other.pregnancyHistory == this.pregnancyHistory &&
          other.prenatalVitamins == this.prenatalVitamins);
}

class ConceptionProfilesCompanion
    extends UpdateCompanion<ConceptionProfileData> {
  final Value<int> id;
  final Value<String?> emotionalState;
  final Value<String?> conceptionTimeline;
  final Value<String?> tryingDuration;
  final Value<bool?> tracksFertileDays;
  final Value<bool?> knowsDischargeSigns;
  final Value<String?> pregnancyHistory;
  final Value<String?> prenatalVitamins;
  const ConceptionProfilesCompanion({
    this.id = const Value.absent(),
    this.emotionalState = const Value.absent(),
    this.conceptionTimeline = const Value.absent(),
    this.tryingDuration = const Value.absent(),
    this.tracksFertileDays = const Value.absent(),
    this.knowsDischargeSigns = const Value.absent(),
    this.pregnancyHistory = const Value.absent(),
    this.prenatalVitamins = const Value.absent(),
  });
  ConceptionProfilesCompanion.insert({
    this.id = const Value.absent(),
    this.emotionalState = const Value.absent(),
    this.conceptionTimeline = const Value.absent(),
    this.tryingDuration = const Value.absent(),
    this.tracksFertileDays = const Value.absent(),
    this.knowsDischargeSigns = const Value.absent(),
    this.pregnancyHistory = const Value.absent(),
    this.prenatalVitamins = const Value.absent(),
  });
  static Insertable<ConceptionProfileData> custom({
    Expression<int>? id,
    Expression<String>? emotionalState,
    Expression<String>? conceptionTimeline,
    Expression<String>? tryingDuration,
    Expression<bool>? tracksFertileDays,
    Expression<bool>? knowsDischargeSigns,
    Expression<String>? pregnancyHistory,
    Expression<String>? prenatalVitamins,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (emotionalState != null) 'emotional_state': emotionalState,
      if (conceptionTimeline != null) 'conception_timeline': conceptionTimeline,
      if (tryingDuration != null) 'trying_duration': tryingDuration,
      if (tracksFertileDays != null) 'tracks_fertile_days': tracksFertileDays,
      if (knowsDischargeSigns != null)
        'knows_discharge_signs': knowsDischargeSigns,
      if (pregnancyHistory != null) 'pregnancy_history': pregnancyHistory,
      if (prenatalVitamins != null) 'prenatal_vitamins': prenatalVitamins,
    });
  }

  ConceptionProfilesCompanion copyWith({
    Value<int>? id,
    Value<String?>? emotionalState,
    Value<String?>? conceptionTimeline,
    Value<String?>? tryingDuration,
    Value<bool?>? tracksFertileDays,
    Value<bool?>? knowsDischargeSigns,
    Value<String?>? pregnancyHistory,
    Value<String?>? prenatalVitamins,
  }) {
    return ConceptionProfilesCompanion(
      id: id ?? this.id,
      emotionalState: emotionalState ?? this.emotionalState,
      conceptionTimeline: conceptionTimeline ?? this.conceptionTimeline,
      tryingDuration: tryingDuration ?? this.tryingDuration,
      tracksFertileDays: tracksFertileDays ?? this.tracksFertileDays,
      knowsDischargeSigns: knowsDischargeSigns ?? this.knowsDischargeSigns,
      pregnancyHistory: pregnancyHistory ?? this.pregnancyHistory,
      prenatalVitamins: prenatalVitamins ?? this.prenatalVitamins,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (emotionalState.present) {
      map['emotional_state'] = Variable<String>(emotionalState.value);
    }
    if (conceptionTimeline.present) {
      map['conception_timeline'] = Variable<String>(conceptionTimeline.value);
    }
    if (tryingDuration.present) {
      map['trying_duration'] = Variable<String>(tryingDuration.value);
    }
    if (tracksFertileDays.present) {
      map['tracks_fertile_days'] = Variable<bool>(tracksFertileDays.value);
    }
    if (knowsDischargeSigns.present) {
      map['knows_discharge_signs'] = Variable<bool>(knowsDischargeSigns.value);
    }
    if (pregnancyHistory.present) {
      map['pregnancy_history'] = Variable<String>(pregnancyHistory.value);
    }
    if (prenatalVitamins.present) {
      map['prenatal_vitamins'] = Variable<String>(prenatalVitamins.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ConceptionProfilesCompanion(')
          ..write('id: $id, ')
          ..write('emotionalState: $emotionalState, ')
          ..write('conceptionTimeline: $conceptionTimeline, ')
          ..write('tryingDuration: $tryingDuration, ')
          ..write('tracksFertileDays: $tracksFertileDays, ')
          ..write('knowsDischargeSigns: $knowsDischargeSigns, ')
          ..write('pregnancyHistory: $pregnancyHistory, ')
          ..write('prenatalVitamins: $prenatalVitamins')
          ..write(')'))
        .toString();
  }
}

class $PregnancyProfilesTable extends PregnancyProfiles
    with TableInfo<$PregnancyProfilesTable, PregnancyProfileData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PregnancyProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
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
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pregnancyHistoryMeta = const VerificationMeta(
    'pregnancyHistory',
  );
  @override
  late final GeneratedColumn<String> pregnancyHistory = GeneratedColumn<String>(
    'pregnancy_history',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _symptomsMeta = const VerificationMeta(
    'symptoms',
  );
  @override
  late final GeneratedColumn<String> symptoms = GeneratedColumn<String>(
    'symptoms',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    dueDate,
    pregnancyHistory,
    symptoms,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pregnancy_profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<PregnancyProfileData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('due_date')) {
      context.handle(
        _dueDateMeta,
        dueDate.isAcceptableOrUnknown(data['due_date']!, _dueDateMeta),
      );
    }
    if (data.containsKey('pregnancy_history')) {
      context.handle(
        _pregnancyHistoryMeta,
        pregnancyHistory.isAcceptableOrUnknown(
          data['pregnancy_history']!,
          _pregnancyHistoryMeta,
        ),
      );
    }
    if (data.containsKey('symptoms')) {
      context.handle(
        _symptomsMeta,
        symptoms.isAcceptableOrUnknown(data['symptoms']!, _symptomsMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PregnancyProfileData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PregnancyProfileData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      dueDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}due_date'],
      ),
      pregnancyHistory: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pregnancy_history'],
      ),
      symptoms: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}symptoms'],
      ),
    );
  }

  @override
  $PregnancyProfilesTable createAlias(String alias) {
    return $PregnancyProfilesTable(attachedDatabase, alias);
  }
}

class PregnancyProfileData extends DataClass
    implements Insertable<PregnancyProfileData> {
  final int id;
  final DateTime? dueDate;
  final String? pregnancyHistory;
  final String? symptoms;
  const PregnancyProfileData({
    required this.id,
    this.dueDate,
    this.pregnancyHistory,
    this.symptoms,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || dueDate != null) {
      map['due_date'] = Variable<DateTime>(dueDate);
    }
    if (!nullToAbsent || pregnancyHistory != null) {
      map['pregnancy_history'] = Variable<String>(pregnancyHistory);
    }
    if (!nullToAbsent || symptoms != null) {
      map['symptoms'] = Variable<String>(symptoms);
    }
    return map;
  }

  PregnancyProfilesCompanion toCompanion(bool nullToAbsent) {
    return PregnancyProfilesCompanion(
      id: Value(id),
      dueDate: dueDate == null && nullToAbsent
          ? const Value.absent()
          : Value(dueDate),
      pregnancyHistory: pregnancyHistory == null && nullToAbsent
          ? const Value.absent()
          : Value(pregnancyHistory),
      symptoms: symptoms == null && nullToAbsent
          ? const Value.absent()
          : Value(symptoms),
    );
  }

  factory PregnancyProfileData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PregnancyProfileData(
      id: serializer.fromJson<int>(json['id']),
      dueDate: serializer.fromJson<DateTime?>(json['dueDate']),
      pregnancyHistory: serializer.fromJson<String?>(json['pregnancyHistory']),
      symptoms: serializer.fromJson<String?>(json['symptoms']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'dueDate': serializer.toJson<DateTime?>(dueDate),
      'pregnancyHistory': serializer.toJson<String?>(pregnancyHistory),
      'symptoms': serializer.toJson<String?>(symptoms),
    };
  }

  PregnancyProfileData copyWith({
    int? id,
    Value<DateTime?> dueDate = const Value.absent(),
    Value<String?> pregnancyHistory = const Value.absent(),
    Value<String?> symptoms = const Value.absent(),
  }) => PregnancyProfileData(
    id: id ?? this.id,
    dueDate: dueDate.present ? dueDate.value : this.dueDate,
    pregnancyHistory: pregnancyHistory.present
        ? pregnancyHistory.value
        : this.pregnancyHistory,
    symptoms: symptoms.present ? symptoms.value : this.symptoms,
  );
  PregnancyProfileData copyWithCompanion(PregnancyProfilesCompanion data) {
    return PregnancyProfileData(
      id: data.id.present ? data.id.value : this.id,
      dueDate: data.dueDate.present ? data.dueDate.value : this.dueDate,
      pregnancyHistory: data.pregnancyHistory.present
          ? data.pregnancyHistory.value
          : this.pregnancyHistory,
      symptoms: data.symptoms.present ? data.symptoms.value : this.symptoms,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PregnancyProfileData(')
          ..write('id: $id, ')
          ..write('dueDate: $dueDate, ')
          ..write('pregnancyHistory: $pregnancyHistory, ')
          ..write('symptoms: $symptoms')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, dueDate, pregnancyHistory, symptoms);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PregnancyProfileData &&
          other.id == this.id &&
          other.dueDate == this.dueDate &&
          other.pregnancyHistory == this.pregnancyHistory &&
          other.symptoms == this.symptoms);
}

class PregnancyProfilesCompanion extends UpdateCompanion<PregnancyProfileData> {
  final Value<int> id;
  final Value<DateTime?> dueDate;
  final Value<String?> pregnancyHistory;
  final Value<String?> symptoms;
  const PregnancyProfilesCompanion({
    this.id = const Value.absent(),
    this.dueDate = const Value.absent(),
    this.pregnancyHistory = const Value.absent(),
    this.symptoms = const Value.absent(),
  });
  PregnancyProfilesCompanion.insert({
    this.id = const Value.absent(),
    this.dueDate = const Value.absent(),
    this.pregnancyHistory = const Value.absent(),
    this.symptoms = const Value.absent(),
  });
  static Insertable<PregnancyProfileData> custom({
    Expression<int>? id,
    Expression<DateTime>? dueDate,
    Expression<String>? pregnancyHistory,
    Expression<String>? symptoms,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dueDate != null) 'due_date': dueDate,
      if (pregnancyHistory != null) 'pregnancy_history': pregnancyHistory,
      if (symptoms != null) 'symptoms': symptoms,
    });
  }

  PregnancyProfilesCompanion copyWith({
    Value<int>? id,
    Value<DateTime?>? dueDate,
    Value<String?>? pregnancyHistory,
    Value<String?>? symptoms,
  }) {
    return PregnancyProfilesCompanion(
      id: id ?? this.id,
      dueDate: dueDate ?? this.dueDate,
      pregnancyHistory: pregnancyHistory ?? this.pregnancyHistory,
      symptoms: symptoms ?? this.symptoms,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (dueDate.present) {
      map['due_date'] = Variable<DateTime>(dueDate.value);
    }
    if (pregnancyHistory.present) {
      map['pregnancy_history'] = Variable<String>(pregnancyHistory.value);
    }
    if (symptoms.present) {
      map['symptoms'] = Variable<String>(symptoms.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PregnancyProfilesCompanion(')
          ..write('id: $id, ')
          ..write('dueDate: $dueDate, ')
          ..write('pregnancyHistory: $pregnancyHistory, ')
          ..write('symptoms: $symptoms')
          ..write(')'))
        .toString();
  }
}

class $LifestyleProfilesTable extends LifestyleProfiles
    with TableInfo<$LifestyleProfilesTable, LifestyleProfileData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LifestyleProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dietAssessmentMeta = const VerificationMeta(
    'dietAssessment',
  );
  @override
  late final GeneratedColumn<String> dietAssessment = GeneratedColumn<String>(
    'diet_assessment',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sleepGoalsMeta = const VerificationMeta(
    'sleepGoals',
  );
  @override
  late final GeneratedColumn<String> sleepGoals = GeneratedColumn<String>(
    'sleep_goals',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _historicalSymptomsMeta =
      const VerificationMeta('historicalSymptoms');
  @override
  late final GeneratedColumn<String> historicalSymptoms =
      GeneratedColumn<String>(
        'historical_symptoms',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _mentalHealthFlagsMeta = const VerificationMeta(
    'mentalHealthFlags',
  );
  @override
  late final GeneratedColumn<String> mentalHealthFlags =
      GeneratedColumn<String>(
        'mental_health_flags',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    dietAssessment,
    sleepGoals,
    historicalSymptoms,
    mentalHealthFlags,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lifestyle_profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<LifestyleProfileData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('diet_assessment')) {
      context.handle(
        _dietAssessmentMeta,
        dietAssessment.isAcceptableOrUnknown(
          data['diet_assessment']!,
          _dietAssessmentMeta,
        ),
      );
    }
    if (data.containsKey('sleep_goals')) {
      context.handle(
        _sleepGoalsMeta,
        sleepGoals.isAcceptableOrUnknown(data['sleep_goals']!, _sleepGoalsMeta),
      );
    }
    if (data.containsKey('historical_symptoms')) {
      context.handle(
        _historicalSymptomsMeta,
        historicalSymptoms.isAcceptableOrUnknown(
          data['historical_symptoms']!,
          _historicalSymptomsMeta,
        ),
      );
    }
    if (data.containsKey('mental_health_flags')) {
      context.handle(
        _mentalHealthFlagsMeta,
        mentalHealthFlags.isAcceptableOrUnknown(
          data['mental_health_flags']!,
          _mentalHealthFlagsMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LifestyleProfileData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LifestyleProfileData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      dietAssessment: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}diet_assessment'],
      ),
      sleepGoals: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sleep_goals'],
      ),
      historicalSymptoms: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}historical_symptoms'],
      ),
      mentalHealthFlags: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mental_health_flags'],
      ),
    );
  }

  @override
  $LifestyleProfilesTable createAlias(String alias) {
    return $LifestyleProfilesTable(attachedDatabase, alias);
  }
}

class LifestyleProfileData extends DataClass
    implements Insertable<LifestyleProfileData> {
  final int id;
  final String? dietAssessment;
  final String? sleepGoals;
  final String? historicalSymptoms;
  final String? mentalHealthFlags;
  const LifestyleProfileData({
    required this.id,
    this.dietAssessment,
    this.sleepGoals,
    this.historicalSymptoms,
    this.mentalHealthFlags,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || dietAssessment != null) {
      map['diet_assessment'] = Variable<String>(dietAssessment);
    }
    if (!nullToAbsent || sleepGoals != null) {
      map['sleep_goals'] = Variable<String>(sleepGoals);
    }
    if (!nullToAbsent || historicalSymptoms != null) {
      map['historical_symptoms'] = Variable<String>(historicalSymptoms);
    }
    if (!nullToAbsent || mentalHealthFlags != null) {
      map['mental_health_flags'] = Variable<String>(mentalHealthFlags);
    }
    return map;
  }

  LifestyleProfilesCompanion toCompanion(bool nullToAbsent) {
    return LifestyleProfilesCompanion(
      id: Value(id),
      dietAssessment: dietAssessment == null && nullToAbsent
          ? const Value.absent()
          : Value(dietAssessment),
      sleepGoals: sleepGoals == null && nullToAbsent
          ? const Value.absent()
          : Value(sleepGoals),
      historicalSymptoms: historicalSymptoms == null && nullToAbsent
          ? const Value.absent()
          : Value(historicalSymptoms),
      mentalHealthFlags: mentalHealthFlags == null && nullToAbsent
          ? const Value.absent()
          : Value(mentalHealthFlags),
    );
  }

  factory LifestyleProfileData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LifestyleProfileData(
      id: serializer.fromJson<int>(json['id']),
      dietAssessment: serializer.fromJson<String?>(json['dietAssessment']),
      sleepGoals: serializer.fromJson<String?>(json['sleepGoals']),
      historicalSymptoms: serializer.fromJson<String?>(
        json['historicalSymptoms'],
      ),
      mentalHealthFlags: serializer.fromJson<String?>(
        json['mentalHealthFlags'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'dietAssessment': serializer.toJson<String?>(dietAssessment),
      'sleepGoals': serializer.toJson<String?>(sleepGoals),
      'historicalSymptoms': serializer.toJson<String?>(historicalSymptoms),
      'mentalHealthFlags': serializer.toJson<String?>(mentalHealthFlags),
    };
  }

  LifestyleProfileData copyWith({
    int? id,
    Value<String?> dietAssessment = const Value.absent(),
    Value<String?> sleepGoals = const Value.absent(),
    Value<String?> historicalSymptoms = const Value.absent(),
    Value<String?> mentalHealthFlags = const Value.absent(),
  }) => LifestyleProfileData(
    id: id ?? this.id,
    dietAssessment: dietAssessment.present
        ? dietAssessment.value
        : this.dietAssessment,
    sleepGoals: sleepGoals.present ? sleepGoals.value : this.sleepGoals,
    historicalSymptoms: historicalSymptoms.present
        ? historicalSymptoms.value
        : this.historicalSymptoms,
    mentalHealthFlags: mentalHealthFlags.present
        ? mentalHealthFlags.value
        : this.mentalHealthFlags,
  );
  LifestyleProfileData copyWithCompanion(LifestyleProfilesCompanion data) {
    return LifestyleProfileData(
      id: data.id.present ? data.id.value : this.id,
      dietAssessment: data.dietAssessment.present
          ? data.dietAssessment.value
          : this.dietAssessment,
      sleepGoals: data.sleepGoals.present
          ? data.sleepGoals.value
          : this.sleepGoals,
      historicalSymptoms: data.historicalSymptoms.present
          ? data.historicalSymptoms.value
          : this.historicalSymptoms,
      mentalHealthFlags: data.mentalHealthFlags.present
          ? data.mentalHealthFlags.value
          : this.mentalHealthFlags,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LifestyleProfileData(')
          ..write('id: $id, ')
          ..write('dietAssessment: $dietAssessment, ')
          ..write('sleepGoals: $sleepGoals, ')
          ..write('historicalSymptoms: $historicalSymptoms, ')
          ..write('mentalHealthFlags: $mentalHealthFlags')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    dietAssessment,
    sleepGoals,
    historicalSymptoms,
    mentalHealthFlags,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LifestyleProfileData &&
          other.id == this.id &&
          other.dietAssessment == this.dietAssessment &&
          other.sleepGoals == this.sleepGoals &&
          other.historicalSymptoms == this.historicalSymptoms &&
          other.mentalHealthFlags == this.mentalHealthFlags);
}

class LifestyleProfilesCompanion extends UpdateCompanion<LifestyleProfileData> {
  final Value<int> id;
  final Value<String?> dietAssessment;
  final Value<String?> sleepGoals;
  final Value<String?> historicalSymptoms;
  final Value<String?> mentalHealthFlags;
  const LifestyleProfilesCompanion({
    this.id = const Value.absent(),
    this.dietAssessment = const Value.absent(),
    this.sleepGoals = const Value.absent(),
    this.historicalSymptoms = const Value.absent(),
    this.mentalHealthFlags = const Value.absent(),
  });
  LifestyleProfilesCompanion.insert({
    this.id = const Value.absent(),
    this.dietAssessment = const Value.absent(),
    this.sleepGoals = const Value.absent(),
    this.historicalSymptoms = const Value.absent(),
    this.mentalHealthFlags = const Value.absent(),
  });
  static Insertable<LifestyleProfileData> custom({
    Expression<int>? id,
    Expression<String>? dietAssessment,
    Expression<String>? sleepGoals,
    Expression<String>? historicalSymptoms,
    Expression<String>? mentalHealthFlags,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dietAssessment != null) 'diet_assessment': dietAssessment,
      if (sleepGoals != null) 'sleep_goals': sleepGoals,
      if (historicalSymptoms != null) 'historical_symptoms': historicalSymptoms,
      if (mentalHealthFlags != null) 'mental_health_flags': mentalHealthFlags,
    });
  }

  LifestyleProfilesCompanion copyWith({
    Value<int>? id,
    Value<String?>? dietAssessment,
    Value<String?>? sleepGoals,
    Value<String?>? historicalSymptoms,
    Value<String?>? mentalHealthFlags,
  }) {
    return LifestyleProfilesCompanion(
      id: id ?? this.id,
      dietAssessment: dietAssessment ?? this.dietAssessment,
      sleepGoals: sleepGoals ?? this.sleepGoals,
      historicalSymptoms: historicalSymptoms ?? this.historicalSymptoms,
      mentalHealthFlags: mentalHealthFlags ?? this.mentalHealthFlags,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (dietAssessment.present) {
      map['diet_assessment'] = Variable<String>(dietAssessment.value);
    }
    if (sleepGoals.present) {
      map['sleep_goals'] = Variable<String>(sleepGoals.value);
    }
    if (historicalSymptoms.present) {
      map['historical_symptoms'] = Variable<String>(historicalSymptoms.value);
    }
    if (mentalHealthFlags.present) {
      map['mental_health_flags'] = Variable<String>(mentalHealthFlags.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LifestyleProfilesCompanion(')
          ..write('id: $id, ')
          ..write('dietAssessment: $dietAssessment, ')
          ..write('sleepGoals: $sleepGoals, ')
          ..write('historicalSymptoms: $historicalSymptoms, ')
          ..write('mentalHealthFlags: $mentalHealthFlags')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CyclesTable cycles = $CyclesTable(this);
  late final $PeriodDayLogsTable periodDayLogs = $PeriodDayLogsTable(this);
  late final $DailyLogsTable dailyLogs = $DailyLogsTable(this);
  late final $CustomSymptomTagsTable customSymptomTags =
      $CustomSymptomTagsTable(this);
  late final $RemindersTable reminders = $RemindersTable(this);
  late final $ArticlesTable articles = $ArticlesTable(this);
  late final $BookmarksTable bookmarks = $BookmarksTable(this);
  late final $SettingsTable settings = $SettingsTable(this);
  late final $UserProfilesTable userProfiles = $UserProfilesTable(this);
  late final $PredictionCacheTable predictionCache = $PredictionCacheTable(
    this,
  );
  late final $DailyCheckinStateTable dailyCheckinState =
      $DailyCheckinStateTable(this);
  late final $IntelligenceCardsTable intelligenceCards =
      $IntelligenceCardsTable(this);
  late final $DashboardCardFeedTable dashboardCardFeed =
      $DashboardCardFeedTable(this);
  late final $InsightsCacheTable insightsCache = $InsightsCacheTable(this);
  late final $ScheduledNotificationsTable scheduledNotifications =
      $ScheduledNotificationsTable(this);
  late final $ConceptionProfilesTable conceptionProfiles =
      $ConceptionProfilesTable(this);
  late final $PregnancyProfilesTable pregnancyProfiles =
      $PregnancyProfilesTable(this);
  late final $LifestyleProfilesTable lifestyleProfiles =
      $LifestyleProfilesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    cycles,
    periodDayLogs,
    dailyLogs,
    customSymptomTags,
    reminders,
    articles,
    bookmarks,
    settings,
    userProfiles,
    predictionCache,
    dailyCheckinState,
    intelligenceCards,
    dashboardCardFeed,
    insightsCache,
    scheduledNotifications,
    conceptionProfiles,
    pregnancyProfiles,
    lifestyleProfiles,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'cycles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('period_day_logs', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$CyclesTableCreateCompanionBuilder =
    CyclesCompanion Function({
      Value<int> id,
      required DateTime startDate,
      Value<DateTime?> endDate,
      Value<String> source,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<DateTime?> updatedAt,
    });
typedef $$CyclesTableUpdateCompanionBuilder =
    CyclesCompanion Function({
      Value<int> id,
      Value<DateTime> startDate,
      Value<DateTime?> endDate,
      Value<String> source,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<DateTime?> updatedAt,
    });

final class $$CyclesTableReferences
    extends BaseReferences<_$AppDatabase, $CyclesTable, Cycle> {
  $$CyclesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$PeriodDayLogsTable, List<PeriodDayLogData>>
  _periodDayLogsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.periodDayLogs,
    aliasName: $_aliasNameGenerator(db.cycles.id, db.periodDayLogs.cycleId),
  );

  $$PeriodDayLogsTableProcessedTableManager get periodDayLogsRefs {
    final manager = $$PeriodDayLogsTableTableManager(
      $_db,
      $_db.periodDayLogs,
    ).filter((f) => f.cycleId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_periodDayLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CyclesTableFilterComposer
    extends Composer<_$AppDatabase, $CyclesTable> {
  $$CyclesTableFilterComposer({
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

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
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

  Expression<bool> periodDayLogsRefs(
    Expression<bool> Function($$PeriodDayLogsTableFilterComposer f) f,
  ) {
    final $$PeriodDayLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.periodDayLogs,
      getReferencedColumn: (t) => t.cycleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PeriodDayLogsTableFilterComposer(
            $db: $db,
            $table: $db.periodDayLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CyclesTableOrderingComposer
    extends Composer<_$AppDatabase, $CyclesTable> {
  $$CyclesTableOrderingComposer({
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

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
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

class $$CyclesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CyclesTable> {
  $$CyclesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> periodDayLogsRefs<T extends Object>(
    Expression<T> Function($$PeriodDayLogsTableAnnotationComposer a) f,
  ) {
    final $$PeriodDayLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.periodDayLogs,
      getReferencedColumn: (t) => t.cycleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PeriodDayLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.periodDayLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CyclesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CyclesTable,
          Cycle,
          $$CyclesTableFilterComposer,
          $$CyclesTableOrderingComposer,
          $$CyclesTableAnnotationComposer,
          $$CyclesTableCreateCompanionBuilder,
          $$CyclesTableUpdateCompanionBuilder,
          (Cycle, $$CyclesTableReferences),
          Cycle,
          PrefetchHooks Function({bool periodDayLogsRefs})
        > {
  $$CyclesTableTableManager(_$AppDatabase db, $CyclesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CyclesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CyclesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CyclesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> startDate = const Value.absent(),
                Value<DateTime?> endDate = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
              }) => CyclesCompanion(
                id: id,
                startDate: startDate,
                endDate: endDate,
                source: source,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime startDate,
                Value<DateTime?> endDate = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
              }) => CyclesCompanion.insert(
                id: id,
                startDate: startDate,
                endDate: endDate,
                source: source,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$CyclesTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback: ({periodDayLogsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (periodDayLogsRefs) db.periodDayLogs,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (periodDayLogsRefs)
                    await $_getPrefetchedData<
                      Cycle,
                      $CyclesTable,
                      PeriodDayLogData
                    >(
                      currentTable: table,
                      referencedTable: $$CyclesTableReferences
                          ._periodDayLogsRefsTable(db),
                      managerFromTypedResult: (p0) => $$CyclesTableReferences(
                        db,
                        table,
                        p0,
                      ).periodDayLogsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.cycleId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$CyclesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CyclesTable,
      Cycle,
      $$CyclesTableFilterComposer,
      $$CyclesTableOrderingComposer,
      $$CyclesTableAnnotationComposer,
      $$CyclesTableCreateCompanionBuilder,
      $$CyclesTableUpdateCompanionBuilder,
      (Cycle, $$CyclesTableReferences),
      Cycle,
      PrefetchHooks Function({bool periodDayLogsRefs})
    >;
typedef $$PeriodDayLogsTableCreateCompanionBuilder =
    PeriodDayLogsCompanion Function({
      Value<int> id,
      required int cycleId,
      required DateTime logDate,
      Value<String?> flowLevel,
      Value<int?> painLevel,
      Value<String?> notes,
    });
typedef $$PeriodDayLogsTableUpdateCompanionBuilder =
    PeriodDayLogsCompanion Function({
      Value<int> id,
      Value<int> cycleId,
      Value<DateTime> logDate,
      Value<String?> flowLevel,
      Value<int?> painLevel,
      Value<String?> notes,
    });

final class $$PeriodDayLogsTableReferences
    extends
        BaseReferences<_$AppDatabase, $PeriodDayLogsTable, PeriodDayLogData> {
  $$PeriodDayLogsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CyclesTable _cycleIdTable(_$AppDatabase db) => db.cycles.createAlias(
    $_aliasNameGenerator(db.periodDayLogs.cycleId, db.cycles.id),
  );

  $$CyclesTableProcessedTableManager get cycleId {
    final $_column = $_itemColumn<int>('cycle_id')!;

    final manager = $$CyclesTableTableManager(
      $_db,
      $_db.cycles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cycleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PeriodDayLogsTableFilterComposer
    extends Composer<_$AppDatabase, $PeriodDayLogsTable> {
  $$PeriodDayLogsTableFilterComposer({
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

  ColumnFilters<DateTime> get logDate => $composableBuilder(
    column: $table.logDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get flowLevel => $composableBuilder(
    column: $table.flowLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get painLevel => $composableBuilder(
    column: $table.painLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  $$CyclesTableFilterComposer get cycleId {
    final $$CyclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cycleId,
      referencedTable: $db.cycles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CyclesTableFilterComposer(
            $db: $db,
            $table: $db.cycles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PeriodDayLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $PeriodDayLogsTable> {
  $$PeriodDayLogsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get logDate => $composableBuilder(
    column: $table.logDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get flowLevel => $composableBuilder(
    column: $table.flowLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get painLevel => $composableBuilder(
    column: $table.painLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  $$CyclesTableOrderingComposer get cycleId {
    final $$CyclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cycleId,
      referencedTable: $db.cycles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CyclesTableOrderingComposer(
            $db: $db,
            $table: $db.cycles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PeriodDayLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PeriodDayLogsTable> {
  $$PeriodDayLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get logDate =>
      $composableBuilder(column: $table.logDate, builder: (column) => column);

  GeneratedColumn<String> get flowLevel =>
      $composableBuilder(column: $table.flowLevel, builder: (column) => column);

  GeneratedColumn<int> get painLevel =>
      $composableBuilder(column: $table.painLevel, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  $$CyclesTableAnnotationComposer get cycleId {
    final $$CyclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cycleId,
      referencedTable: $db.cycles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CyclesTableAnnotationComposer(
            $db: $db,
            $table: $db.cycles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PeriodDayLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PeriodDayLogsTable,
          PeriodDayLogData,
          $$PeriodDayLogsTableFilterComposer,
          $$PeriodDayLogsTableOrderingComposer,
          $$PeriodDayLogsTableAnnotationComposer,
          $$PeriodDayLogsTableCreateCompanionBuilder,
          $$PeriodDayLogsTableUpdateCompanionBuilder,
          (PeriodDayLogData, $$PeriodDayLogsTableReferences),
          PeriodDayLogData,
          PrefetchHooks Function({bool cycleId})
        > {
  $$PeriodDayLogsTableTableManager(_$AppDatabase db, $PeriodDayLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PeriodDayLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PeriodDayLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PeriodDayLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> cycleId = const Value.absent(),
                Value<DateTime> logDate = const Value.absent(),
                Value<String?> flowLevel = const Value.absent(),
                Value<int?> painLevel = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => PeriodDayLogsCompanion(
                id: id,
                cycleId: cycleId,
                logDate: logDate,
                flowLevel: flowLevel,
                painLevel: painLevel,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int cycleId,
                required DateTime logDate,
                Value<String?> flowLevel = const Value.absent(),
                Value<int?> painLevel = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => PeriodDayLogsCompanion.insert(
                id: id,
                cycleId: cycleId,
                logDate: logDate,
                flowLevel: flowLevel,
                painLevel: painLevel,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PeriodDayLogsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({cycleId = false}) {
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
                    if (cycleId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.cycleId,
                                referencedTable: $$PeriodDayLogsTableReferences
                                    ._cycleIdTable(db),
                                referencedColumn: $$PeriodDayLogsTableReferences
                                    ._cycleIdTable(db)
                                    .id,
                              )
                              as T;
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

typedef $$PeriodDayLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PeriodDayLogsTable,
      PeriodDayLogData,
      $$PeriodDayLogsTableFilterComposer,
      $$PeriodDayLogsTableOrderingComposer,
      $$PeriodDayLogsTableAnnotationComposer,
      $$PeriodDayLogsTableCreateCompanionBuilder,
      $$PeriodDayLogsTableUpdateCompanionBuilder,
      (PeriodDayLogData, $$PeriodDayLogsTableReferences),
      PeriodDayLogData,
      PrefetchHooks Function({bool cycleId})
    >;
typedef $$DailyLogsTableCreateCompanionBuilder =
    DailyLogsCompanion Function({
      Value<int> id,
      required DateTime date,
      Value<String?> flowLevel,
      Value<String?> symptoms,
      Value<int?> moodScore,
      Value<String?> energy,
      Value<double?> sleepHours,
      Value<int> waterGlasses,
      Value<double?> bbt,
      Value<String?> note,
      Value<int> waterTargetGlasses,
      Value<String?> sexActivity,
      Value<String?> dischargeType,
      Value<String?> digestionSymptoms,
      Value<String?> ovulationTest,
      Value<String?> pregnancyTest,
      Value<String?> pillsTaken,
      Value<double?> weightKg,
    });
typedef $$DailyLogsTableUpdateCompanionBuilder =
    DailyLogsCompanion Function({
      Value<int> id,
      Value<DateTime> date,
      Value<String?> flowLevel,
      Value<String?> symptoms,
      Value<int?> moodScore,
      Value<String?> energy,
      Value<double?> sleepHours,
      Value<int> waterGlasses,
      Value<double?> bbt,
      Value<String?> note,
      Value<int> waterTargetGlasses,
      Value<String?> sexActivity,
      Value<String?> dischargeType,
      Value<String?> digestionSymptoms,
      Value<String?> ovulationTest,
      Value<String?> pregnancyTest,
      Value<String?> pillsTaken,
      Value<double?> weightKg,
    });

class $$DailyLogsTableFilterComposer
    extends Composer<_$AppDatabase, $DailyLogsTable> {
  $$DailyLogsTableFilterComposer({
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

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get flowLevel => $composableBuilder(
    column: $table.flowLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get symptoms => $composableBuilder(
    column: $table.symptoms,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get moodScore => $composableBuilder(
    column: $table.moodScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get energy => $composableBuilder(
    column: $table.energy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sleepHours => $composableBuilder(
    column: $table.sleepHours,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get waterGlasses => $composableBuilder(
    column: $table.waterGlasses,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get bbt => $composableBuilder(
    column: $table.bbt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get waterTargetGlasses => $composableBuilder(
    column: $table.waterTargetGlasses,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sexActivity => $composableBuilder(
    column: $table.sexActivity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dischargeType => $composableBuilder(
    column: $table.dischargeType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get digestionSymptoms => $composableBuilder(
    column: $table.digestionSymptoms,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ovulationTest => $composableBuilder(
    column: $table.ovulationTest,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pregnancyTest => $composableBuilder(
    column: $table.pregnancyTest,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pillsTaken => $composableBuilder(
    column: $table.pillsTaken,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DailyLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $DailyLogsTable> {
  $$DailyLogsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get flowLevel => $composableBuilder(
    column: $table.flowLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get symptoms => $composableBuilder(
    column: $table.symptoms,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get moodScore => $composableBuilder(
    column: $table.moodScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get energy => $composableBuilder(
    column: $table.energy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sleepHours => $composableBuilder(
    column: $table.sleepHours,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get waterGlasses => $composableBuilder(
    column: $table.waterGlasses,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get bbt => $composableBuilder(
    column: $table.bbt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get waterTargetGlasses => $composableBuilder(
    column: $table.waterTargetGlasses,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sexActivity => $composableBuilder(
    column: $table.sexActivity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dischargeType => $composableBuilder(
    column: $table.dischargeType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get digestionSymptoms => $composableBuilder(
    column: $table.digestionSymptoms,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ovulationTest => $composableBuilder(
    column: $table.ovulationTest,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pregnancyTest => $composableBuilder(
    column: $table.pregnancyTest,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pillsTaken => $composableBuilder(
    column: $table.pillsTaken,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DailyLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DailyLogsTable> {
  $$DailyLogsTableAnnotationComposer({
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

  GeneratedColumn<String> get flowLevel =>
      $composableBuilder(column: $table.flowLevel, builder: (column) => column);

  GeneratedColumn<String> get symptoms =>
      $composableBuilder(column: $table.symptoms, builder: (column) => column);

  GeneratedColumn<int> get moodScore =>
      $composableBuilder(column: $table.moodScore, builder: (column) => column);

  GeneratedColumn<String> get energy =>
      $composableBuilder(column: $table.energy, builder: (column) => column);

  GeneratedColumn<double> get sleepHours => $composableBuilder(
    column: $table.sleepHours,
    builder: (column) => column,
  );

  GeneratedColumn<int> get waterGlasses => $composableBuilder(
    column: $table.waterGlasses,
    builder: (column) => column,
  );

  GeneratedColumn<double> get bbt =>
      $composableBuilder(column: $table.bbt, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get waterTargetGlasses => $composableBuilder(
    column: $table.waterTargetGlasses,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sexActivity => $composableBuilder(
    column: $table.sexActivity,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dischargeType => $composableBuilder(
    column: $table.dischargeType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get digestionSymptoms => $composableBuilder(
    column: $table.digestionSymptoms,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ovulationTest => $composableBuilder(
    column: $table.ovulationTest,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pregnancyTest => $composableBuilder(
    column: $table.pregnancyTest,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pillsTaken => $composableBuilder(
    column: $table.pillsTaken,
    builder: (column) => column,
  );

  GeneratedColumn<double> get weightKg =>
      $composableBuilder(column: $table.weightKg, builder: (column) => column);
}

class $$DailyLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DailyLogsTable,
          DailyLogData,
          $$DailyLogsTableFilterComposer,
          $$DailyLogsTableOrderingComposer,
          $$DailyLogsTableAnnotationComposer,
          $$DailyLogsTableCreateCompanionBuilder,
          $$DailyLogsTableUpdateCompanionBuilder,
          (
            DailyLogData,
            BaseReferences<_$AppDatabase, $DailyLogsTable, DailyLogData>,
          ),
          DailyLogData,
          PrefetchHooks Function()
        > {
  $$DailyLogsTableTableManager(_$AppDatabase db, $DailyLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DailyLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DailyLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DailyLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<String?> flowLevel = const Value.absent(),
                Value<String?> symptoms = const Value.absent(),
                Value<int?> moodScore = const Value.absent(),
                Value<String?> energy = const Value.absent(),
                Value<double?> sleepHours = const Value.absent(),
                Value<int> waterGlasses = const Value.absent(),
                Value<double?> bbt = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> waterTargetGlasses = const Value.absent(),
                Value<String?> sexActivity = const Value.absent(),
                Value<String?> dischargeType = const Value.absent(),
                Value<String?> digestionSymptoms = const Value.absent(),
                Value<String?> ovulationTest = const Value.absent(),
                Value<String?> pregnancyTest = const Value.absent(),
                Value<String?> pillsTaken = const Value.absent(),
                Value<double?> weightKg = const Value.absent(),
              }) => DailyLogsCompanion(
                id: id,
                date: date,
                flowLevel: flowLevel,
                symptoms: symptoms,
                moodScore: moodScore,
                energy: energy,
                sleepHours: sleepHours,
                waterGlasses: waterGlasses,
                bbt: bbt,
                note: note,
                waterTargetGlasses: waterTargetGlasses,
                sexActivity: sexActivity,
                dischargeType: dischargeType,
                digestionSymptoms: digestionSymptoms,
                ovulationTest: ovulationTest,
                pregnancyTest: pregnancyTest,
                pillsTaken: pillsTaken,
                weightKg: weightKg,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime date,
                Value<String?> flowLevel = const Value.absent(),
                Value<String?> symptoms = const Value.absent(),
                Value<int?> moodScore = const Value.absent(),
                Value<String?> energy = const Value.absent(),
                Value<double?> sleepHours = const Value.absent(),
                Value<int> waterGlasses = const Value.absent(),
                Value<double?> bbt = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> waterTargetGlasses = const Value.absent(),
                Value<String?> sexActivity = const Value.absent(),
                Value<String?> dischargeType = const Value.absent(),
                Value<String?> digestionSymptoms = const Value.absent(),
                Value<String?> ovulationTest = const Value.absent(),
                Value<String?> pregnancyTest = const Value.absent(),
                Value<String?> pillsTaken = const Value.absent(),
                Value<double?> weightKg = const Value.absent(),
              }) => DailyLogsCompanion.insert(
                id: id,
                date: date,
                flowLevel: flowLevel,
                symptoms: symptoms,
                moodScore: moodScore,
                energy: energy,
                sleepHours: sleepHours,
                waterGlasses: waterGlasses,
                bbt: bbt,
                note: note,
                waterTargetGlasses: waterTargetGlasses,
                sexActivity: sexActivity,
                dischargeType: dischargeType,
                digestionSymptoms: digestionSymptoms,
                ovulationTest: ovulationTest,
                pregnancyTest: pregnancyTest,
                pillsTaken: pillsTaken,
                weightKg: weightKg,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DailyLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DailyLogsTable,
      DailyLogData,
      $$DailyLogsTableFilterComposer,
      $$DailyLogsTableOrderingComposer,
      $$DailyLogsTableAnnotationComposer,
      $$DailyLogsTableCreateCompanionBuilder,
      $$DailyLogsTableUpdateCompanionBuilder,
      (
        DailyLogData,
        BaseReferences<_$AppDatabase, $DailyLogsTable, DailyLogData>,
      ),
      DailyLogData,
      PrefetchHooks Function()
    >;
typedef $$CustomSymptomTagsTableCreateCompanionBuilder =
    CustomSymptomTagsCompanion Function({Value<int> id, required String name});
typedef $$CustomSymptomTagsTableUpdateCompanionBuilder =
    CustomSymptomTagsCompanion Function({Value<int> id, Value<String> name});

class $$CustomSymptomTagsTableFilterComposer
    extends Composer<_$AppDatabase, $CustomSymptomTagsTable> {
  $$CustomSymptomTagsTableFilterComposer({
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

class $$CustomSymptomTagsTableOrderingComposer
    extends Composer<_$AppDatabase, $CustomSymptomTagsTable> {
  $$CustomSymptomTagsTableOrderingComposer({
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

class $$CustomSymptomTagsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CustomSymptomTagsTable> {
  $$CustomSymptomTagsTableAnnotationComposer({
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

class $$CustomSymptomTagsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CustomSymptomTagsTable,
          CustomSymptomTag,
          $$CustomSymptomTagsTableFilterComposer,
          $$CustomSymptomTagsTableOrderingComposer,
          $$CustomSymptomTagsTableAnnotationComposer,
          $$CustomSymptomTagsTableCreateCompanionBuilder,
          $$CustomSymptomTagsTableUpdateCompanionBuilder,
          (
            CustomSymptomTag,
            BaseReferences<
              _$AppDatabase,
              $CustomSymptomTagsTable,
              CustomSymptomTag
            >,
          ),
          CustomSymptomTag,
          PrefetchHooks Function()
        > {
  $$CustomSymptomTagsTableTableManager(
    _$AppDatabase db,
    $CustomSymptomTagsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CustomSymptomTagsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CustomSymptomTagsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CustomSymptomTagsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
              }) => CustomSymptomTagsCompanion(id: id, name: name),
          createCompanionCallback:
              ({Value<int> id = const Value.absent(), required String name}) =>
                  CustomSymptomTagsCompanion.insert(id: id, name: name),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CustomSymptomTagsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CustomSymptomTagsTable,
      CustomSymptomTag,
      $$CustomSymptomTagsTableFilterComposer,
      $$CustomSymptomTagsTableOrderingComposer,
      $$CustomSymptomTagsTableAnnotationComposer,
      $$CustomSymptomTagsTableCreateCompanionBuilder,
      $$CustomSymptomTagsTableUpdateCompanionBuilder,
      (
        CustomSymptomTag,
        BaseReferences<
          _$AppDatabase,
          $CustomSymptomTagsTable,
          CustomSymptomTag
        >,
      ),
      CustomSymptomTag,
      PrefetchHooks Function()
    >;
typedef $$RemindersTableCreateCompanionBuilder =
    RemindersCompanion Function({
      Value<int> id,
      required String type,
      Value<String?> fireTime,
      Value<int> offsetDays,
      Value<bool> enabled,
      Value<String?> toneStyle,
    });
typedef $$RemindersTableUpdateCompanionBuilder =
    RemindersCompanion Function({
      Value<int> id,
      Value<String> type,
      Value<String?> fireTime,
      Value<int> offsetDays,
      Value<bool> enabled,
      Value<String?> toneStyle,
    });

final class $$RemindersTableReferences
    extends BaseReferences<_$AppDatabase, $RemindersTable, Reminder> {
  $$RemindersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $ScheduledNotificationsTable,
    List<ScheduledNotificationData>
  >
  _scheduledNotificationsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.scheduledNotifications,
        aliasName: $_aliasNameGenerator(
          db.reminders.id,
          db.scheduledNotifications.reminderId,
        ),
      );

  $$ScheduledNotificationsTableProcessedTableManager
  get scheduledNotificationsRefs {
    final manager = $$ScheduledNotificationsTableTableManager(
      $_db,
      $_db.scheduledNotifications,
    ).filter((f) => f.reminderId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _scheduledNotificationsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$RemindersTableFilterComposer
    extends Composer<_$AppDatabase, $RemindersTable> {
  $$RemindersTableFilterComposer({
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

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fireTime => $composableBuilder(
    column: $table.fireTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get offsetDays => $composableBuilder(
    column: $table.offsetDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get toneStyle => $composableBuilder(
    column: $table.toneStyle,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> scheduledNotificationsRefs(
    Expression<bool> Function($$ScheduledNotificationsTableFilterComposer f) f,
  ) {
    final $$ScheduledNotificationsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.scheduledNotifications,
          getReferencedColumn: (t) => t.reminderId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ScheduledNotificationsTableFilterComposer(
                $db: $db,
                $table: $db.scheduledNotifications,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$RemindersTableOrderingComposer
    extends Composer<_$AppDatabase, $RemindersTable> {
  $$RemindersTableOrderingComposer({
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

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fireTime => $composableBuilder(
    column: $table.fireTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get offsetDays => $composableBuilder(
    column: $table.offsetDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get toneStyle => $composableBuilder(
    column: $table.toneStyle,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RemindersTableAnnotationComposer
    extends Composer<_$AppDatabase, $RemindersTable> {
  $$RemindersTableAnnotationComposer({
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

  GeneratedColumn<String> get fireTime =>
      $composableBuilder(column: $table.fireTime, builder: (column) => column);

  GeneratedColumn<int> get offsetDays => $composableBuilder(
    column: $table.offsetDays,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  GeneratedColumn<String> get toneStyle =>
      $composableBuilder(column: $table.toneStyle, builder: (column) => column);

  Expression<T> scheduledNotificationsRefs<T extends Object>(
    Expression<T> Function($$ScheduledNotificationsTableAnnotationComposer a) f,
  ) {
    final $$ScheduledNotificationsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.scheduledNotifications,
          getReferencedColumn: (t) => t.reminderId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ScheduledNotificationsTableAnnotationComposer(
                $db: $db,
                $table: $db.scheduledNotifications,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$RemindersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RemindersTable,
          Reminder,
          $$RemindersTableFilterComposer,
          $$RemindersTableOrderingComposer,
          $$RemindersTableAnnotationComposer,
          $$RemindersTableCreateCompanionBuilder,
          $$RemindersTableUpdateCompanionBuilder,
          (Reminder, $$RemindersTableReferences),
          Reminder,
          PrefetchHooks Function({bool scheduledNotificationsRefs})
        > {
  $$RemindersTableTableManager(_$AppDatabase db, $RemindersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RemindersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RemindersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RemindersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String?> fireTime = const Value.absent(),
                Value<int> offsetDays = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<String?> toneStyle = const Value.absent(),
              }) => RemindersCompanion(
                id: id,
                type: type,
                fireTime: fireTime,
                offsetDays: offsetDays,
                enabled: enabled,
                toneStyle: toneStyle,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String type,
                Value<String?> fireTime = const Value.absent(),
                Value<int> offsetDays = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<String?> toneStyle = const Value.absent(),
              }) => RemindersCompanion.insert(
                id: id,
                type: type,
                fireTime: fireTime,
                offsetDays: offsetDays,
                enabled: enabled,
                toneStyle: toneStyle,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$RemindersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({scheduledNotificationsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (scheduledNotificationsRefs) db.scheduledNotifications,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (scheduledNotificationsRefs)
                    await $_getPrefetchedData<
                      Reminder,
                      $RemindersTable,
                      ScheduledNotificationData
                    >(
                      currentTable: table,
                      referencedTable: $$RemindersTableReferences
                          ._scheduledNotificationsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$RemindersTableReferences(
                            db,
                            table,
                            p0,
                          ).scheduledNotificationsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.reminderId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$RemindersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RemindersTable,
      Reminder,
      $$RemindersTableFilterComposer,
      $$RemindersTableOrderingComposer,
      $$RemindersTableAnnotationComposer,
      $$RemindersTableCreateCompanionBuilder,
      $$RemindersTableUpdateCompanionBuilder,
      (Reminder, $$RemindersTableReferences),
      Reminder,
      PrefetchHooks Function({bool scheduledNotificationsRefs})
    >;
typedef $$ArticlesTableCreateCompanionBuilder =
    ArticlesCompanion Function({
      Value<int> id,
      required String title,
      Value<String?> category,
      Value<String?> content,
      Value<String?> tags,
      Value<int> readingTimeMinutes,
    });
typedef $$ArticlesTableUpdateCompanionBuilder =
    ArticlesCompanion Function({
      Value<int> id,
      Value<String> title,
      Value<String?> category,
      Value<String?> content,
      Value<String?> tags,
      Value<int> readingTimeMinutes,
    });

final class $$ArticlesTableReferences
    extends BaseReferences<_$AppDatabase, $ArticlesTable, Article> {
  $$ArticlesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$BookmarksTable, List<Bookmark>>
  _bookmarksRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.bookmarks,
    aliasName: $_aliasNameGenerator(db.articles.id, db.bookmarks.articleId),
  );

  $$BookmarksTableProcessedTableManager get bookmarksRefs {
    final manager = $$BookmarksTableTableManager(
      $_db,
      $_db.bookmarks,
    ).filter((f) => f.articleId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_bookmarksRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ArticlesTableFilterComposer
    extends Composer<_$AppDatabase, $ArticlesTable> {
  $$ArticlesTableFilterComposer({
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

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tags => $composableBuilder(
    column: $table.tags,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get readingTimeMinutes => $composableBuilder(
    column: $table.readingTimeMinutes,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> bookmarksRefs(
    Expression<bool> Function($$BookmarksTableFilterComposer f) f,
  ) {
    final $$BookmarksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.bookmarks,
      getReferencedColumn: (t) => t.articleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BookmarksTableFilterComposer(
            $db: $db,
            $table: $db.bookmarks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ArticlesTableOrderingComposer
    extends Composer<_$AppDatabase, $ArticlesTable> {
  $$ArticlesTableOrderingComposer({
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

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tags => $composableBuilder(
    column: $table.tags,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get readingTimeMinutes => $composableBuilder(
    column: $table.readingTimeMinutes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ArticlesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ArticlesTable> {
  $$ArticlesTableAnnotationComposer({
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

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<String> get tags =>
      $composableBuilder(column: $table.tags, builder: (column) => column);

  GeneratedColumn<int> get readingTimeMinutes => $composableBuilder(
    column: $table.readingTimeMinutes,
    builder: (column) => column,
  );

  Expression<T> bookmarksRefs<T extends Object>(
    Expression<T> Function($$BookmarksTableAnnotationComposer a) f,
  ) {
    final $$BookmarksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.bookmarks,
      getReferencedColumn: (t) => t.articleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BookmarksTableAnnotationComposer(
            $db: $db,
            $table: $db.bookmarks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ArticlesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ArticlesTable,
          Article,
          $$ArticlesTableFilterComposer,
          $$ArticlesTableOrderingComposer,
          $$ArticlesTableAnnotationComposer,
          $$ArticlesTableCreateCompanionBuilder,
          $$ArticlesTableUpdateCompanionBuilder,
          (Article, $$ArticlesTableReferences),
          Article,
          PrefetchHooks Function({bool bookmarksRefs})
        > {
  $$ArticlesTableTableManager(_$AppDatabase db, $ArticlesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ArticlesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ArticlesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ArticlesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> category = const Value.absent(),
                Value<String?> content = const Value.absent(),
                Value<String?> tags = const Value.absent(),
                Value<int> readingTimeMinutes = const Value.absent(),
              }) => ArticlesCompanion(
                id: id,
                title: title,
                category: category,
                content: content,
                tags: tags,
                readingTimeMinutes: readingTimeMinutes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                Value<String?> category = const Value.absent(),
                Value<String?> content = const Value.absent(),
                Value<String?> tags = const Value.absent(),
                Value<int> readingTimeMinutes = const Value.absent(),
              }) => ArticlesCompanion.insert(
                id: id,
                title: title,
                category: category,
                content: content,
                tags: tags,
                readingTimeMinutes: readingTimeMinutes,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ArticlesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({bookmarksRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (bookmarksRefs) db.bookmarks],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (bookmarksRefs)
                    await $_getPrefetchedData<
                      Article,
                      $ArticlesTable,
                      Bookmark
                    >(
                      currentTable: table,
                      referencedTable: $$ArticlesTableReferences
                          ._bookmarksRefsTable(db),
                      managerFromTypedResult: (p0) => $$ArticlesTableReferences(
                        db,
                        table,
                        p0,
                      ).bookmarksRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.articleId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ArticlesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ArticlesTable,
      Article,
      $$ArticlesTableFilterComposer,
      $$ArticlesTableOrderingComposer,
      $$ArticlesTableAnnotationComposer,
      $$ArticlesTableCreateCompanionBuilder,
      $$ArticlesTableUpdateCompanionBuilder,
      (Article, $$ArticlesTableReferences),
      Article,
      PrefetchHooks Function({bool bookmarksRefs})
    >;
typedef $$BookmarksTableCreateCompanionBuilder =
    BookmarksCompanion Function({
      Value<int> id,
      required int articleId,
      Value<DateTime> savedAt,
    });
typedef $$BookmarksTableUpdateCompanionBuilder =
    BookmarksCompanion Function({
      Value<int> id,
      Value<int> articleId,
      Value<DateTime> savedAt,
    });

final class $$BookmarksTableReferences
    extends BaseReferences<_$AppDatabase, $BookmarksTable, Bookmark> {
  $$BookmarksTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ArticlesTable _articleIdTable(_$AppDatabase db) =>
      db.articles.createAlias(
        $_aliasNameGenerator(db.bookmarks.articleId, db.articles.id),
      );

  $$ArticlesTableProcessedTableManager get articleId {
    final $_column = $_itemColumn<int>('article_id')!;

    final manager = $$ArticlesTableTableManager(
      $_db,
      $_db.articles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_articleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$BookmarksTableFilterComposer
    extends Composer<_$AppDatabase, $BookmarksTable> {
  $$BookmarksTableFilterComposer({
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

  ColumnFilters<DateTime> get savedAt => $composableBuilder(
    column: $table.savedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ArticlesTableFilterComposer get articleId {
    final $$ArticlesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.articleId,
      referencedTable: $db.articles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ArticlesTableFilterComposer(
            $db: $db,
            $table: $db.articles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BookmarksTableOrderingComposer
    extends Composer<_$AppDatabase, $BookmarksTable> {
  $$BookmarksTableOrderingComposer({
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

  ColumnOrderings<DateTime> get savedAt => $composableBuilder(
    column: $table.savedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ArticlesTableOrderingComposer get articleId {
    final $$ArticlesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.articleId,
      referencedTable: $db.articles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ArticlesTableOrderingComposer(
            $db: $db,
            $table: $db.articles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BookmarksTableAnnotationComposer
    extends Composer<_$AppDatabase, $BookmarksTable> {
  $$BookmarksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get savedAt =>
      $composableBuilder(column: $table.savedAt, builder: (column) => column);

  $$ArticlesTableAnnotationComposer get articleId {
    final $$ArticlesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.articleId,
      referencedTable: $db.articles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ArticlesTableAnnotationComposer(
            $db: $db,
            $table: $db.articles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BookmarksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BookmarksTable,
          Bookmark,
          $$BookmarksTableFilterComposer,
          $$BookmarksTableOrderingComposer,
          $$BookmarksTableAnnotationComposer,
          $$BookmarksTableCreateCompanionBuilder,
          $$BookmarksTableUpdateCompanionBuilder,
          (Bookmark, $$BookmarksTableReferences),
          Bookmark,
          PrefetchHooks Function({bool articleId})
        > {
  $$BookmarksTableTableManager(_$AppDatabase db, $BookmarksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BookmarksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BookmarksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BookmarksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> articleId = const Value.absent(),
                Value<DateTime> savedAt = const Value.absent(),
              }) => BookmarksCompanion(
                id: id,
                articleId: articleId,
                savedAt: savedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int articleId,
                Value<DateTime> savedAt = const Value.absent(),
              }) => BookmarksCompanion.insert(
                id: id,
                articleId: articleId,
                savedAt: savedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$BookmarksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({articleId = false}) {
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
                    if (articleId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.articleId,
                                referencedTable: $$BookmarksTableReferences
                                    ._articleIdTable(db),
                                referencedColumn: $$BookmarksTableReferences
                                    ._articleIdTable(db)
                                    .id,
                              )
                              as T;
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

typedef $$BookmarksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BookmarksTable,
      Bookmark,
      $$BookmarksTableFilterComposer,
      $$BookmarksTableOrderingComposer,
      $$BookmarksTableAnnotationComposer,
      $$BookmarksTableCreateCompanionBuilder,
      $$BookmarksTableUpdateCompanionBuilder,
      (Bookmark, $$BookmarksTableReferences),
      Bookmark,
      PrefetchHooks Function({bool articleId})
    >;
typedef $$SettingsTableCreateCompanionBuilder =
    SettingsCompanion Function({
      Value<int> id,
      Value<String?> pinHash,
      Value<bool> biometricEnabled,
      Value<String> theme,
      Value<int> lockTimeoutMinutes,
      Value<String> trackingMode,
      Value<String> unitWeight,
      Value<String> unitTemperature,
      Value<String> unitHeight,
      Value<String> waterUnit,
      Value<bool> hideInRecents,
      Value<int> firstDayOfWeek,
      Value<DateTime?> lastActivityDate,
    });
typedef $$SettingsTableUpdateCompanionBuilder =
    SettingsCompanion Function({
      Value<int> id,
      Value<String?> pinHash,
      Value<bool> biometricEnabled,
      Value<String> theme,
      Value<int> lockTimeoutMinutes,
      Value<String> trackingMode,
      Value<String> unitWeight,
      Value<String> unitTemperature,
      Value<String> unitHeight,
      Value<String> waterUnit,
      Value<bool> hideInRecents,
      Value<int> firstDayOfWeek,
      Value<DateTime?> lastActivityDate,
    });

class $$SettingsTableFilterComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableFilterComposer({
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

  ColumnFilters<String> get pinHash => $composableBuilder(
    column: $table.pinHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get biometricEnabled => $composableBuilder(
    column: $table.biometricEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get theme => $composableBuilder(
    column: $table.theme,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lockTimeoutMinutes => $composableBuilder(
    column: $table.lockTimeoutMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get trackingMode => $composableBuilder(
    column: $table.trackingMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unitWeight => $composableBuilder(
    column: $table.unitWeight,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unitTemperature => $composableBuilder(
    column: $table.unitTemperature,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unitHeight => $composableBuilder(
    column: $table.unitHeight,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get waterUnit => $composableBuilder(
    column: $table.waterUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hideInRecents => $composableBuilder(
    column: $table.hideInRecents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get firstDayOfWeek => $composableBuilder(
    column: $table.firstDayOfWeek,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastActivityDate => $composableBuilder(
    column: $table.lastActivityDate,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableOrderingComposer({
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

  ColumnOrderings<String> get pinHash => $composableBuilder(
    column: $table.pinHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get biometricEnabled => $composableBuilder(
    column: $table.biometricEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get theme => $composableBuilder(
    column: $table.theme,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lockTimeoutMinutes => $composableBuilder(
    column: $table.lockTimeoutMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get trackingMode => $composableBuilder(
    column: $table.trackingMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unitWeight => $composableBuilder(
    column: $table.unitWeight,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unitTemperature => $composableBuilder(
    column: $table.unitTemperature,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unitHeight => $composableBuilder(
    column: $table.unitHeight,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get waterUnit => $composableBuilder(
    column: $table.waterUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hideInRecents => $composableBuilder(
    column: $table.hideInRecents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get firstDayOfWeek => $composableBuilder(
    column: $table.firstDayOfWeek,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastActivityDate => $composableBuilder(
    column: $table.lastActivityDate,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get pinHash =>
      $composableBuilder(column: $table.pinHash, builder: (column) => column);

  GeneratedColumn<bool> get biometricEnabled => $composableBuilder(
    column: $table.biometricEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<String> get theme =>
      $composableBuilder(column: $table.theme, builder: (column) => column);

  GeneratedColumn<int> get lockTimeoutMinutes => $composableBuilder(
    column: $table.lockTimeoutMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get trackingMode => $composableBuilder(
    column: $table.trackingMode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get unitWeight => $composableBuilder(
    column: $table.unitWeight,
    builder: (column) => column,
  );

  GeneratedColumn<String> get unitTemperature => $composableBuilder(
    column: $table.unitTemperature,
    builder: (column) => column,
  );

  GeneratedColumn<String> get unitHeight => $composableBuilder(
    column: $table.unitHeight,
    builder: (column) => column,
  );

  GeneratedColumn<String> get waterUnit =>
      $composableBuilder(column: $table.waterUnit, builder: (column) => column);

  GeneratedColumn<bool> get hideInRecents => $composableBuilder(
    column: $table.hideInRecents,
    builder: (column) => column,
  );

  GeneratedColumn<int> get firstDayOfWeek => $composableBuilder(
    column: $table.firstDayOfWeek,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastActivityDate => $composableBuilder(
    column: $table.lastActivityDate,
    builder: (column) => column,
  );
}

class $$SettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SettingsTable,
          Setting,
          $$SettingsTableFilterComposer,
          $$SettingsTableOrderingComposer,
          $$SettingsTableAnnotationComposer,
          $$SettingsTableCreateCompanionBuilder,
          $$SettingsTableUpdateCompanionBuilder,
          (Setting, BaseReferences<_$AppDatabase, $SettingsTable, Setting>),
          Setting,
          PrefetchHooks Function()
        > {
  $$SettingsTableTableManager(_$AppDatabase db, $SettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> pinHash = const Value.absent(),
                Value<bool> biometricEnabled = const Value.absent(),
                Value<String> theme = const Value.absent(),
                Value<int> lockTimeoutMinutes = const Value.absent(),
                Value<String> trackingMode = const Value.absent(),
                Value<String> unitWeight = const Value.absent(),
                Value<String> unitTemperature = const Value.absent(),
                Value<String> unitHeight = const Value.absent(),
                Value<String> waterUnit = const Value.absent(),
                Value<bool> hideInRecents = const Value.absent(),
                Value<int> firstDayOfWeek = const Value.absent(),
                Value<DateTime?> lastActivityDate = const Value.absent(),
              }) => SettingsCompanion(
                id: id,
                pinHash: pinHash,
                biometricEnabled: biometricEnabled,
                theme: theme,
                lockTimeoutMinutes: lockTimeoutMinutes,
                trackingMode: trackingMode,
                unitWeight: unitWeight,
                unitTemperature: unitTemperature,
                unitHeight: unitHeight,
                waterUnit: waterUnit,
                hideInRecents: hideInRecents,
                firstDayOfWeek: firstDayOfWeek,
                lastActivityDate: lastActivityDate,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> pinHash = const Value.absent(),
                Value<bool> biometricEnabled = const Value.absent(),
                Value<String> theme = const Value.absent(),
                Value<int> lockTimeoutMinutes = const Value.absent(),
                Value<String> trackingMode = const Value.absent(),
                Value<String> unitWeight = const Value.absent(),
                Value<String> unitTemperature = const Value.absent(),
                Value<String> unitHeight = const Value.absent(),
                Value<String> waterUnit = const Value.absent(),
                Value<bool> hideInRecents = const Value.absent(),
                Value<int> firstDayOfWeek = const Value.absent(),
                Value<DateTime?> lastActivityDate = const Value.absent(),
              }) => SettingsCompanion.insert(
                id: id,
                pinHash: pinHash,
                biometricEnabled: biometricEnabled,
                theme: theme,
                lockTimeoutMinutes: lockTimeoutMinutes,
                trackingMode: trackingMode,
                unitWeight: unitWeight,
                unitTemperature: unitTemperature,
                unitHeight: unitHeight,
                waterUnit: waterUnit,
                hideInRecents: hideInRecents,
                firstDayOfWeek: firstDayOfWeek,
                lastActivityDate: lastActivityDate,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SettingsTable,
      Setting,
      $$SettingsTableFilterComposer,
      $$SettingsTableOrderingComposer,
      $$SettingsTableAnnotationComposer,
      $$SettingsTableCreateCompanionBuilder,
      $$SettingsTableUpdateCompanionBuilder,
      (Setting, BaseReferences<_$AppDatabase, $SettingsTable, Setting>),
      Setting,
      PrefetchHooks Function()
    >;
typedef $$UserProfilesTableCreateCompanionBuilder =
    UserProfilesCompanion Function({
      Value<int> id,
      Value<String?> name,
      Value<DateTime?> dateOfBirth,
      Value<int?> averageCycleLengthManual,
      Value<int?> averagePeriodLengthManual,
      Value<bool> hasPcos,
      Value<bool> hasEndometriosis,
      Value<bool> hasThyroidCondition,
      Value<bool> isOnHormonalContraceptive,
      Value<String?> activityLevel,
      Value<String> trackingMode,
      Value<String?> primaryGoals,
      Value<DateTime?> onboardingCompletedAt,
      Value<DateTime> createdAt,
      Value<DateTime?> updatedAt,
      Value<DateTime?> lastPeriodDate,
      Value<int?> lastPeriodDuration,
      Value<int> lutealLength,
    });
typedef $$UserProfilesTableUpdateCompanionBuilder =
    UserProfilesCompanion Function({
      Value<int> id,
      Value<String?> name,
      Value<DateTime?> dateOfBirth,
      Value<int?> averageCycleLengthManual,
      Value<int?> averagePeriodLengthManual,
      Value<bool> hasPcos,
      Value<bool> hasEndometriosis,
      Value<bool> hasThyroidCondition,
      Value<bool> isOnHormonalContraceptive,
      Value<String?> activityLevel,
      Value<String> trackingMode,
      Value<String?> primaryGoals,
      Value<DateTime?> onboardingCompletedAt,
      Value<DateTime> createdAt,
      Value<DateTime?> updatedAt,
      Value<DateTime?> lastPeriodDate,
      Value<int?> lastPeriodDuration,
      Value<int> lutealLength,
    });

class $$UserProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $UserProfilesTable> {
  $$UserProfilesTableFilterComposer({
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

  ColumnFilters<DateTime> get dateOfBirth => $composableBuilder(
    column: $table.dateOfBirth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get averageCycleLengthManual => $composableBuilder(
    column: $table.averageCycleLengthManual,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get averagePeriodLengthManual => $composableBuilder(
    column: $table.averagePeriodLengthManual,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasPcos => $composableBuilder(
    column: $table.hasPcos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasEndometriosis => $composableBuilder(
    column: $table.hasEndometriosis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasThyroidCondition => $composableBuilder(
    column: $table.hasThyroidCondition,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isOnHormonalContraceptive => $composableBuilder(
    column: $table.isOnHormonalContraceptive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get activityLevel => $composableBuilder(
    column: $table.activityLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get trackingMode => $composableBuilder(
    column: $table.trackingMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get primaryGoals => $composableBuilder(
    column: $table.primaryGoals,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get onboardingCompletedAt => $composableBuilder(
    column: $table.onboardingCompletedAt,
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

  ColumnFilters<DateTime> get lastPeriodDate => $composableBuilder(
    column: $table.lastPeriodDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastPeriodDuration => $composableBuilder(
    column: $table.lastPeriodDuration,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lutealLength => $composableBuilder(
    column: $table.lutealLength,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $UserProfilesTable> {
  $$UserProfilesTableOrderingComposer({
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

  ColumnOrderings<DateTime> get dateOfBirth => $composableBuilder(
    column: $table.dateOfBirth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get averageCycleLengthManual => $composableBuilder(
    column: $table.averageCycleLengthManual,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get averagePeriodLengthManual => $composableBuilder(
    column: $table.averagePeriodLengthManual,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasPcos => $composableBuilder(
    column: $table.hasPcos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasEndometriosis => $composableBuilder(
    column: $table.hasEndometriosis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasThyroidCondition => $composableBuilder(
    column: $table.hasThyroidCondition,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isOnHormonalContraceptive => $composableBuilder(
    column: $table.isOnHormonalContraceptive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get activityLevel => $composableBuilder(
    column: $table.activityLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get trackingMode => $composableBuilder(
    column: $table.trackingMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get primaryGoals => $composableBuilder(
    column: $table.primaryGoals,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get onboardingCompletedAt => $composableBuilder(
    column: $table.onboardingCompletedAt,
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

  ColumnOrderings<DateTime> get lastPeriodDate => $composableBuilder(
    column: $table.lastPeriodDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastPeriodDuration => $composableBuilder(
    column: $table.lastPeriodDuration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lutealLength => $composableBuilder(
    column: $table.lutealLength,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserProfilesTable> {
  $$UserProfilesTableAnnotationComposer({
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

  GeneratedColumn<DateTime> get dateOfBirth => $composableBuilder(
    column: $table.dateOfBirth,
    builder: (column) => column,
  );

  GeneratedColumn<int> get averageCycleLengthManual => $composableBuilder(
    column: $table.averageCycleLengthManual,
    builder: (column) => column,
  );

  GeneratedColumn<int> get averagePeriodLengthManual => $composableBuilder(
    column: $table.averagePeriodLengthManual,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hasPcos =>
      $composableBuilder(column: $table.hasPcos, builder: (column) => column);

  GeneratedColumn<bool> get hasEndometriosis => $composableBuilder(
    column: $table.hasEndometriosis,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hasThyroidCondition => $composableBuilder(
    column: $table.hasThyroidCondition,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isOnHormonalContraceptive => $composableBuilder(
    column: $table.isOnHormonalContraceptive,
    builder: (column) => column,
  );

  GeneratedColumn<String> get activityLevel => $composableBuilder(
    column: $table.activityLevel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get trackingMode => $composableBuilder(
    column: $table.trackingMode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get primaryGoals => $composableBuilder(
    column: $table.primaryGoals,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get onboardingCompletedAt => $composableBuilder(
    column: $table.onboardingCompletedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get lastPeriodDate => $composableBuilder(
    column: $table.lastPeriodDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastPeriodDuration => $composableBuilder(
    column: $table.lastPeriodDuration,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lutealLength => $composableBuilder(
    column: $table.lutealLength,
    builder: (column) => column,
  );
}

class $$UserProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserProfilesTable,
          UserProfile,
          $$UserProfilesTableFilterComposer,
          $$UserProfilesTableOrderingComposer,
          $$UserProfilesTableAnnotationComposer,
          $$UserProfilesTableCreateCompanionBuilder,
          $$UserProfilesTableUpdateCompanionBuilder,
          (
            UserProfile,
            BaseReferences<_$AppDatabase, $UserProfilesTable, UserProfile>,
          ),
          UserProfile,
          PrefetchHooks Function()
        > {
  $$UserProfilesTableTableManager(_$AppDatabase db, $UserProfilesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> name = const Value.absent(),
                Value<DateTime?> dateOfBirth = const Value.absent(),
                Value<int?> averageCycleLengthManual = const Value.absent(),
                Value<int?> averagePeriodLengthManual = const Value.absent(),
                Value<bool> hasPcos = const Value.absent(),
                Value<bool> hasEndometriosis = const Value.absent(),
                Value<bool> hasThyroidCondition = const Value.absent(),
                Value<bool> isOnHormonalContraceptive = const Value.absent(),
                Value<String?> activityLevel = const Value.absent(),
                Value<String> trackingMode = const Value.absent(),
                Value<String?> primaryGoals = const Value.absent(),
                Value<DateTime?> onboardingCompletedAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<DateTime?> lastPeriodDate = const Value.absent(),
                Value<int?> lastPeriodDuration = const Value.absent(),
                Value<int> lutealLength = const Value.absent(),
              }) => UserProfilesCompanion(
                id: id,
                name: name,
                dateOfBirth: dateOfBirth,
                averageCycleLengthManual: averageCycleLengthManual,
                averagePeriodLengthManual: averagePeriodLengthManual,
                hasPcos: hasPcos,
                hasEndometriosis: hasEndometriosis,
                hasThyroidCondition: hasThyroidCondition,
                isOnHormonalContraceptive: isOnHormonalContraceptive,
                activityLevel: activityLevel,
                trackingMode: trackingMode,
                primaryGoals: primaryGoals,
                onboardingCompletedAt: onboardingCompletedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                lastPeriodDate: lastPeriodDate,
                lastPeriodDuration: lastPeriodDuration,
                lutealLength: lutealLength,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> name = const Value.absent(),
                Value<DateTime?> dateOfBirth = const Value.absent(),
                Value<int?> averageCycleLengthManual = const Value.absent(),
                Value<int?> averagePeriodLengthManual = const Value.absent(),
                Value<bool> hasPcos = const Value.absent(),
                Value<bool> hasEndometriosis = const Value.absent(),
                Value<bool> hasThyroidCondition = const Value.absent(),
                Value<bool> isOnHormonalContraceptive = const Value.absent(),
                Value<String?> activityLevel = const Value.absent(),
                Value<String> trackingMode = const Value.absent(),
                Value<String?> primaryGoals = const Value.absent(),
                Value<DateTime?> onboardingCompletedAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<DateTime?> lastPeriodDate = const Value.absent(),
                Value<int?> lastPeriodDuration = const Value.absent(),
                Value<int> lutealLength = const Value.absent(),
              }) => UserProfilesCompanion.insert(
                id: id,
                name: name,
                dateOfBirth: dateOfBirth,
                averageCycleLengthManual: averageCycleLengthManual,
                averagePeriodLengthManual: averagePeriodLengthManual,
                hasPcos: hasPcos,
                hasEndometriosis: hasEndometriosis,
                hasThyroidCondition: hasThyroidCondition,
                isOnHormonalContraceptive: isOnHormonalContraceptive,
                activityLevel: activityLevel,
                trackingMode: trackingMode,
                primaryGoals: primaryGoals,
                onboardingCompletedAt: onboardingCompletedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                lastPeriodDate: lastPeriodDate,
                lastPeriodDuration: lastPeriodDuration,
                lutealLength: lutealLength,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserProfilesTable,
      UserProfile,
      $$UserProfilesTableFilterComposer,
      $$UserProfilesTableOrderingComposer,
      $$UserProfilesTableAnnotationComposer,
      $$UserProfilesTableCreateCompanionBuilder,
      $$UserProfilesTableUpdateCompanionBuilder,
      (
        UserProfile,
        BaseReferences<_$AppDatabase, $UserProfilesTable, UserProfile>,
      ),
      UserProfile,
      PrefetchHooks Function()
    >;
typedef $$PredictionCacheTableCreateCompanionBuilder =
    PredictionCacheCompanion Function({
      Value<int> id,
      required DateTime generatedAt,
      Value<double> averageCycleLength,
      Value<double> averagePeriodLength,
      Value<double> stdDev,
      Value<bool> irregularFlag,
      Value<String> confidenceLevel,
      Value<bool> isBootstrap,
      required String futureCyclesJson,
      Value<DateTime?> fertileWindowStart,
      Value<DateTime?> fertileWindowEnd,
      Value<DateTime?> ovulationDate,
      Value<DateTime?> nextPeriodStart,
      Value<DateTime?> nextPeriodEnd,
    });
typedef $$PredictionCacheTableUpdateCompanionBuilder =
    PredictionCacheCompanion Function({
      Value<int> id,
      Value<DateTime> generatedAt,
      Value<double> averageCycleLength,
      Value<double> averagePeriodLength,
      Value<double> stdDev,
      Value<bool> irregularFlag,
      Value<String> confidenceLevel,
      Value<bool> isBootstrap,
      Value<String> futureCyclesJson,
      Value<DateTime?> fertileWindowStart,
      Value<DateTime?> fertileWindowEnd,
      Value<DateTime?> ovulationDate,
      Value<DateTime?> nextPeriodStart,
      Value<DateTime?> nextPeriodEnd,
    });

class $$PredictionCacheTableFilterComposer
    extends Composer<_$AppDatabase, $PredictionCacheTable> {
  $$PredictionCacheTableFilterComposer({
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

  ColumnFilters<DateTime> get generatedAt => $composableBuilder(
    column: $table.generatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get averageCycleLength => $composableBuilder(
    column: $table.averageCycleLength,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get averagePeriodLength => $composableBuilder(
    column: $table.averagePeriodLength,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get stdDev => $composableBuilder(
    column: $table.stdDev,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get irregularFlag => $composableBuilder(
    column: $table.irregularFlag,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get confidenceLevel => $composableBuilder(
    column: $table.confidenceLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isBootstrap => $composableBuilder(
    column: $table.isBootstrap,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get futureCyclesJson => $composableBuilder(
    column: $table.futureCyclesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fertileWindowStart => $composableBuilder(
    column: $table.fertileWindowStart,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fertileWindowEnd => $composableBuilder(
    column: $table.fertileWindowEnd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get ovulationDate => $composableBuilder(
    column: $table.ovulationDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextPeriodStart => $composableBuilder(
    column: $table.nextPeriodStart,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextPeriodEnd => $composableBuilder(
    column: $table.nextPeriodEnd,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PredictionCacheTableOrderingComposer
    extends Composer<_$AppDatabase, $PredictionCacheTable> {
  $$PredictionCacheTableOrderingComposer({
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

  ColumnOrderings<DateTime> get generatedAt => $composableBuilder(
    column: $table.generatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get averageCycleLength => $composableBuilder(
    column: $table.averageCycleLength,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get averagePeriodLength => $composableBuilder(
    column: $table.averagePeriodLength,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get stdDev => $composableBuilder(
    column: $table.stdDev,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get irregularFlag => $composableBuilder(
    column: $table.irregularFlag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get confidenceLevel => $composableBuilder(
    column: $table.confidenceLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isBootstrap => $composableBuilder(
    column: $table.isBootstrap,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get futureCyclesJson => $composableBuilder(
    column: $table.futureCyclesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fertileWindowStart => $composableBuilder(
    column: $table.fertileWindowStart,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fertileWindowEnd => $composableBuilder(
    column: $table.fertileWindowEnd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get ovulationDate => $composableBuilder(
    column: $table.ovulationDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextPeriodStart => $composableBuilder(
    column: $table.nextPeriodStart,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextPeriodEnd => $composableBuilder(
    column: $table.nextPeriodEnd,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PredictionCacheTableAnnotationComposer
    extends Composer<_$AppDatabase, $PredictionCacheTable> {
  $$PredictionCacheTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get generatedAt => $composableBuilder(
    column: $table.generatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<double> get averageCycleLength => $composableBuilder(
    column: $table.averageCycleLength,
    builder: (column) => column,
  );

  GeneratedColumn<double> get averagePeriodLength => $composableBuilder(
    column: $table.averagePeriodLength,
    builder: (column) => column,
  );

  GeneratedColumn<double> get stdDev =>
      $composableBuilder(column: $table.stdDev, builder: (column) => column);

  GeneratedColumn<bool> get irregularFlag => $composableBuilder(
    column: $table.irregularFlag,
    builder: (column) => column,
  );

  GeneratedColumn<String> get confidenceLevel => $composableBuilder(
    column: $table.confidenceLevel,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isBootstrap => $composableBuilder(
    column: $table.isBootstrap,
    builder: (column) => column,
  );

  GeneratedColumn<String> get futureCyclesJson => $composableBuilder(
    column: $table.futureCyclesJson,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fertileWindowStart => $composableBuilder(
    column: $table.fertileWindowStart,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fertileWindowEnd => $composableBuilder(
    column: $table.fertileWindowEnd,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get ovulationDate => $composableBuilder(
    column: $table.ovulationDate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get nextPeriodStart => $composableBuilder(
    column: $table.nextPeriodStart,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get nextPeriodEnd => $composableBuilder(
    column: $table.nextPeriodEnd,
    builder: (column) => column,
  );
}

class $$PredictionCacheTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PredictionCacheTable,
          PredictionCacheData,
          $$PredictionCacheTableFilterComposer,
          $$PredictionCacheTableOrderingComposer,
          $$PredictionCacheTableAnnotationComposer,
          $$PredictionCacheTableCreateCompanionBuilder,
          $$PredictionCacheTableUpdateCompanionBuilder,
          (
            PredictionCacheData,
            BaseReferences<
              _$AppDatabase,
              $PredictionCacheTable,
              PredictionCacheData
            >,
          ),
          PredictionCacheData,
          PrefetchHooks Function()
        > {
  $$PredictionCacheTableTableManager(
    _$AppDatabase db,
    $PredictionCacheTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PredictionCacheTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PredictionCacheTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PredictionCacheTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> generatedAt = const Value.absent(),
                Value<double> averageCycleLength = const Value.absent(),
                Value<double> averagePeriodLength = const Value.absent(),
                Value<double> stdDev = const Value.absent(),
                Value<bool> irregularFlag = const Value.absent(),
                Value<String> confidenceLevel = const Value.absent(),
                Value<bool> isBootstrap = const Value.absent(),
                Value<String> futureCyclesJson = const Value.absent(),
                Value<DateTime?> fertileWindowStart = const Value.absent(),
                Value<DateTime?> fertileWindowEnd = const Value.absent(),
                Value<DateTime?> ovulationDate = const Value.absent(),
                Value<DateTime?> nextPeriodStart = const Value.absent(),
                Value<DateTime?> nextPeriodEnd = const Value.absent(),
              }) => PredictionCacheCompanion(
                id: id,
                generatedAt: generatedAt,
                averageCycleLength: averageCycleLength,
                averagePeriodLength: averagePeriodLength,
                stdDev: stdDev,
                irregularFlag: irregularFlag,
                confidenceLevel: confidenceLevel,
                isBootstrap: isBootstrap,
                futureCyclesJson: futureCyclesJson,
                fertileWindowStart: fertileWindowStart,
                fertileWindowEnd: fertileWindowEnd,
                ovulationDate: ovulationDate,
                nextPeriodStart: nextPeriodStart,
                nextPeriodEnd: nextPeriodEnd,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime generatedAt,
                Value<double> averageCycleLength = const Value.absent(),
                Value<double> averagePeriodLength = const Value.absent(),
                Value<double> stdDev = const Value.absent(),
                Value<bool> irregularFlag = const Value.absent(),
                Value<String> confidenceLevel = const Value.absent(),
                Value<bool> isBootstrap = const Value.absent(),
                required String futureCyclesJson,
                Value<DateTime?> fertileWindowStart = const Value.absent(),
                Value<DateTime?> fertileWindowEnd = const Value.absent(),
                Value<DateTime?> ovulationDate = const Value.absent(),
                Value<DateTime?> nextPeriodStart = const Value.absent(),
                Value<DateTime?> nextPeriodEnd = const Value.absent(),
              }) => PredictionCacheCompanion.insert(
                id: id,
                generatedAt: generatedAt,
                averageCycleLength: averageCycleLength,
                averagePeriodLength: averagePeriodLength,
                stdDev: stdDev,
                irregularFlag: irregularFlag,
                confidenceLevel: confidenceLevel,
                isBootstrap: isBootstrap,
                futureCyclesJson: futureCyclesJson,
                fertileWindowStart: fertileWindowStart,
                fertileWindowEnd: fertileWindowEnd,
                ovulationDate: ovulationDate,
                nextPeriodStart: nextPeriodStart,
                nextPeriodEnd: nextPeriodEnd,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PredictionCacheTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PredictionCacheTable,
      PredictionCacheData,
      $$PredictionCacheTableFilterComposer,
      $$PredictionCacheTableOrderingComposer,
      $$PredictionCacheTableAnnotationComposer,
      $$PredictionCacheTableCreateCompanionBuilder,
      $$PredictionCacheTableUpdateCompanionBuilder,
      (
        PredictionCacheData,
        BaseReferences<
          _$AppDatabase,
          $PredictionCacheTable,
          PredictionCacheData
        >,
      ),
      PredictionCacheData,
      PrefetchHooks Function()
    >;
typedef $$DailyCheckinStateTableCreateCompanionBuilder =
    DailyCheckinStateCompanion Function({
      required DateTime logDate,
      Value<DateTime?> startedAt,
      Value<DateTime?> completedAt,
      Value<bool> skipped,
      Value<bool> promptShown,
      Value<int> rowid,
    });
typedef $$DailyCheckinStateTableUpdateCompanionBuilder =
    DailyCheckinStateCompanion Function({
      Value<DateTime> logDate,
      Value<DateTime?> startedAt,
      Value<DateTime?> completedAt,
      Value<bool> skipped,
      Value<bool> promptShown,
      Value<int> rowid,
    });

class $$DailyCheckinStateTableFilterComposer
    extends Composer<_$AppDatabase, $DailyCheckinStateTable> {
  $$DailyCheckinStateTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<DateTime> get logDate => $composableBuilder(
    column: $table.logDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get skipped => $composableBuilder(
    column: $table.skipped,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get promptShown => $composableBuilder(
    column: $table.promptShown,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DailyCheckinStateTableOrderingComposer
    extends Composer<_$AppDatabase, $DailyCheckinStateTable> {
  $$DailyCheckinStateTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<DateTime> get logDate => $composableBuilder(
    column: $table.logDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get skipped => $composableBuilder(
    column: $table.skipped,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get promptShown => $composableBuilder(
    column: $table.promptShown,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DailyCheckinStateTableAnnotationComposer
    extends Composer<_$AppDatabase, $DailyCheckinStateTable> {
  $$DailyCheckinStateTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<DateTime> get logDate =>
      $composableBuilder(column: $table.logDate, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get skipped =>
      $composableBuilder(column: $table.skipped, builder: (column) => column);

  GeneratedColumn<bool> get promptShown => $composableBuilder(
    column: $table.promptShown,
    builder: (column) => column,
  );
}

class $$DailyCheckinStateTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DailyCheckinStateTable,
          DailyCheckinStateData,
          $$DailyCheckinStateTableFilterComposer,
          $$DailyCheckinStateTableOrderingComposer,
          $$DailyCheckinStateTableAnnotationComposer,
          $$DailyCheckinStateTableCreateCompanionBuilder,
          $$DailyCheckinStateTableUpdateCompanionBuilder,
          (
            DailyCheckinStateData,
            BaseReferences<
              _$AppDatabase,
              $DailyCheckinStateTable,
              DailyCheckinStateData
            >,
          ),
          DailyCheckinStateData,
          PrefetchHooks Function()
        > {
  $$DailyCheckinStateTableTableManager(
    _$AppDatabase db,
    $DailyCheckinStateTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DailyCheckinStateTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DailyCheckinStateTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DailyCheckinStateTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<DateTime> logDate = const Value.absent(),
                Value<DateTime?> startedAt = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<bool> skipped = const Value.absent(),
                Value<bool> promptShown = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DailyCheckinStateCompanion(
                logDate: logDate,
                startedAt: startedAt,
                completedAt: completedAt,
                skipped: skipped,
                promptShown: promptShown,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required DateTime logDate,
                Value<DateTime?> startedAt = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<bool> skipped = const Value.absent(),
                Value<bool> promptShown = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DailyCheckinStateCompanion.insert(
                logDate: logDate,
                startedAt: startedAt,
                completedAt: completedAt,
                skipped: skipped,
                promptShown: promptShown,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DailyCheckinStateTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DailyCheckinStateTable,
      DailyCheckinStateData,
      $$DailyCheckinStateTableFilterComposer,
      $$DailyCheckinStateTableOrderingComposer,
      $$DailyCheckinStateTableAnnotationComposer,
      $$DailyCheckinStateTableCreateCompanionBuilder,
      $$DailyCheckinStateTableUpdateCompanionBuilder,
      (
        DailyCheckinStateData,
        BaseReferences<
          _$AppDatabase,
          $DailyCheckinStateTable,
          DailyCheckinStateData
        >,
      ),
      DailyCheckinStateData,
      PrefetchHooks Function()
    >;
typedef $$IntelligenceCardsTableCreateCompanionBuilder =
    IntelligenceCardsCompanion Function({
      Value<int> id,
      required String cardKey,
      required String title,
      Value<String?> subtitle,
      Value<String?> bodyText,
      required String cardType,
      required String trackingModes,
      Value<String?> phases,
      Value<String?> requiresFlags,
      Value<String?> excludesFlags,
      Value<int> minCyclesLogged,
      Value<int> priority,
      Value<String?> imageAsset,
      Value<String?> actionRoute,
      Value<bool> isActive,
    });
typedef $$IntelligenceCardsTableUpdateCompanionBuilder =
    IntelligenceCardsCompanion Function({
      Value<int> id,
      Value<String> cardKey,
      Value<String> title,
      Value<String?> subtitle,
      Value<String?> bodyText,
      Value<String> cardType,
      Value<String> trackingModes,
      Value<String?> phases,
      Value<String?> requiresFlags,
      Value<String?> excludesFlags,
      Value<int> minCyclesLogged,
      Value<int> priority,
      Value<String?> imageAsset,
      Value<String?> actionRoute,
      Value<bool> isActive,
    });

final class $$IntelligenceCardsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $IntelligenceCardsTable,
          IntelligenceCardData
        > {
  $$IntelligenceCardsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $DashboardCardFeedTable,
    List<DashboardCardFeedData>
  >
  _dashboardCardFeedRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.dashboardCardFeed,
        aliasName: $_aliasNameGenerator(
          db.intelligenceCards.cardKey,
          db.dashboardCardFeed.cardKey,
        ),
      );

  $$DashboardCardFeedTableProcessedTableManager get dashboardCardFeedRefs {
    final manager =
        $$DashboardCardFeedTableTableManager(
          $_db,
          $_db.dashboardCardFeed,
        ).filter(
          (f) => f.cardKey.cardKey.sqlEquals($_itemColumn<String>('card_key')!),
        );

    final cache = $_typedResult.readTableOrNull(
      _dashboardCardFeedRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$IntelligenceCardsTableFilterComposer
    extends Composer<_$AppDatabase, $IntelligenceCardsTable> {
  $$IntelligenceCardsTableFilterComposer({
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

  ColumnFilters<String> get cardKey => $composableBuilder(
    column: $table.cardKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subtitle => $composableBuilder(
    column: $table.subtitle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bodyText => $composableBuilder(
    column: $table.bodyText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cardType => $composableBuilder(
    column: $table.cardType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get trackingModes => $composableBuilder(
    column: $table.trackingModes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phases => $composableBuilder(
    column: $table.phases,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get requiresFlags => $composableBuilder(
    column: $table.requiresFlags,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get excludesFlags => $composableBuilder(
    column: $table.excludesFlags,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get minCyclesLogged => $composableBuilder(
    column: $table.minCyclesLogged,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageAsset => $composableBuilder(
    column: $table.imageAsset,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actionRoute => $composableBuilder(
    column: $table.actionRoute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> dashboardCardFeedRefs(
    Expression<bool> Function($$DashboardCardFeedTableFilterComposer f) f,
  ) {
    final $$DashboardCardFeedTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cardKey,
      referencedTable: $db.dashboardCardFeed,
      getReferencedColumn: (t) => t.cardKey,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DashboardCardFeedTableFilterComposer(
            $db: $db,
            $table: $db.dashboardCardFeed,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$IntelligenceCardsTableOrderingComposer
    extends Composer<_$AppDatabase, $IntelligenceCardsTable> {
  $$IntelligenceCardsTableOrderingComposer({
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

  ColumnOrderings<String> get cardKey => $composableBuilder(
    column: $table.cardKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subtitle => $composableBuilder(
    column: $table.subtitle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bodyText => $composableBuilder(
    column: $table.bodyText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cardType => $composableBuilder(
    column: $table.cardType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get trackingModes => $composableBuilder(
    column: $table.trackingModes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phases => $composableBuilder(
    column: $table.phases,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get requiresFlags => $composableBuilder(
    column: $table.requiresFlags,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get excludesFlags => $composableBuilder(
    column: $table.excludesFlags,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minCyclesLogged => $composableBuilder(
    column: $table.minCyclesLogged,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageAsset => $composableBuilder(
    column: $table.imageAsset,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actionRoute => $composableBuilder(
    column: $table.actionRoute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$IntelligenceCardsTableAnnotationComposer
    extends Composer<_$AppDatabase, $IntelligenceCardsTable> {
  $$IntelligenceCardsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get cardKey =>
      $composableBuilder(column: $table.cardKey, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get subtitle =>
      $composableBuilder(column: $table.subtitle, builder: (column) => column);

  GeneratedColumn<String> get bodyText =>
      $composableBuilder(column: $table.bodyText, builder: (column) => column);

  GeneratedColumn<String> get cardType =>
      $composableBuilder(column: $table.cardType, builder: (column) => column);

  GeneratedColumn<String> get trackingModes => $composableBuilder(
    column: $table.trackingModes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get phases =>
      $composableBuilder(column: $table.phases, builder: (column) => column);

  GeneratedColumn<String> get requiresFlags => $composableBuilder(
    column: $table.requiresFlags,
    builder: (column) => column,
  );

  GeneratedColumn<String> get excludesFlags => $composableBuilder(
    column: $table.excludesFlags,
    builder: (column) => column,
  );

  GeneratedColumn<int> get minCyclesLogged => $composableBuilder(
    column: $table.minCyclesLogged,
    builder: (column) => column,
  );

  GeneratedColumn<int> get priority =>
      $composableBuilder(column: $table.priority, builder: (column) => column);

  GeneratedColumn<String> get imageAsset => $composableBuilder(
    column: $table.imageAsset,
    builder: (column) => column,
  );

  GeneratedColumn<String> get actionRoute => $composableBuilder(
    column: $table.actionRoute,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  Expression<T> dashboardCardFeedRefs<T extends Object>(
    Expression<T> Function($$DashboardCardFeedTableAnnotationComposer a) f,
  ) {
    final $$DashboardCardFeedTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.cardKey,
          referencedTable: $db.dashboardCardFeed,
          getReferencedColumn: (t) => t.cardKey,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$DashboardCardFeedTableAnnotationComposer(
                $db: $db,
                $table: $db.dashboardCardFeed,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$IntelligenceCardsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $IntelligenceCardsTable,
          IntelligenceCardData,
          $$IntelligenceCardsTableFilterComposer,
          $$IntelligenceCardsTableOrderingComposer,
          $$IntelligenceCardsTableAnnotationComposer,
          $$IntelligenceCardsTableCreateCompanionBuilder,
          $$IntelligenceCardsTableUpdateCompanionBuilder,
          (IntelligenceCardData, $$IntelligenceCardsTableReferences),
          IntelligenceCardData,
          PrefetchHooks Function({bool dashboardCardFeedRefs})
        > {
  $$IntelligenceCardsTableTableManager(
    _$AppDatabase db,
    $IntelligenceCardsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$IntelligenceCardsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$IntelligenceCardsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$IntelligenceCardsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> cardKey = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> subtitle = const Value.absent(),
                Value<String?> bodyText = const Value.absent(),
                Value<String> cardType = const Value.absent(),
                Value<String> trackingModes = const Value.absent(),
                Value<String?> phases = const Value.absent(),
                Value<String?> requiresFlags = const Value.absent(),
                Value<String?> excludesFlags = const Value.absent(),
                Value<int> minCyclesLogged = const Value.absent(),
                Value<int> priority = const Value.absent(),
                Value<String?> imageAsset = const Value.absent(),
                Value<String?> actionRoute = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
              }) => IntelligenceCardsCompanion(
                id: id,
                cardKey: cardKey,
                title: title,
                subtitle: subtitle,
                bodyText: bodyText,
                cardType: cardType,
                trackingModes: trackingModes,
                phases: phases,
                requiresFlags: requiresFlags,
                excludesFlags: excludesFlags,
                minCyclesLogged: minCyclesLogged,
                priority: priority,
                imageAsset: imageAsset,
                actionRoute: actionRoute,
                isActive: isActive,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String cardKey,
                required String title,
                Value<String?> subtitle = const Value.absent(),
                Value<String?> bodyText = const Value.absent(),
                required String cardType,
                required String trackingModes,
                Value<String?> phases = const Value.absent(),
                Value<String?> requiresFlags = const Value.absent(),
                Value<String?> excludesFlags = const Value.absent(),
                Value<int> minCyclesLogged = const Value.absent(),
                Value<int> priority = const Value.absent(),
                Value<String?> imageAsset = const Value.absent(),
                Value<String?> actionRoute = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
              }) => IntelligenceCardsCompanion.insert(
                id: id,
                cardKey: cardKey,
                title: title,
                subtitle: subtitle,
                bodyText: bodyText,
                cardType: cardType,
                trackingModes: trackingModes,
                phases: phases,
                requiresFlags: requiresFlags,
                excludesFlags: excludesFlags,
                minCyclesLogged: minCyclesLogged,
                priority: priority,
                imageAsset: imageAsset,
                actionRoute: actionRoute,
                isActive: isActive,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$IntelligenceCardsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({dashboardCardFeedRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (dashboardCardFeedRefs) db.dashboardCardFeed,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (dashboardCardFeedRefs)
                    await $_getPrefetchedData<
                      IntelligenceCardData,
                      $IntelligenceCardsTable,
                      DashboardCardFeedData
                    >(
                      currentTable: table,
                      referencedTable: $$IntelligenceCardsTableReferences
                          ._dashboardCardFeedRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$IntelligenceCardsTableReferences(
                            db,
                            table,
                            p0,
                          ).dashboardCardFeedRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.cardKey == item.cardKey,
                          ),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$IntelligenceCardsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $IntelligenceCardsTable,
      IntelligenceCardData,
      $$IntelligenceCardsTableFilterComposer,
      $$IntelligenceCardsTableOrderingComposer,
      $$IntelligenceCardsTableAnnotationComposer,
      $$IntelligenceCardsTableCreateCompanionBuilder,
      $$IntelligenceCardsTableUpdateCompanionBuilder,
      (IntelligenceCardData, $$IntelligenceCardsTableReferences),
      IntelligenceCardData,
      PrefetchHooks Function({bool dashboardCardFeedRefs})
    >;
typedef $$DashboardCardFeedTableCreateCompanionBuilder =
    DashboardCardFeedCompanion Function({
      Value<int> id,
      required DateTime feedDate,
      required String cardKey,
      required int displayRank,
      required String section,
      Value<bool> dismissed,
      Value<bool> tapped,
      Value<DateTime> generatedAt,
    });
typedef $$DashboardCardFeedTableUpdateCompanionBuilder =
    DashboardCardFeedCompanion Function({
      Value<int> id,
      Value<DateTime> feedDate,
      Value<String> cardKey,
      Value<int> displayRank,
      Value<String> section,
      Value<bool> dismissed,
      Value<bool> tapped,
      Value<DateTime> generatedAt,
    });

final class $$DashboardCardFeedTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $DashboardCardFeedTable,
          DashboardCardFeedData
        > {
  $$DashboardCardFeedTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $IntelligenceCardsTable _cardKeyTable(_$AppDatabase db) =>
      db.intelligenceCards.createAlias(
        $_aliasNameGenerator(
          db.dashboardCardFeed.cardKey,
          db.intelligenceCards.cardKey,
        ),
      );

  $$IntelligenceCardsTableProcessedTableManager get cardKey {
    final $_column = $_itemColumn<String>('card_key')!;

    final manager = $$IntelligenceCardsTableTableManager(
      $_db,
      $_db.intelligenceCards,
    ).filter((f) => f.cardKey.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cardKeyTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DashboardCardFeedTableFilterComposer
    extends Composer<_$AppDatabase, $DashboardCardFeedTable> {
  $$DashboardCardFeedTableFilterComposer({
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

  ColumnFilters<DateTime> get feedDate => $composableBuilder(
    column: $table.feedDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get displayRank => $composableBuilder(
    column: $table.displayRank,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get section => $composableBuilder(
    column: $table.section,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get dismissed => $composableBuilder(
    column: $table.dismissed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get tapped => $composableBuilder(
    column: $table.tapped,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get generatedAt => $composableBuilder(
    column: $table.generatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$IntelligenceCardsTableFilterComposer get cardKey {
    final $$IntelligenceCardsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cardKey,
      referencedTable: $db.intelligenceCards,
      getReferencedColumn: (t) => t.cardKey,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IntelligenceCardsTableFilterComposer(
            $db: $db,
            $table: $db.intelligenceCards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DashboardCardFeedTableOrderingComposer
    extends Composer<_$AppDatabase, $DashboardCardFeedTable> {
  $$DashboardCardFeedTableOrderingComposer({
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

  ColumnOrderings<DateTime> get feedDate => $composableBuilder(
    column: $table.feedDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get displayRank => $composableBuilder(
    column: $table.displayRank,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get section => $composableBuilder(
    column: $table.section,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get dismissed => $composableBuilder(
    column: $table.dismissed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get tapped => $composableBuilder(
    column: $table.tapped,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get generatedAt => $composableBuilder(
    column: $table.generatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$IntelligenceCardsTableOrderingComposer get cardKey {
    final $$IntelligenceCardsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cardKey,
      referencedTable: $db.intelligenceCards,
      getReferencedColumn: (t) => t.cardKey,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IntelligenceCardsTableOrderingComposer(
            $db: $db,
            $table: $db.intelligenceCards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DashboardCardFeedTableAnnotationComposer
    extends Composer<_$AppDatabase, $DashboardCardFeedTable> {
  $$DashboardCardFeedTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get feedDate =>
      $composableBuilder(column: $table.feedDate, builder: (column) => column);

  GeneratedColumn<int> get displayRank => $composableBuilder(
    column: $table.displayRank,
    builder: (column) => column,
  );

  GeneratedColumn<String> get section =>
      $composableBuilder(column: $table.section, builder: (column) => column);

  GeneratedColumn<bool> get dismissed =>
      $composableBuilder(column: $table.dismissed, builder: (column) => column);

  GeneratedColumn<bool> get tapped =>
      $composableBuilder(column: $table.tapped, builder: (column) => column);

  GeneratedColumn<DateTime> get generatedAt => $composableBuilder(
    column: $table.generatedAt,
    builder: (column) => column,
  );

  $$IntelligenceCardsTableAnnotationComposer get cardKey {
    final $$IntelligenceCardsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.cardKey,
          referencedTable: $db.intelligenceCards,
          getReferencedColumn: (t) => t.cardKey,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$IntelligenceCardsTableAnnotationComposer(
                $db: $db,
                $table: $db.intelligenceCards,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$DashboardCardFeedTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DashboardCardFeedTable,
          DashboardCardFeedData,
          $$DashboardCardFeedTableFilterComposer,
          $$DashboardCardFeedTableOrderingComposer,
          $$DashboardCardFeedTableAnnotationComposer,
          $$DashboardCardFeedTableCreateCompanionBuilder,
          $$DashboardCardFeedTableUpdateCompanionBuilder,
          (DashboardCardFeedData, $$DashboardCardFeedTableReferences),
          DashboardCardFeedData,
          PrefetchHooks Function({bool cardKey})
        > {
  $$DashboardCardFeedTableTableManager(
    _$AppDatabase db,
    $DashboardCardFeedTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DashboardCardFeedTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DashboardCardFeedTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DashboardCardFeedTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> feedDate = const Value.absent(),
                Value<String> cardKey = const Value.absent(),
                Value<int> displayRank = const Value.absent(),
                Value<String> section = const Value.absent(),
                Value<bool> dismissed = const Value.absent(),
                Value<bool> tapped = const Value.absent(),
                Value<DateTime> generatedAt = const Value.absent(),
              }) => DashboardCardFeedCompanion(
                id: id,
                feedDate: feedDate,
                cardKey: cardKey,
                displayRank: displayRank,
                section: section,
                dismissed: dismissed,
                tapped: tapped,
                generatedAt: generatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime feedDate,
                required String cardKey,
                required int displayRank,
                required String section,
                Value<bool> dismissed = const Value.absent(),
                Value<bool> tapped = const Value.absent(),
                Value<DateTime> generatedAt = const Value.absent(),
              }) => DashboardCardFeedCompanion.insert(
                id: id,
                feedDate: feedDate,
                cardKey: cardKey,
                displayRank: displayRank,
                section: section,
                dismissed: dismissed,
                tapped: tapped,
                generatedAt: generatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$DashboardCardFeedTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({cardKey = false}) {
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
                    if (cardKey) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.cardKey,
                                referencedTable:
                                    $$DashboardCardFeedTableReferences
                                        ._cardKeyTable(db),
                                referencedColumn:
                                    $$DashboardCardFeedTableReferences
                                        ._cardKeyTable(db)
                                        .cardKey,
                              )
                              as T;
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

typedef $$DashboardCardFeedTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DashboardCardFeedTable,
      DashboardCardFeedData,
      $$DashboardCardFeedTableFilterComposer,
      $$DashboardCardFeedTableOrderingComposer,
      $$DashboardCardFeedTableAnnotationComposer,
      $$DashboardCardFeedTableCreateCompanionBuilder,
      $$DashboardCardFeedTableUpdateCompanionBuilder,
      (DashboardCardFeedData, $$DashboardCardFeedTableReferences),
      DashboardCardFeedData,
      PrefetchHooks Function({bool cardKey})
    >;
typedef $$InsightsCacheTableCreateCompanionBuilder =
    InsightsCacheCompanion Function({
      Value<int> id,
      required DateTime computedAt,
      Value<int> cyclesAnalyzed,
      Value<double?> avgCycleLength,
      Value<double?> avgPeriodLength,
      Value<String?> cycleLengthTrend,
      Value<String?> periodLengthTrend,
      Value<String?> topSymptomsJson,
      Value<String?> symptomPhaseMapJson,
      Value<String?> moodDistributionJson,
      Value<String?> moodPhaseMapJson,
      Value<bool> pmsPatternDetected,
      Value<String?> pmsPatternText,
      Value<int> irregularCyclesCount,
      Value<DateTime?> validUntil,
    });
typedef $$InsightsCacheTableUpdateCompanionBuilder =
    InsightsCacheCompanion Function({
      Value<int> id,
      Value<DateTime> computedAt,
      Value<int> cyclesAnalyzed,
      Value<double?> avgCycleLength,
      Value<double?> avgPeriodLength,
      Value<String?> cycleLengthTrend,
      Value<String?> periodLengthTrend,
      Value<String?> topSymptomsJson,
      Value<String?> symptomPhaseMapJson,
      Value<String?> moodDistributionJson,
      Value<String?> moodPhaseMapJson,
      Value<bool> pmsPatternDetected,
      Value<String?> pmsPatternText,
      Value<int> irregularCyclesCount,
      Value<DateTime?> validUntil,
    });

class $$InsightsCacheTableFilterComposer
    extends Composer<_$AppDatabase, $InsightsCacheTable> {
  $$InsightsCacheTableFilterComposer({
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

  ColumnFilters<DateTime> get computedAt => $composableBuilder(
    column: $table.computedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cyclesAnalyzed => $composableBuilder(
    column: $table.cyclesAnalyzed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get avgCycleLength => $composableBuilder(
    column: $table.avgCycleLength,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get avgPeriodLength => $composableBuilder(
    column: $table.avgPeriodLength,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cycleLengthTrend => $composableBuilder(
    column: $table.cycleLengthTrend,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get periodLengthTrend => $composableBuilder(
    column: $table.periodLengthTrend,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get topSymptomsJson => $composableBuilder(
    column: $table.topSymptomsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get symptomPhaseMapJson => $composableBuilder(
    column: $table.symptomPhaseMapJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get moodDistributionJson => $composableBuilder(
    column: $table.moodDistributionJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get moodPhaseMapJson => $composableBuilder(
    column: $table.moodPhaseMapJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get pmsPatternDetected => $composableBuilder(
    column: $table.pmsPatternDetected,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pmsPatternText => $composableBuilder(
    column: $table.pmsPatternText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get irregularCyclesCount => $composableBuilder(
    column: $table.irregularCyclesCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get validUntil => $composableBuilder(
    column: $table.validUntil,
    builder: (column) => ColumnFilters(column),
  );
}

class $$InsightsCacheTableOrderingComposer
    extends Composer<_$AppDatabase, $InsightsCacheTable> {
  $$InsightsCacheTableOrderingComposer({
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

  ColumnOrderings<DateTime> get computedAt => $composableBuilder(
    column: $table.computedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cyclesAnalyzed => $composableBuilder(
    column: $table.cyclesAnalyzed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get avgCycleLength => $composableBuilder(
    column: $table.avgCycleLength,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get avgPeriodLength => $composableBuilder(
    column: $table.avgPeriodLength,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cycleLengthTrend => $composableBuilder(
    column: $table.cycleLengthTrend,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get periodLengthTrend => $composableBuilder(
    column: $table.periodLengthTrend,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get topSymptomsJson => $composableBuilder(
    column: $table.topSymptomsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get symptomPhaseMapJson => $composableBuilder(
    column: $table.symptomPhaseMapJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get moodDistributionJson => $composableBuilder(
    column: $table.moodDistributionJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get moodPhaseMapJson => $composableBuilder(
    column: $table.moodPhaseMapJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get pmsPatternDetected => $composableBuilder(
    column: $table.pmsPatternDetected,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pmsPatternText => $composableBuilder(
    column: $table.pmsPatternText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get irregularCyclesCount => $composableBuilder(
    column: $table.irregularCyclesCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get validUntil => $composableBuilder(
    column: $table.validUntil,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$InsightsCacheTableAnnotationComposer
    extends Composer<_$AppDatabase, $InsightsCacheTable> {
  $$InsightsCacheTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get computedAt => $composableBuilder(
    column: $table.computedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get cyclesAnalyzed => $composableBuilder(
    column: $table.cyclesAnalyzed,
    builder: (column) => column,
  );

  GeneratedColumn<double> get avgCycleLength => $composableBuilder(
    column: $table.avgCycleLength,
    builder: (column) => column,
  );

  GeneratedColumn<double> get avgPeriodLength => $composableBuilder(
    column: $table.avgPeriodLength,
    builder: (column) => column,
  );

  GeneratedColumn<String> get cycleLengthTrend => $composableBuilder(
    column: $table.cycleLengthTrend,
    builder: (column) => column,
  );

  GeneratedColumn<String> get periodLengthTrend => $composableBuilder(
    column: $table.periodLengthTrend,
    builder: (column) => column,
  );

  GeneratedColumn<String> get topSymptomsJson => $composableBuilder(
    column: $table.topSymptomsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get symptomPhaseMapJson => $composableBuilder(
    column: $table.symptomPhaseMapJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get moodDistributionJson => $composableBuilder(
    column: $table.moodDistributionJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get moodPhaseMapJson => $composableBuilder(
    column: $table.moodPhaseMapJson,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get pmsPatternDetected => $composableBuilder(
    column: $table.pmsPatternDetected,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pmsPatternText => $composableBuilder(
    column: $table.pmsPatternText,
    builder: (column) => column,
  );

  GeneratedColumn<int> get irregularCyclesCount => $composableBuilder(
    column: $table.irregularCyclesCount,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get validUntil => $composableBuilder(
    column: $table.validUntil,
    builder: (column) => column,
  );
}

class $$InsightsCacheTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InsightsCacheTable,
          InsightsCacheData,
          $$InsightsCacheTableFilterComposer,
          $$InsightsCacheTableOrderingComposer,
          $$InsightsCacheTableAnnotationComposer,
          $$InsightsCacheTableCreateCompanionBuilder,
          $$InsightsCacheTableUpdateCompanionBuilder,
          (
            InsightsCacheData,
            BaseReferences<
              _$AppDatabase,
              $InsightsCacheTable,
              InsightsCacheData
            >,
          ),
          InsightsCacheData,
          PrefetchHooks Function()
        > {
  $$InsightsCacheTableTableManager(_$AppDatabase db, $InsightsCacheTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InsightsCacheTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InsightsCacheTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InsightsCacheTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> computedAt = const Value.absent(),
                Value<int> cyclesAnalyzed = const Value.absent(),
                Value<double?> avgCycleLength = const Value.absent(),
                Value<double?> avgPeriodLength = const Value.absent(),
                Value<String?> cycleLengthTrend = const Value.absent(),
                Value<String?> periodLengthTrend = const Value.absent(),
                Value<String?> topSymptomsJson = const Value.absent(),
                Value<String?> symptomPhaseMapJson = const Value.absent(),
                Value<String?> moodDistributionJson = const Value.absent(),
                Value<String?> moodPhaseMapJson = const Value.absent(),
                Value<bool> pmsPatternDetected = const Value.absent(),
                Value<String?> pmsPatternText = const Value.absent(),
                Value<int> irregularCyclesCount = const Value.absent(),
                Value<DateTime?> validUntil = const Value.absent(),
              }) => InsightsCacheCompanion(
                id: id,
                computedAt: computedAt,
                cyclesAnalyzed: cyclesAnalyzed,
                avgCycleLength: avgCycleLength,
                avgPeriodLength: avgPeriodLength,
                cycleLengthTrend: cycleLengthTrend,
                periodLengthTrend: periodLengthTrend,
                topSymptomsJson: topSymptomsJson,
                symptomPhaseMapJson: symptomPhaseMapJson,
                moodDistributionJson: moodDistributionJson,
                moodPhaseMapJson: moodPhaseMapJson,
                pmsPatternDetected: pmsPatternDetected,
                pmsPatternText: pmsPatternText,
                irregularCyclesCount: irregularCyclesCount,
                validUntil: validUntil,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime computedAt,
                Value<int> cyclesAnalyzed = const Value.absent(),
                Value<double?> avgCycleLength = const Value.absent(),
                Value<double?> avgPeriodLength = const Value.absent(),
                Value<String?> cycleLengthTrend = const Value.absent(),
                Value<String?> periodLengthTrend = const Value.absent(),
                Value<String?> topSymptomsJson = const Value.absent(),
                Value<String?> symptomPhaseMapJson = const Value.absent(),
                Value<String?> moodDistributionJson = const Value.absent(),
                Value<String?> moodPhaseMapJson = const Value.absent(),
                Value<bool> pmsPatternDetected = const Value.absent(),
                Value<String?> pmsPatternText = const Value.absent(),
                Value<int> irregularCyclesCount = const Value.absent(),
                Value<DateTime?> validUntil = const Value.absent(),
              }) => InsightsCacheCompanion.insert(
                id: id,
                computedAt: computedAt,
                cyclesAnalyzed: cyclesAnalyzed,
                avgCycleLength: avgCycleLength,
                avgPeriodLength: avgPeriodLength,
                cycleLengthTrend: cycleLengthTrend,
                periodLengthTrend: periodLengthTrend,
                topSymptomsJson: topSymptomsJson,
                symptomPhaseMapJson: symptomPhaseMapJson,
                moodDistributionJson: moodDistributionJson,
                moodPhaseMapJson: moodPhaseMapJson,
                pmsPatternDetected: pmsPatternDetected,
                pmsPatternText: pmsPatternText,
                irregularCyclesCount: irregularCyclesCount,
                validUntil: validUntil,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$InsightsCacheTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InsightsCacheTable,
      InsightsCacheData,
      $$InsightsCacheTableFilterComposer,
      $$InsightsCacheTableOrderingComposer,
      $$InsightsCacheTableAnnotationComposer,
      $$InsightsCacheTableCreateCompanionBuilder,
      $$InsightsCacheTableUpdateCompanionBuilder,
      (
        InsightsCacheData,
        BaseReferences<_$AppDatabase, $InsightsCacheTable, InsightsCacheData>,
      ),
      InsightsCacheData,
      PrefetchHooks Function()
    >;
typedef $$ScheduledNotificationsTableCreateCompanionBuilder =
    ScheduledNotificationsCompanion Function({
      Value<int> id,
      required int osNotificationId,
      required int reminderId,
      required DateTime firesAt,
      Value<String?> payloadJson,
      Value<bool> delivered,
      Value<bool> cancelled,
    });
typedef $$ScheduledNotificationsTableUpdateCompanionBuilder =
    ScheduledNotificationsCompanion Function({
      Value<int> id,
      Value<int> osNotificationId,
      Value<int> reminderId,
      Value<DateTime> firesAt,
      Value<String?> payloadJson,
      Value<bool> delivered,
      Value<bool> cancelled,
    });

final class $$ScheduledNotificationsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ScheduledNotificationsTable,
          ScheduledNotificationData
        > {
  $$ScheduledNotificationsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $RemindersTable _reminderIdTable(_$AppDatabase db) =>
      db.reminders.createAlias(
        $_aliasNameGenerator(
          db.scheduledNotifications.reminderId,
          db.reminders.id,
        ),
      );

  $$RemindersTableProcessedTableManager get reminderId {
    final $_column = $_itemColumn<int>('reminder_id')!;

    final manager = $$RemindersTableTableManager(
      $_db,
      $_db.reminders,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_reminderIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ScheduledNotificationsTableFilterComposer
    extends Composer<_$AppDatabase, $ScheduledNotificationsTable> {
  $$ScheduledNotificationsTableFilterComposer({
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

  ColumnFilters<int> get osNotificationId => $composableBuilder(
    column: $table.osNotificationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get firesAt => $composableBuilder(
    column: $table.firesAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get delivered => $composableBuilder(
    column: $table.delivered,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get cancelled => $composableBuilder(
    column: $table.cancelled,
    builder: (column) => ColumnFilters(column),
  );

  $$RemindersTableFilterComposer get reminderId {
    final $$RemindersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.reminderId,
      referencedTable: $db.reminders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RemindersTableFilterComposer(
            $db: $db,
            $table: $db.reminders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ScheduledNotificationsTableOrderingComposer
    extends Composer<_$AppDatabase, $ScheduledNotificationsTable> {
  $$ScheduledNotificationsTableOrderingComposer({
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

  ColumnOrderings<int> get osNotificationId => $composableBuilder(
    column: $table.osNotificationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get firesAt => $composableBuilder(
    column: $table.firesAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get delivered => $composableBuilder(
    column: $table.delivered,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get cancelled => $composableBuilder(
    column: $table.cancelled,
    builder: (column) => ColumnOrderings(column),
  );

  $$RemindersTableOrderingComposer get reminderId {
    final $$RemindersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.reminderId,
      referencedTable: $db.reminders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RemindersTableOrderingComposer(
            $db: $db,
            $table: $db.reminders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ScheduledNotificationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ScheduledNotificationsTable> {
  $$ScheduledNotificationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get osNotificationId => $composableBuilder(
    column: $table.osNotificationId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get firesAt =>
      $composableBuilder(column: $table.firesAt, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get delivered =>
      $composableBuilder(column: $table.delivered, builder: (column) => column);

  GeneratedColumn<bool> get cancelled =>
      $composableBuilder(column: $table.cancelled, builder: (column) => column);

  $$RemindersTableAnnotationComposer get reminderId {
    final $$RemindersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.reminderId,
      referencedTable: $db.reminders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RemindersTableAnnotationComposer(
            $db: $db,
            $table: $db.reminders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ScheduledNotificationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ScheduledNotificationsTable,
          ScheduledNotificationData,
          $$ScheduledNotificationsTableFilterComposer,
          $$ScheduledNotificationsTableOrderingComposer,
          $$ScheduledNotificationsTableAnnotationComposer,
          $$ScheduledNotificationsTableCreateCompanionBuilder,
          $$ScheduledNotificationsTableUpdateCompanionBuilder,
          (ScheduledNotificationData, $$ScheduledNotificationsTableReferences),
          ScheduledNotificationData,
          PrefetchHooks Function({bool reminderId})
        > {
  $$ScheduledNotificationsTableTableManager(
    _$AppDatabase db,
    $ScheduledNotificationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ScheduledNotificationsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ScheduledNotificationsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ScheduledNotificationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> osNotificationId = const Value.absent(),
                Value<int> reminderId = const Value.absent(),
                Value<DateTime> firesAt = const Value.absent(),
                Value<String?> payloadJson = const Value.absent(),
                Value<bool> delivered = const Value.absent(),
                Value<bool> cancelled = const Value.absent(),
              }) => ScheduledNotificationsCompanion(
                id: id,
                osNotificationId: osNotificationId,
                reminderId: reminderId,
                firesAt: firesAt,
                payloadJson: payloadJson,
                delivered: delivered,
                cancelled: cancelled,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int osNotificationId,
                required int reminderId,
                required DateTime firesAt,
                Value<String?> payloadJson = const Value.absent(),
                Value<bool> delivered = const Value.absent(),
                Value<bool> cancelled = const Value.absent(),
              }) => ScheduledNotificationsCompanion.insert(
                id: id,
                osNotificationId: osNotificationId,
                reminderId: reminderId,
                firesAt: firesAt,
                payloadJson: payloadJson,
                delivered: delivered,
                cancelled: cancelled,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ScheduledNotificationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({reminderId = false}) {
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
                    if (reminderId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.reminderId,
                                referencedTable:
                                    $$ScheduledNotificationsTableReferences
                                        ._reminderIdTable(db),
                                referencedColumn:
                                    $$ScheduledNotificationsTableReferences
                                        ._reminderIdTable(db)
                                        .id,
                              )
                              as T;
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

typedef $$ScheduledNotificationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ScheduledNotificationsTable,
      ScheduledNotificationData,
      $$ScheduledNotificationsTableFilterComposer,
      $$ScheduledNotificationsTableOrderingComposer,
      $$ScheduledNotificationsTableAnnotationComposer,
      $$ScheduledNotificationsTableCreateCompanionBuilder,
      $$ScheduledNotificationsTableUpdateCompanionBuilder,
      (ScheduledNotificationData, $$ScheduledNotificationsTableReferences),
      ScheduledNotificationData,
      PrefetchHooks Function({bool reminderId})
    >;
typedef $$ConceptionProfilesTableCreateCompanionBuilder =
    ConceptionProfilesCompanion Function({
      Value<int> id,
      Value<String?> emotionalState,
      Value<String?> conceptionTimeline,
      Value<String?> tryingDuration,
      Value<bool?> tracksFertileDays,
      Value<bool?> knowsDischargeSigns,
      Value<String?> pregnancyHistory,
      Value<String?> prenatalVitamins,
    });
typedef $$ConceptionProfilesTableUpdateCompanionBuilder =
    ConceptionProfilesCompanion Function({
      Value<int> id,
      Value<String?> emotionalState,
      Value<String?> conceptionTimeline,
      Value<String?> tryingDuration,
      Value<bool?> tracksFertileDays,
      Value<bool?> knowsDischargeSigns,
      Value<String?> pregnancyHistory,
      Value<String?> prenatalVitamins,
    });

class $$ConceptionProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $ConceptionProfilesTable> {
  $$ConceptionProfilesTableFilterComposer({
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

  ColumnFilters<String> get emotionalState => $composableBuilder(
    column: $table.emotionalState,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get conceptionTimeline => $composableBuilder(
    column: $table.conceptionTimeline,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tryingDuration => $composableBuilder(
    column: $table.tryingDuration,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get tracksFertileDays => $composableBuilder(
    column: $table.tracksFertileDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get knowsDischargeSigns => $composableBuilder(
    column: $table.knowsDischargeSigns,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pregnancyHistory => $composableBuilder(
    column: $table.pregnancyHistory,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get prenatalVitamins => $composableBuilder(
    column: $table.prenatalVitamins,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ConceptionProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $ConceptionProfilesTable> {
  $$ConceptionProfilesTableOrderingComposer({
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

  ColumnOrderings<String> get emotionalState => $composableBuilder(
    column: $table.emotionalState,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get conceptionTimeline => $composableBuilder(
    column: $table.conceptionTimeline,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tryingDuration => $composableBuilder(
    column: $table.tryingDuration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get tracksFertileDays => $composableBuilder(
    column: $table.tracksFertileDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get knowsDischargeSigns => $composableBuilder(
    column: $table.knowsDischargeSigns,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pregnancyHistory => $composableBuilder(
    column: $table.pregnancyHistory,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get prenatalVitamins => $composableBuilder(
    column: $table.prenatalVitamins,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ConceptionProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ConceptionProfilesTable> {
  $$ConceptionProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get emotionalState => $composableBuilder(
    column: $table.emotionalState,
    builder: (column) => column,
  );

  GeneratedColumn<String> get conceptionTimeline => $composableBuilder(
    column: $table.conceptionTimeline,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tryingDuration => $composableBuilder(
    column: $table.tryingDuration,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get tracksFertileDays => $composableBuilder(
    column: $table.tracksFertileDays,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get knowsDischargeSigns => $composableBuilder(
    column: $table.knowsDischargeSigns,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pregnancyHistory => $composableBuilder(
    column: $table.pregnancyHistory,
    builder: (column) => column,
  );

  GeneratedColumn<String> get prenatalVitamins => $composableBuilder(
    column: $table.prenatalVitamins,
    builder: (column) => column,
  );
}

class $$ConceptionProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ConceptionProfilesTable,
          ConceptionProfileData,
          $$ConceptionProfilesTableFilterComposer,
          $$ConceptionProfilesTableOrderingComposer,
          $$ConceptionProfilesTableAnnotationComposer,
          $$ConceptionProfilesTableCreateCompanionBuilder,
          $$ConceptionProfilesTableUpdateCompanionBuilder,
          (
            ConceptionProfileData,
            BaseReferences<
              _$AppDatabase,
              $ConceptionProfilesTable,
              ConceptionProfileData
            >,
          ),
          ConceptionProfileData,
          PrefetchHooks Function()
        > {
  $$ConceptionProfilesTableTableManager(
    _$AppDatabase db,
    $ConceptionProfilesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ConceptionProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ConceptionProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ConceptionProfilesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> emotionalState = const Value.absent(),
                Value<String?> conceptionTimeline = const Value.absent(),
                Value<String?> tryingDuration = const Value.absent(),
                Value<bool?> tracksFertileDays = const Value.absent(),
                Value<bool?> knowsDischargeSigns = const Value.absent(),
                Value<String?> pregnancyHistory = const Value.absent(),
                Value<String?> prenatalVitamins = const Value.absent(),
              }) => ConceptionProfilesCompanion(
                id: id,
                emotionalState: emotionalState,
                conceptionTimeline: conceptionTimeline,
                tryingDuration: tryingDuration,
                tracksFertileDays: tracksFertileDays,
                knowsDischargeSigns: knowsDischargeSigns,
                pregnancyHistory: pregnancyHistory,
                prenatalVitamins: prenatalVitamins,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> emotionalState = const Value.absent(),
                Value<String?> conceptionTimeline = const Value.absent(),
                Value<String?> tryingDuration = const Value.absent(),
                Value<bool?> tracksFertileDays = const Value.absent(),
                Value<bool?> knowsDischargeSigns = const Value.absent(),
                Value<String?> pregnancyHistory = const Value.absent(),
                Value<String?> prenatalVitamins = const Value.absent(),
              }) => ConceptionProfilesCompanion.insert(
                id: id,
                emotionalState: emotionalState,
                conceptionTimeline: conceptionTimeline,
                tryingDuration: tryingDuration,
                tracksFertileDays: tracksFertileDays,
                knowsDischargeSigns: knowsDischargeSigns,
                pregnancyHistory: pregnancyHistory,
                prenatalVitamins: prenatalVitamins,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ConceptionProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ConceptionProfilesTable,
      ConceptionProfileData,
      $$ConceptionProfilesTableFilterComposer,
      $$ConceptionProfilesTableOrderingComposer,
      $$ConceptionProfilesTableAnnotationComposer,
      $$ConceptionProfilesTableCreateCompanionBuilder,
      $$ConceptionProfilesTableUpdateCompanionBuilder,
      (
        ConceptionProfileData,
        BaseReferences<
          _$AppDatabase,
          $ConceptionProfilesTable,
          ConceptionProfileData
        >,
      ),
      ConceptionProfileData,
      PrefetchHooks Function()
    >;
typedef $$PregnancyProfilesTableCreateCompanionBuilder =
    PregnancyProfilesCompanion Function({
      Value<int> id,
      Value<DateTime?> dueDate,
      Value<String?> pregnancyHistory,
      Value<String?> symptoms,
    });
typedef $$PregnancyProfilesTableUpdateCompanionBuilder =
    PregnancyProfilesCompanion Function({
      Value<int> id,
      Value<DateTime?> dueDate,
      Value<String?> pregnancyHistory,
      Value<String?> symptoms,
    });

class $$PregnancyProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $PregnancyProfilesTable> {
  $$PregnancyProfilesTableFilterComposer({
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

  ColumnFilters<DateTime> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pregnancyHistory => $composableBuilder(
    column: $table.pregnancyHistory,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get symptoms => $composableBuilder(
    column: $table.symptoms,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PregnancyProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $PregnancyProfilesTable> {
  $$PregnancyProfilesTableOrderingComposer({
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

  ColumnOrderings<DateTime> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pregnancyHistory => $composableBuilder(
    column: $table.pregnancyHistory,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get symptoms => $composableBuilder(
    column: $table.symptoms,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PregnancyProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PregnancyProfilesTable> {
  $$PregnancyProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get dueDate =>
      $composableBuilder(column: $table.dueDate, builder: (column) => column);

  GeneratedColumn<String> get pregnancyHistory => $composableBuilder(
    column: $table.pregnancyHistory,
    builder: (column) => column,
  );

  GeneratedColumn<String> get symptoms =>
      $composableBuilder(column: $table.symptoms, builder: (column) => column);
}

class $$PregnancyProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PregnancyProfilesTable,
          PregnancyProfileData,
          $$PregnancyProfilesTableFilterComposer,
          $$PregnancyProfilesTableOrderingComposer,
          $$PregnancyProfilesTableAnnotationComposer,
          $$PregnancyProfilesTableCreateCompanionBuilder,
          $$PregnancyProfilesTableUpdateCompanionBuilder,
          (
            PregnancyProfileData,
            BaseReferences<
              _$AppDatabase,
              $PregnancyProfilesTable,
              PregnancyProfileData
            >,
          ),
          PregnancyProfileData,
          PrefetchHooks Function()
        > {
  $$PregnancyProfilesTableTableManager(
    _$AppDatabase db,
    $PregnancyProfilesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PregnancyProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PregnancyProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PregnancyProfilesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime?> dueDate = const Value.absent(),
                Value<String?> pregnancyHistory = const Value.absent(),
                Value<String?> symptoms = const Value.absent(),
              }) => PregnancyProfilesCompanion(
                id: id,
                dueDate: dueDate,
                pregnancyHistory: pregnancyHistory,
                symptoms: symptoms,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime?> dueDate = const Value.absent(),
                Value<String?> pregnancyHistory = const Value.absent(),
                Value<String?> symptoms = const Value.absent(),
              }) => PregnancyProfilesCompanion.insert(
                id: id,
                dueDate: dueDate,
                pregnancyHistory: pregnancyHistory,
                symptoms: symptoms,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PregnancyProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PregnancyProfilesTable,
      PregnancyProfileData,
      $$PregnancyProfilesTableFilterComposer,
      $$PregnancyProfilesTableOrderingComposer,
      $$PregnancyProfilesTableAnnotationComposer,
      $$PregnancyProfilesTableCreateCompanionBuilder,
      $$PregnancyProfilesTableUpdateCompanionBuilder,
      (
        PregnancyProfileData,
        BaseReferences<
          _$AppDatabase,
          $PregnancyProfilesTable,
          PregnancyProfileData
        >,
      ),
      PregnancyProfileData,
      PrefetchHooks Function()
    >;
typedef $$LifestyleProfilesTableCreateCompanionBuilder =
    LifestyleProfilesCompanion Function({
      Value<int> id,
      Value<String?> dietAssessment,
      Value<String?> sleepGoals,
      Value<String?> historicalSymptoms,
      Value<String?> mentalHealthFlags,
    });
typedef $$LifestyleProfilesTableUpdateCompanionBuilder =
    LifestyleProfilesCompanion Function({
      Value<int> id,
      Value<String?> dietAssessment,
      Value<String?> sleepGoals,
      Value<String?> historicalSymptoms,
      Value<String?> mentalHealthFlags,
    });

class $$LifestyleProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $LifestyleProfilesTable> {
  $$LifestyleProfilesTableFilterComposer({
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

  ColumnFilters<String> get dietAssessment => $composableBuilder(
    column: $table.dietAssessment,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sleepGoals => $composableBuilder(
    column: $table.sleepGoals,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get historicalSymptoms => $composableBuilder(
    column: $table.historicalSymptoms,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mentalHealthFlags => $composableBuilder(
    column: $table.mentalHealthFlags,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LifestyleProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $LifestyleProfilesTable> {
  $$LifestyleProfilesTableOrderingComposer({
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

  ColumnOrderings<String> get dietAssessment => $composableBuilder(
    column: $table.dietAssessment,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sleepGoals => $composableBuilder(
    column: $table.sleepGoals,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get historicalSymptoms => $composableBuilder(
    column: $table.historicalSymptoms,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mentalHealthFlags => $composableBuilder(
    column: $table.mentalHealthFlags,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LifestyleProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $LifestyleProfilesTable> {
  $$LifestyleProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get dietAssessment => $composableBuilder(
    column: $table.dietAssessment,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sleepGoals => $composableBuilder(
    column: $table.sleepGoals,
    builder: (column) => column,
  );

  GeneratedColumn<String> get historicalSymptoms => $composableBuilder(
    column: $table.historicalSymptoms,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mentalHealthFlags => $composableBuilder(
    column: $table.mentalHealthFlags,
    builder: (column) => column,
  );
}

class $$LifestyleProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LifestyleProfilesTable,
          LifestyleProfileData,
          $$LifestyleProfilesTableFilterComposer,
          $$LifestyleProfilesTableOrderingComposer,
          $$LifestyleProfilesTableAnnotationComposer,
          $$LifestyleProfilesTableCreateCompanionBuilder,
          $$LifestyleProfilesTableUpdateCompanionBuilder,
          (
            LifestyleProfileData,
            BaseReferences<
              _$AppDatabase,
              $LifestyleProfilesTable,
              LifestyleProfileData
            >,
          ),
          LifestyleProfileData,
          PrefetchHooks Function()
        > {
  $$LifestyleProfilesTableTableManager(
    _$AppDatabase db,
    $LifestyleProfilesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LifestyleProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LifestyleProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LifestyleProfilesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> dietAssessment = const Value.absent(),
                Value<String?> sleepGoals = const Value.absent(),
                Value<String?> historicalSymptoms = const Value.absent(),
                Value<String?> mentalHealthFlags = const Value.absent(),
              }) => LifestyleProfilesCompanion(
                id: id,
                dietAssessment: dietAssessment,
                sleepGoals: sleepGoals,
                historicalSymptoms: historicalSymptoms,
                mentalHealthFlags: mentalHealthFlags,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> dietAssessment = const Value.absent(),
                Value<String?> sleepGoals = const Value.absent(),
                Value<String?> historicalSymptoms = const Value.absent(),
                Value<String?> mentalHealthFlags = const Value.absent(),
              }) => LifestyleProfilesCompanion.insert(
                id: id,
                dietAssessment: dietAssessment,
                sleepGoals: sleepGoals,
                historicalSymptoms: historicalSymptoms,
                mentalHealthFlags: mentalHealthFlags,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LifestyleProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LifestyleProfilesTable,
      LifestyleProfileData,
      $$LifestyleProfilesTableFilterComposer,
      $$LifestyleProfilesTableOrderingComposer,
      $$LifestyleProfilesTableAnnotationComposer,
      $$LifestyleProfilesTableCreateCompanionBuilder,
      $$LifestyleProfilesTableUpdateCompanionBuilder,
      (
        LifestyleProfileData,
        BaseReferences<
          _$AppDatabase,
          $LifestyleProfilesTable,
          LifestyleProfileData
        >,
      ),
      LifestyleProfileData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CyclesTableTableManager get cycles =>
      $$CyclesTableTableManager(_db, _db.cycles);
  $$PeriodDayLogsTableTableManager get periodDayLogs =>
      $$PeriodDayLogsTableTableManager(_db, _db.periodDayLogs);
  $$DailyLogsTableTableManager get dailyLogs =>
      $$DailyLogsTableTableManager(_db, _db.dailyLogs);
  $$CustomSymptomTagsTableTableManager get customSymptomTags =>
      $$CustomSymptomTagsTableTableManager(_db, _db.customSymptomTags);
  $$RemindersTableTableManager get reminders =>
      $$RemindersTableTableManager(_db, _db.reminders);
  $$ArticlesTableTableManager get articles =>
      $$ArticlesTableTableManager(_db, _db.articles);
  $$BookmarksTableTableManager get bookmarks =>
      $$BookmarksTableTableManager(_db, _db.bookmarks);
  $$SettingsTableTableManager get settings =>
      $$SettingsTableTableManager(_db, _db.settings);
  $$UserProfilesTableTableManager get userProfiles =>
      $$UserProfilesTableTableManager(_db, _db.userProfiles);
  $$PredictionCacheTableTableManager get predictionCache =>
      $$PredictionCacheTableTableManager(_db, _db.predictionCache);
  $$DailyCheckinStateTableTableManager get dailyCheckinState =>
      $$DailyCheckinStateTableTableManager(_db, _db.dailyCheckinState);
  $$IntelligenceCardsTableTableManager get intelligenceCards =>
      $$IntelligenceCardsTableTableManager(_db, _db.intelligenceCards);
  $$DashboardCardFeedTableTableManager get dashboardCardFeed =>
      $$DashboardCardFeedTableTableManager(_db, _db.dashboardCardFeed);
  $$InsightsCacheTableTableManager get insightsCache =>
      $$InsightsCacheTableTableManager(_db, _db.insightsCache);
  $$ScheduledNotificationsTableTableManager get scheduledNotifications =>
      $$ScheduledNotificationsTableTableManager(
        _db,
        _db.scheduledNotifications,
      );
  $$ConceptionProfilesTableTableManager get conceptionProfiles =>
      $$ConceptionProfilesTableTableManager(_db, _db.conceptionProfiles);
  $$PregnancyProfilesTableTableManager get pregnancyProfiles =>
      $$PregnancyProfilesTableTableManager(_db, _db.pregnancyProfiles);
  $$LifestyleProfilesTableTableManager get lifestyleProfiles =>
      $$LifestyleProfilesTableTableManager(_db, _db.lifestyleProfiles);
}
