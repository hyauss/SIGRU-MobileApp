// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $TelemetryQueueTable extends TelemetryQueue
    with TableInfo<$TelemetryQueueTable, TelemetryQueueData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TelemetryQueueTable(this.attachedDatabase, [this._alias]);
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _retriesMeta = const VerificationMeta(
    'retries',
  );
  @override
  late final GeneratedColumn<int> retries = GeneratedColumn<int>(
    'retries',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [id, payload, createdAt, retries];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'telemetry_queue';
  @override
  VerificationContext validateIntegrity(
    Insertable<TelemetryQueueData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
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
    }
    if (data.containsKey('retries')) {
      context.handle(
        _retriesMeta,
        retries.isAcceptableOrUnknown(data['retries']!, _retriesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TelemetryQueueData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TelemetryQueueData(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      payload:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}payload'],
          )!,
      createdAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}created_at'],
          )!,
      retries:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}retries'],
          )!,
    );
  }

  @override
  $TelemetryQueueTable createAlias(String alias) {
    return $TelemetryQueueTable(attachedDatabase, alias);
  }
}

class TelemetryQueueData extends DataClass
    implements Insertable<TelemetryQueueData> {
  final int id;
  final String payload;
  final DateTime createdAt;
  final int retries;
  const TelemetryQueueData({
    required this.id,
    required this.payload,
    required this.createdAt,
    required this.retries,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['payload'] = Variable<String>(payload);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['retries'] = Variable<int>(retries);
    return map;
  }

  TelemetryQueueCompanion toCompanion(bool nullToAbsent) {
    return TelemetryQueueCompanion(
      id: Value(id),
      payload: Value(payload),
      createdAt: Value(createdAt),
      retries: Value(retries),
    );
  }

  factory TelemetryQueueData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TelemetryQueueData(
      id: serializer.fromJson<int>(json['id']),
      payload: serializer.fromJson<String>(json['payload']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      retries: serializer.fromJson<int>(json['retries']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'payload': serializer.toJson<String>(payload),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'retries': serializer.toJson<int>(retries),
    };
  }

  TelemetryQueueData copyWith({
    int? id,
    String? payload,
    DateTime? createdAt,
    int? retries,
  }) => TelemetryQueueData(
    id: id ?? this.id,
    payload: payload ?? this.payload,
    createdAt: createdAt ?? this.createdAt,
    retries: retries ?? this.retries,
  );
  TelemetryQueueData copyWithCompanion(TelemetryQueueCompanion data) {
    return TelemetryQueueData(
      id: data.id.present ? data.id.value : this.id,
      payload: data.payload.present ? data.payload.value : this.payload,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      retries: data.retries.present ? data.retries.value : this.retries,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TelemetryQueueData(')
          ..write('id: $id, ')
          ..write('payload: $payload, ')
          ..write('createdAt: $createdAt, ')
          ..write('retries: $retries')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, payload, createdAt, retries);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TelemetryQueueData &&
          other.id == this.id &&
          other.payload == this.payload &&
          other.createdAt == this.createdAt &&
          other.retries == this.retries);
}

class TelemetryQueueCompanion extends UpdateCompanion<TelemetryQueueData> {
  final Value<int> id;
  final Value<String> payload;
  final Value<DateTime> createdAt;
  final Value<int> retries;
  const TelemetryQueueCompanion({
    this.id = const Value.absent(),
    this.payload = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.retries = const Value.absent(),
  });
  TelemetryQueueCompanion.insert({
    this.id = const Value.absent(),
    required String payload,
    this.createdAt = const Value.absent(),
    this.retries = const Value.absent(),
  }) : payload = Value(payload);
  static Insertable<TelemetryQueueData> custom({
    Expression<int>? id,
    Expression<String>? payload,
    Expression<DateTime>? createdAt,
    Expression<int>? retries,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (payload != null) 'payload': payload,
      if (createdAt != null) 'created_at': createdAt,
      if (retries != null) 'retries': retries,
    });
  }

  TelemetryQueueCompanion copyWith({
    Value<int>? id,
    Value<String>? payload,
    Value<DateTime>? createdAt,
    Value<int>? retries,
  }) {
    return TelemetryQueueCompanion(
      id: id ?? this.id,
      payload: payload ?? this.payload,
      createdAt: createdAt ?? this.createdAt,
      retries: retries ?? this.retries,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (retries.present) {
      map['retries'] = Variable<int>(retries.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TelemetryQueueCompanion(')
          ..write('id: $id, ')
          ..write('payload: $payload, ')
          ..write('createdAt: $createdAt, ')
          ..write('retries: $retries')
          ..write(')'))
        .toString();
  }
}

class $ActionQueueTable extends ActionQueue
    with TableInfo<$ActionQueueTable, ActionQueueData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ActionQueueTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _actionTypeMeta = const VerificationMeta(
    'actionType',
  );
  @override
  late final GeneratedColumn<String> actionType = GeneratedColumn<String>(
    'action_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endpointMeta = const VerificationMeta(
    'endpoint',
  );
  @override
  late final GeneratedColumn<String> endpoint = GeneratedColumn<String>(
    'endpoint',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _httpMethodMeta = const VerificationMeta(
    'httpMethod',
  );
  @override
  late final GeneratedColumn<String> httpMethod = GeneratedColumn<String>(
    'http_method',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    actionType,
    endpoint,
    httpMethod,
    payload,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'action_queue';
  @override
  VerificationContext validateIntegrity(
    Insertable<ActionQueueData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('action_type')) {
      context.handle(
        _actionTypeMeta,
        actionType.isAcceptableOrUnknown(data['action_type']!, _actionTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_actionTypeMeta);
    }
    if (data.containsKey('endpoint')) {
      context.handle(
        _endpointMeta,
        endpoint.isAcceptableOrUnknown(data['endpoint']!, _endpointMeta),
      );
    } else if (isInserting) {
      context.missing(_endpointMeta);
    }
    if (data.containsKey('http_method')) {
      context.handle(
        _httpMethodMeta,
        httpMethod.isAcceptableOrUnknown(data['http_method']!, _httpMethodMeta),
      );
    } else if (isInserting) {
      context.missing(_httpMethodMeta);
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
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ActionQueueData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ActionQueueData(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      actionType:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}action_type'],
          )!,
      endpoint:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}endpoint'],
          )!,
      httpMethod:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}http_method'],
          )!,
      payload:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}payload'],
          )!,
      createdAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.dateTime,
            data['${effectivePrefix}created_at'],
          )!,
    );
  }

  @override
  $ActionQueueTable createAlias(String alias) {
    return $ActionQueueTable(attachedDatabase, alias);
  }
}

class ActionQueueData extends DataClass implements Insertable<ActionQueueData> {
  final int id;
  final String actionType;
  final String endpoint;
  final String httpMethod;
  final String payload;
  final DateTime createdAt;
  const ActionQueueData({
    required this.id,
    required this.actionType,
    required this.endpoint,
    required this.httpMethod,
    required this.payload,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['action_type'] = Variable<String>(actionType);
    map['endpoint'] = Variable<String>(endpoint);
    map['http_method'] = Variable<String>(httpMethod);
    map['payload'] = Variable<String>(payload);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ActionQueueCompanion toCompanion(bool nullToAbsent) {
    return ActionQueueCompanion(
      id: Value(id),
      actionType: Value(actionType),
      endpoint: Value(endpoint),
      httpMethod: Value(httpMethod),
      payload: Value(payload),
      createdAt: Value(createdAt),
    );
  }

  factory ActionQueueData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ActionQueueData(
      id: serializer.fromJson<int>(json['id']),
      actionType: serializer.fromJson<String>(json['actionType']),
      endpoint: serializer.fromJson<String>(json['endpoint']),
      httpMethod: serializer.fromJson<String>(json['httpMethod']),
      payload: serializer.fromJson<String>(json['payload']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'actionType': serializer.toJson<String>(actionType),
      'endpoint': serializer.toJson<String>(endpoint),
      'httpMethod': serializer.toJson<String>(httpMethod),
      'payload': serializer.toJson<String>(payload),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ActionQueueData copyWith({
    int? id,
    String? actionType,
    String? endpoint,
    String? httpMethod,
    String? payload,
    DateTime? createdAt,
  }) => ActionQueueData(
    id: id ?? this.id,
    actionType: actionType ?? this.actionType,
    endpoint: endpoint ?? this.endpoint,
    httpMethod: httpMethod ?? this.httpMethod,
    payload: payload ?? this.payload,
    createdAt: createdAt ?? this.createdAt,
  );
  ActionQueueData copyWithCompanion(ActionQueueCompanion data) {
    return ActionQueueData(
      id: data.id.present ? data.id.value : this.id,
      actionType:
          data.actionType.present ? data.actionType.value : this.actionType,
      endpoint: data.endpoint.present ? data.endpoint.value : this.endpoint,
      httpMethod:
          data.httpMethod.present ? data.httpMethod.value : this.httpMethod,
      payload: data.payload.present ? data.payload.value : this.payload,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ActionQueueData(')
          ..write('id: $id, ')
          ..write('actionType: $actionType, ')
          ..write('endpoint: $endpoint, ')
          ..write('httpMethod: $httpMethod, ')
          ..write('payload: $payload, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, actionType, endpoint, httpMethod, payload, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ActionQueueData &&
          other.id == this.id &&
          other.actionType == this.actionType &&
          other.endpoint == this.endpoint &&
          other.httpMethod == this.httpMethod &&
          other.payload == this.payload &&
          other.createdAt == this.createdAt);
}

class ActionQueueCompanion extends UpdateCompanion<ActionQueueData> {
  final Value<int> id;
  final Value<String> actionType;
  final Value<String> endpoint;
  final Value<String> httpMethod;
  final Value<String> payload;
  final Value<DateTime> createdAt;
  const ActionQueueCompanion({
    this.id = const Value.absent(),
    this.actionType = const Value.absent(),
    this.endpoint = const Value.absent(),
    this.httpMethod = const Value.absent(),
    this.payload = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ActionQueueCompanion.insert({
    this.id = const Value.absent(),
    required String actionType,
    required String endpoint,
    required String httpMethod,
    required String payload,
    this.createdAt = const Value.absent(),
  }) : actionType = Value(actionType),
       endpoint = Value(endpoint),
       httpMethod = Value(httpMethod),
       payload = Value(payload);
  static Insertable<ActionQueueData> custom({
    Expression<int>? id,
    Expression<String>? actionType,
    Expression<String>? endpoint,
    Expression<String>? httpMethod,
    Expression<String>? payload,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (actionType != null) 'action_type': actionType,
      if (endpoint != null) 'endpoint': endpoint,
      if (httpMethod != null) 'http_method': httpMethod,
      if (payload != null) 'payload': payload,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ActionQueueCompanion copyWith({
    Value<int>? id,
    Value<String>? actionType,
    Value<String>? endpoint,
    Value<String>? httpMethod,
    Value<String>? payload,
    Value<DateTime>? createdAt,
  }) {
    return ActionQueueCompanion(
      id: id ?? this.id,
      actionType: actionType ?? this.actionType,
      endpoint: endpoint ?? this.endpoint,
      httpMethod: httpMethod ?? this.httpMethod,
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
    if (actionType.present) {
      map['action_type'] = Variable<String>(actionType.value);
    }
    if (endpoint.present) {
      map['endpoint'] = Variable<String>(endpoint.value);
    }
    if (httpMethod.present) {
      map['http_method'] = Variable<String>(httpMethod.value);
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
    return (StringBuffer('ActionQueueCompanion(')
          ..write('id: $id, ')
          ..write('actionType: $actionType, ')
          ..write('endpoint: $endpoint, ')
          ..write('httpMethod: $httpMethod, ')
          ..write('payload: $payload, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $TelemetryQueueTable telemetryQueue = $TelemetryQueueTable(this);
  late final $ActionQueueTable actionQueue = $ActionQueueTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    telemetryQueue,
    actionQueue,
  ];
}

typedef $$TelemetryQueueTableCreateCompanionBuilder =
    TelemetryQueueCompanion Function({
      Value<int> id,
      required String payload,
      Value<DateTime> createdAt,
      Value<int> retries,
    });
typedef $$TelemetryQueueTableUpdateCompanionBuilder =
    TelemetryQueueCompanion Function({
      Value<int> id,
      Value<String> payload,
      Value<DateTime> createdAt,
      Value<int> retries,
    });

class $$TelemetryQueueTableFilterComposer
    extends Composer<_$AppDatabase, $TelemetryQueueTable> {
  $$TelemetryQueueTableFilterComposer({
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

  ColumnFilters<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get retries => $composableBuilder(
    column: $table.retries,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TelemetryQueueTableOrderingComposer
    extends Composer<_$AppDatabase, $TelemetryQueueTable> {
  $$TelemetryQueueTableOrderingComposer({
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

  ColumnOrderings<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get retries => $composableBuilder(
    column: $table.retries,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TelemetryQueueTableAnnotationComposer
    extends Composer<_$AppDatabase, $TelemetryQueueTable> {
  $$TelemetryQueueTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get retries =>
      $composableBuilder(column: $table.retries, builder: (column) => column);
}

class $$TelemetryQueueTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TelemetryQueueTable,
          TelemetryQueueData,
          $$TelemetryQueueTableFilterComposer,
          $$TelemetryQueueTableOrderingComposer,
          $$TelemetryQueueTableAnnotationComposer,
          $$TelemetryQueueTableCreateCompanionBuilder,
          $$TelemetryQueueTableUpdateCompanionBuilder,
          (
            TelemetryQueueData,
            BaseReferences<
              _$AppDatabase,
              $TelemetryQueueTable,
              TelemetryQueueData
            >,
          ),
          TelemetryQueueData,
          PrefetchHooks Function()
        > {
  $$TelemetryQueueTableTableManager(
    _$AppDatabase db,
    $TelemetryQueueTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$TelemetryQueueTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () =>
                  $$TelemetryQueueTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$TelemetryQueueTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> payload = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> retries = const Value.absent(),
              }) => TelemetryQueueCompanion(
                id: id,
                payload: payload,
                createdAt: createdAt,
                retries: retries,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String payload,
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> retries = const Value.absent(),
              }) => TelemetryQueueCompanion.insert(
                id: id,
                payload: payload,
                createdAt: createdAt,
                retries: retries,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TelemetryQueueTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TelemetryQueueTable,
      TelemetryQueueData,
      $$TelemetryQueueTableFilterComposer,
      $$TelemetryQueueTableOrderingComposer,
      $$TelemetryQueueTableAnnotationComposer,
      $$TelemetryQueueTableCreateCompanionBuilder,
      $$TelemetryQueueTableUpdateCompanionBuilder,
      (
        TelemetryQueueData,
        BaseReferences<_$AppDatabase, $TelemetryQueueTable, TelemetryQueueData>,
      ),
      TelemetryQueueData,
      PrefetchHooks Function()
    >;
typedef $$ActionQueueTableCreateCompanionBuilder =
    ActionQueueCompanion Function({
      Value<int> id,
      required String actionType,
      required String endpoint,
      required String httpMethod,
      required String payload,
      Value<DateTime> createdAt,
    });
typedef $$ActionQueueTableUpdateCompanionBuilder =
    ActionQueueCompanion Function({
      Value<int> id,
      Value<String> actionType,
      Value<String> endpoint,
      Value<String> httpMethod,
      Value<String> payload,
      Value<DateTime> createdAt,
    });

class $$ActionQueueTableFilterComposer
    extends Composer<_$AppDatabase, $ActionQueueTable> {
  $$ActionQueueTableFilterComposer({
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

  ColumnFilters<String> get actionType => $composableBuilder(
    column: $table.actionType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get endpoint => $composableBuilder(
    column: $table.endpoint,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get httpMethod => $composableBuilder(
    column: $table.httpMethod,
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

class $$ActionQueueTableOrderingComposer
    extends Composer<_$AppDatabase, $ActionQueueTable> {
  $$ActionQueueTableOrderingComposer({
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

  ColumnOrderings<String> get actionType => $composableBuilder(
    column: $table.actionType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get endpoint => $composableBuilder(
    column: $table.endpoint,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get httpMethod => $composableBuilder(
    column: $table.httpMethod,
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

class $$ActionQueueTableAnnotationComposer
    extends Composer<_$AppDatabase, $ActionQueueTable> {
  $$ActionQueueTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get actionType => $composableBuilder(
    column: $table.actionType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get endpoint =>
      $composableBuilder(column: $table.endpoint, builder: (column) => column);

  GeneratedColumn<String> get httpMethod => $composableBuilder(
    column: $table.httpMethod,
    builder: (column) => column,
  );

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$ActionQueueTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ActionQueueTable,
          ActionQueueData,
          $$ActionQueueTableFilterComposer,
          $$ActionQueueTableOrderingComposer,
          $$ActionQueueTableAnnotationComposer,
          $$ActionQueueTableCreateCompanionBuilder,
          $$ActionQueueTableUpdateCompanionBuilder,
          (
            ActionQueueData,
            BaseReferences<_$AppDatabase, $ActionQueueTable, ActionQueueData>,
          ),
          ActionQueueData,
          PrefetchHooks Function()
        > {
  $$ActionQueueTableTableManager(_$AppDatabase db, $ActionQueueTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$ActionQueueTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$ActionQueueTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () =>
                  $$ActionQueueTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> actionType = const Value.absent(),
                Value<String> endpoint = const Value.absent(),
                Value<String> httpMethod = const Value.absent(),
                Value<String> payload = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ActionQueueCompanion(
                id: id,
                actionType: actionType,
                endpoint: endpoint,
                httpMethod: httpMethod,
                payload: payload,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String actionType,
                required String endpoint,
                required String httpMethod,
                required String payload,
                Value<DateTime> createdAt = const Value.absent(),
              }) => ActionQueueCompanion.insert(
                id: id,
                actionType: actionType,
                endpoint: endpoint,
                httpMethod: httpMethod,
                payload: payload,
                createdAt: createdAt,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ActionQueueTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ActionQueueTable,
      ActionQueueData,
      $$ActionQueueTableFilterComposer,
      $$ActionQueueTableOrderingComposer,
      $$ActionQueueTableAnnotationComposer,
      $$ActionQueueTableCreateCompanionBuilder,
      $$ActionQueueTableUpdateCompanionBuilder,
      (
        ActionQueueData,
        BaseReferences<_$AppDatabase, $ActionQueueTable, ActionQueueData>,
      ),
      ActionQueueData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$TelemetryQueueTableTableManager get telemetryQueue =>
      $$TelemetryQueueTableTableManager(_db, _db.telemetryQueue);
  $$ActionQueueTableTableManager get actionQueue =>
      $$ActionQueueTableTableManager(_db, _db.actionQueue);
}
