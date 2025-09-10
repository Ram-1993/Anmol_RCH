// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $SyncProgressTableTable extends SyncProgressTable
    with TableInfo<$SyncProgressTableTable, SyncProgress> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncProgressTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _apiNameMeta = const VerificationMeta(
    'apiName',
  );
  @override
  late final GeneratedColumn<String> apiName = GeneratedColumn<String>(
    'api_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stepIndexMeta = const VerificationMeta(
    'stepIndex',
  );
  @override
  late final GeneratedColumn<int> stepIndex = GeneratedColumn<int>(
    'step_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _innerIndexMeta = const VerificationMeta(
    'innerIndex',
  );
  @override
  late final GeneratedColumn<int> innerIndex = GeneratedColumn<int>(
    'inner_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _isCompletedMeta = const VerificationMeta(
    'isCompleted',
  );
  @override
  late final GeneratedColumn<bool> isCompleted = GeneratedColumn<bool>(
    'is_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
    apiName,
    stepIndex,
    innerIndex,
    isCompleted,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_progress_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncProgress> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('api_name')) {
      context.handle(
        _apiNameMeta,
        apiName.isAcceptableOrUnknown(data['api_name']!, _apiNameMeta),
      );
    } else if (isInserting) {
      context.missing(_apiNameMeta);
    }
    if (data.containsKey('step_index')) {
      context.handle(
        _stepIndexMeta,
        stepIndex.isAcceptableOrUnknown(data['step_index']!, _stepIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_stepIndexMeta);
    }
    if (data.containsKey('inner_index')) {
      context.handle(
        _innerIndexMeta,
        innerIndex.isAcceptableOrUnknown(data['inner_index']!, _innerIndexMeta),
      );
    }
    if (data.containsKey('is_completed')) {
      context.handle(
        _isCompletedMeta,
        isCompleted.isAcceptableOrUnknown(
          data['is_completed']!,
          _isCompletedMeta,
        ),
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
  SyncProgress map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncProgress(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      apiName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}api_name'],
      )!,
      stepIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}step_index'],
      )!,
      innerIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}inner_index'],
      )!,
      isCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_completed'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $SyncProgressTableTable createAlias(String alias) {
    return $SyncProgressTableTable(attachedDatabase, alias);
  }
}

class SyncProgress extends DataClass implements Insertable<SyncProgress> {
  final int id;
  final String apiName;
  final int stepIndex;
  final int innerIndex;
  final bool isCompleted;
  final DateTime updatedAt;
  const SyncProgress({
    required this.id,
    required this.apiName,
    required this.stepIndex,
    required this.innerIndex,
    required this.isCompleted,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['api_name'] = Variable<String>(apiName);
    map['step_index'] = Variable<int>(stepIndex);
    map['inner_index'] = Variable<int>(innerIndex);
    map['is_completed'] = Variable<bool>(isCompleted);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  SyncProgressTableCompanion toCompanion(bool nullToAbsent) {
    return SyncProgressTableCompanion(
      id: Value(id),
      apiName: Value(apiName),
      stepIndex: Value(stepIndex),
      innerIndex: Value(innerIndex),
      isCompleted: Value(isCompleted),
      updatedAt: Value(updatedAt),
    );
  }

  factory SyncProgress.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncProgress(
      id: serializer.fromJson<int>(json['id']),
      apiName: serializer.fromJson<String>(json['apiName']),
      stepIndex: serializer.fromJson<int>(json['stepIndex']),
      innerIndex: serializer.fromJson<int>(json['innerIndex']),
      isCompleted: serializer.fromJson<bool>(json['isCompleted']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'apiName': serializer.toJson<String>(apiName),
      'stepIndex': serializer.toJson<int>(stepIndex),
      'innerIndex': serializer.toJson<int>(innerIndex),
      'isCompleted': serializer.toJson<bool>(isCompleted),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  SyncProgress copyWith({
    int? id,
    String? apiName,
    int? stepIndex,
    int? innerIndex,
    bool? isCompleted,
    DateTime? updatedAt,
  }) => SyncProgress(
    id: id ?? this.id,
    apiName: apiName ?? this.apiName,
    stepIndex: stepIndex ?? this.stepIndex,
    innerIndex: innerIndex ?? this.innerIndex,
    isCompleted: isCompleted ?? this.isCompleted,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  SyncProgress copyWithCompanion(SyncProgressTableCompanion data) {
    return SyncProgress(
      id: data.id.present ? data.id.value : this.id,
      apiName: data.apiName.present ? data.apiName.value : this.apiName,
      stepIndex: data.stepIndex.present ? data.stepIndex.value : this.stepIndex,
      innerIndex: data.innerIndex.present
          ? data.innerIndex.value
          : this.innerIndex,
      isCompleted: data.isCompleted.present
          ? data.isCompleted.value
          : this.isCompleted,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncProgress(')
          ..write('id: $id, ')
          ..write('apiName: $apiName, ')
          ..write('stepIndex: $stepIndex, ')
          ..write('innerIndex: $innerIndex, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, apiName, stepIndex, innerIndex, isCompleted, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncProgress &&
          other.id == this.id &&
          other.apiName == this.apiName &&
          other.stepIndex == this.stepIndex &&
          other.innerIndex == this.innerIndex &&
          other.isCompleted == this.isCompleted &&
          other.updatedAt == this.updatedAt);
}

class SyncProgressTableCompanion extends UpdateCompanion<SyncProgress> {
  final Value<int> id;
  final Value<String> apiName;
  final Value<int> stepIndex;
  final Value<int> innerIndex;
  final Value<bool> isCompleted;
  final Value<DateTime> updatedAt;
  const SyncProgressTableCompanion({
    this.id = const Value.absent(),
    this.apiName = const Value.absent(),
    this.stepIndex = const Value.absent(),
    this.innerIndex = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  SyncProgressTableCompanion.insert({
    this.id = const Value.absent(),
    required String apiName,
    required int stepIndex,
    this.innerIndex = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : apiName = Value(apiName),
       stepIndex = Value(stepIndex);
  static Insertable<SyncProgress> custom({
    Expression<int>? id,
    Expression<String>? apiName,
    Expression<int>? stepIndex,
    Expression<int>? innerIndex,
    Expression<bool>? isCompleted,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (apiName != null) 'api_name': apiName,
      if (stepIndex != null) 'step_index': stepIndex,
      if (innerIndex != null) 'inner_index': innerIndex,
      if (isCompleted != null) 'is_completed': isCompleted,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  SyncProgressTableCompanion copyWith({
    Value<int>? id,
    Value<String>? apiName,
    Value<int>? stepIndex,
    Value<int>? innerIndex,
    Value<bool>? isCompleted,
    Value<DateTime>? updatedAt,
  }) {
    return SyncProgressTableCompanion(
      id: id ?? this.id,
      apiName: apiName ?? this.apiName,
      stepIndex: stepIndex ?? this.stepIndex,
      innerIndex: innerIndex ?? this.innerIndex,
      isCompleted: isCompleted ?? this.isCompleted,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (apiName.present) {
      map['api_name'] = Variable<String>(apiName.value);
    }
    if (stepIndex.present) {
      map['step_index'] = Variable<int>(stepIndex.value);
    }
    if (innerIndex.present) {
      map['inner_index'] = Variable<int>(innerIndex.value);
    }
    if (isCompleted.present) {
      map['is_completed'] = Variable<bool>(isCompleted.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncProgressTableCompanion(')
          ..write('id: $id, ')
          ..write('apiName: $apiName, ')
          ..write('stepIndex: $stepIndex, ')
          ..write('innerIndex: $innerIndex, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $StateTable extends State with TableInfo<$StateTable, StateData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StateTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _stateNameEnMeta = const VerificationMeta(
    'stateNameEn',
  );
  @override
  late final GeneratedColumn<String> stateNameEn = GeneratedColumn<String>(
    'state_name_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<int> code = GeneratedColumn<int>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _stateNameHiMeta = const VerificationMeta(
    'stateNameHi',
  );
  @override
  late final GeneratedColumn<String> stateNameHi = GeneratedColumn<String>(
    'state_name_hi',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pwdMeta = const VerificationMeta('pwd');
  @override
  late final GeneratedColumn<String> pwd = GeneratedColumn<String>(
    'pwd',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<int> status = GeneratedColumn<int>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _status2Meta = const VerificationMeta(
    'status2',
  );
  @override
  late final GeneratedColumn<int> status2 = GeneratedColumn<int>(
    'status2',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    stateNameEn,
    code,
    stateNameHi,
    userId,
    pwd,
    status,
    status2,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'state';
  @override
  VerificationContext validateIntegrity(
    Insertable<StateData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('state_name_en')) {
      context.handle(
        _stateNameEnMeta,
        stateNameEn.isAcceptableOrUnknown(
          data['state_name_en']!,
          _stateNameEnMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_stateNameEnMeta);
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    }
    if (data.containsKey('state_name_hi')) {
      context.handle(
        _stateNameHiMeta,
        stateNameHi.isAcceptableOrUnknown(
          data['state_name_hi']!,
          _stateNameHiMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_stateNameHiMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('pwd')) {
      context.handle(
        _pwdMeta,
        pwd.isAcceptableOrUnknown(data['pwd']!, _pwdMeta),
      );
    } else if (isInserting) {
      context.missing(_pwdMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('status2')) {
      context.handle(
        _status2Meta,
        status2.isAcceptableOrUnknown(data['status2']!, _status2Meta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {code};
  @override
  StateData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StateData(
      stateNameEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}state_name_en'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}code'],
      )!,
      stateNameHi: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}state_name_hi'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      pwd: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pwd'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}status'],
      )!,
      status2: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}status2'],
      )!,
    );
  }

  @override
  $StateTable createAlias(String alias) {
    return $StateTable(attachedDatabase, alias);
  }
}

class StateData extends DataClass implements Insertable<StateData> {
  final String stateNameEn;
  final int code;
  final String stateNameHi;
  final String userId;
  final String pwd;
  final int status;
  final int status2;
  const StateData({
    required this.stateNameEn,
    required this.code,
    required this.stateNameHi,
    required this.userId,
    required this.pwd,
    required this.status,
    required this.status2,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['state_name_en'] = Variable<String>(stateNameEn);
    map['code'] = Variable<int>(code);
    map['state_name_hi'] = Variable<String>(stateNameHi);
    map['user_id'] = Variable<String>(userId);
    map['pwd'] = Variable<String>(pwd);
    map['status'] = Variable<int>(status);
    map['status2'] = Variable<int>(status2);
    return map;
  }

  StateCompanion toCompanion(bool nullToAbsent) {
    return StateCompanion(
      stateNameEn: Value(stateNameEn),
      code: Value(code),
      stateNameHi: Value(stateNameHi),
      userId: Value(userId),
      pwd: Value(pwd),
      status: Value(status),
      status2: Value(status2),
    );
  }

  factory StateData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StateData(
      stateNameEn: serializer.fromJson<String>(json['stateNameEn']),
      code: serializer.fromJson<int>(json['code']),
      stateNameHi: serializer.fromJson<String>(json['stateNameHi']),
      userId: serializer.fromJson<String>(json['userId']),
      pwd: serializer.fromJson<String>(json['pwd']),
      status: serializer.fromJson<int>(json['status']),
      status2: serializer.fromJson<int>(json['status2']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'stateNameEn': serializer.toJson<String>(stateNameEn),
      'code': serializer.toJson<int>(code),
      'stateNameHi': serializer.toJson<String>(stateNameHi),
      'userId': serializer.toJson<String>(userId),
      'pwd': serializer.toJson<String>(pwd),
      'status': serializer.toJson<int>(status),
      'status2': serializer.toJson<int>(status2),
    };
  }

  StateData copyWith({
    String? stateNameEn,
    int? code,
    String? stateNameHi,
    String? userId,
    String? pwd,
    int? status,
    int? status2,
  }) => StateData(
    stateNameEn: stateNameEn ?? this.stateNameEn,
    code: code ?? this.code,
    stateNameHi: stateNameHi ?? this.stateNameHi,
    userId: userId ?? this.userId,
    pwd: pwd ?? this.pwd,
    status: status ?? this.status,
    status2: status2 ?? this.status2,
  );
  StateData copyWithCompanion(StateCompanion data) {
    return StateData(
      stateNameEn: data.stateNameEn.present
          ? data.stateNameEn.value
          : this.stateNameEn,
      code: data.code.present ? data.code.value : this.code,
      stateNameHi: data.stateNameHi.present
          ? data.stateNameHi.value
          : this.stateNameHi,
      userId: data.userId.present ? data.userId.value : this.userId,
      pwd: data.pwd.present ? data.pwd.value : this.pwd,
      status: data.status.present ? data.status.value : this.status,
      status2: data.status2.present ? data.status2.value : this.status2,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StateData(')
          ..write('stateNameEn: $stateNameEn, ')
          ..write('code: $code, ')
          ..write('stateNameHi: $stateNameHi, ')
          ..write('userId: $userId, ')
          ..write('pwd: $pwd, ')
          ..write('status: $status, ')
          ..write('status2: $status2')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(stateNameEn, code, stateNameHi, userId, pwd, status, status2);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StateData &&
          other.stateNameEn == this.stateNameEn &&
          other.code == this.code &&
          other.stateNameHi == this.stateNameHi &&
          other.userId == this.userId &&
          other.pwd == this.pwd &&
          other.status == this.status &&
          other.status2 == this.status2);
}

class StateCompanion extends UpdateCompanion<StateData> {
  final Value<String> stateNameEn;
  final Value<int> code;
  final Value<String> stateNameHi;
  final Value<String> userId;
  final Value<String> pwd;
  final Value<int> status;
  final Value<int> status2;
  const StateCompanion({
    this.stateNameEn = const Value.absent(),
    this.code = const Value.absent(),
    this.stateNameHi = const Value.absent(),
    this.userId = const Value.absent(),
    this.pwd = const Value.absent(),
    this.status = const Value.absent(),
    this.status2 = const Value.absent(),
  });
  StateCompanion.insert({
    required String stateNameEn,
    this.code = const Value.absent(),
    required String stateNameHi,
    required String userId,
    required String pwd,
    this.status = const Value.absent(),
    this.status2 = const Value.absent(),
  }) : stateNameEn = Value(stateNameEn),
       stateNameHi = Value(stateNameHi),
       userId = Value(userId),
       pwd = Value(pwd);
  static Insertable<StateData> custom({
    Expression<String>? stateNameEn,
    Expression<int>? code,
    Expression<String>? stateNameHi,
    Expression<String>? userId,
    Expression<String>? pwd,
    Expression<int>? status,
    Expression<int>? status2,
  }) {
    return RawValuesInsertable({
      if (stateNameEn != null) 'state_name_en': stateNameEn,
      if (code != null) 'code': code,
      if (stateNameHi != null) 'state_name_hi': stateNameHi,
      if (userId != null) 'user_id': userId,
      if (pwd != null) 'pwd': pwd,
      if (status != null) 'status': status,
      if (status2 != null) 'status2': status2,
    });
  }

  StateCompanion copyWith({
    Value<String>? stateNameEn,
    Value<int>? code,
    Value<String>? stateNameHi,
    Value<String>? userId,
    Value<String>? pwd,
    Value<int>? status,
    Value<int>? status2,
  }) {
    return StateCompanion(
      stateNameEn: stateNameEn ?? this.stateNameEn,
      code: code ?? this.code,
      stateNameHi: stateNameHi ?? this.stateNameHi,
      userId: userId ?? this.userId,
      pwd: pwd ?? this.pwd,
      status: status ?? this.status,
      status2: status2 ?? this.status2,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (stateNameEn.present) {
      map['state_name_en'] = Variable<String>(stateNameEn.value);
    }
    if (code.present) {
      map['code'] = Variable<int>(code.value);
    }
    if (stateNameHi.present) {
      map['state_name_hi'] = Variable<String>(stateNameHi.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (pwd.present) {
      map['pwd'] = Variable<String>(pwd.value);
    }
    if (status.present) {
      map['status'] = Variable<int>(status.value);
    }
    if (status2.present) {
      map['status2'] = Variable<int>(status2.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StateCompanion(')
          ..write('stateNameEn: $stateNameEn, ')
          ..write('code: $code, ')
          ..write('stateNameHi: $stateNameHi, ')
          ..write('userId: $userId, ')
          ..write('pwd: $pwd, ')
          ..write('status: $status, ')
          ..write('status2: $status2')
          ..write(')'))
        .toString();
  }
}

class $ResponseDataTable extends ResponseData
    with TableInfo<$ResponseDataTable, ResponseDataData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ResponseDataTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _snoMeta = const VerificationMeta('sno');
  @override
  late final GeneratedColumn<int> sno = GeneratedColumn<int>(
    'sno',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _urlMeta = const VerificationMeta('url');
  @override
  late final GeneratedColumn<String> url = GeneratedColumn<String>(
    'URL',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _soapactionMeta = const VerificationMeta(
    'soapaction',
  );
  @override
  late final GeneratedColumn<String> soapaction = GeneratedColumn<String>(
    'soapaction',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pwdMeta = const VerificationMeta('pwd');
  @override
  late final GeneratedColumn<String> pwd = GeneratedColumn<String>(
    'pwd',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _xmlDataMeta = const VerificationMeta(
    'xmlData',
  );
  @override
  late final GeneratedColumn<String> xmlData = GeneratedColumn<String>(
    'xmlData',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _responseMeta = const VerificationMeta(
    'response',
  );
  @override
  late final GeneratedColumn<String> response = GeneratedColumn<String>(
    'response',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncTimeMeta = const VerificationMeta(
    'syncTime',
  );
  @override
  late final GeneratedColumn<String> syncTime = GeneratedColumn<String>(
    'syncTime',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    sno,
    url,
    soapaction,
    id,
    pwd,
    xmlData,
    response,
    syncTime,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ResponseData';
  @override
  VerificationContext validateIntegrity(
    Insertable<ResponseDataData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sno')) {
      context.handle(
        _snoMeta,
        sno.isAcceptableOrUnknown(data['sno']!, _snoMeta),
      );
    }
    if (data.containsKey('URL')) {
      context.handle(
        _urlMeta,
        url.isAcceptableOrUnknown(data['URL']!, _urlMeta),
      );
    } else if (isInserting) {
      context.missing(_urlMeta);
    }
    if (data.containsKey('soapaction')) {
      context.handle(
        _soapactionMeta,
        soapaction.isAcceptableOrUnknown(data['soapaction']!, _soapactionMeta),
      );
    } else if (isInserting) {
      context.missing(_soapactionMeta);
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('pwd')) {
      context.handle(
        _pwdMeta,
        pwd.isAcceptableOrUnknown(data['pwd']!, _pwdMeta),
      );
    } else if (isInserting) {
      context.missing(_pwdMeta);
    }
    if (data.containsKey('xmlData')) {
      context.handle(
        _xmlDataMeta,
        xmlData.isAcceptableOrUnknown(data['xmlData']!, _xmlDataMeta),
      );
    } else if (isInserting) {
      context.missing(_xmlDataMeta);
    }
    if (data.containsKey('response')) {
      context.handle(
        _responseMeta,
        response.isAcceptableOrUnknown(data['response']!, _responseMeta),
      );
    } else if (isInserting) {
      context.missing(_responseMeta);
    }
    if (data.containsKey('syncTime')) {
      context.handle(
        _syncTimeMeta,
        syncTime.isAcceptableOrUnknown(data['syncTime']!, _syncTimeMeta),
      );
    } else if (isInserting) {
      context.missing(_syncTimeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {sno};
  @override
  ResponseDataData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ResponseDataData(
      sno: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sno'],
      )!,
      url: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}URL'],
      )!,
      soapaction: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}soapaction'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      pwd: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pwd'],
      )!,
      xmlData: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}xmlData'],
      )!,
      response: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}response'],
      )!,
      syncTime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}syncTime'],
      )!,
    );
  }

  @override
  $ResponseDataTable createAlias(String alias) {
    return $ResponseDataTable(attachedDatabase, alias);
  }
}

class ResponseDataData extends DataClass
    implements Insertable<ResponseDataData> {
  final int sno;
  final String url;
  final String soapaction;
  final String id;
  final String pwd;
  final String xmlData;
  final String response;
  final String syncTime;
  const ResponseDataData({
    required this.sno,
    required this.url,
    required this.soapaction,
    required this.id,
    required this.pwd,
    required this.xmlData,
    required this.response,
    required this.syncTime,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['sno'] = Variable<int>(sno);
    map['URL'] = Variable<String>(url);
    map['soapaction'] = Variable<String>(soapaction);
    map['id'] = Variable<String>(id);
    map['pwd'] = Variable<String>(pwd);
    map['xmlData'] = Variable<String>(xmlData);
    map['response'] = Variable<String>(response);
    map['syncTime'] = Variable<String>(syncTime);
    return map;
  }

  ResponseDataCompanion toCompanion(bool nullToAbsent) {
    return ResponseDataCompanion(
      sno: Value(sno),
      url: Value(url),
      soapaction: Value(soapaction),
      id: Value(id),
      pwd: Value(pwd),
      xmlData: Value(xmlData),
      response: Value(response),
      syncTime: Value(syncTime),
    );
  }

  factory ResponseDataData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ResponseDataData(
      sno: serializer.fromJson<int>(json['sno']),
      url: serializer.fromJson<String>(json['url']),
      soapaction: serializer.fromJson<String>(json['soapaction']),
      id: serializer.fromJson<String>(json['id']),
      pwd: serializer.fromJson<String>(json['pwd']),
      xmlData: serializer.fromJson<String>(json['xmlData']),
      response: serializer.fromJson<String>(json['response']),
      syncTime: serializer.fromJson<String>(json['syncTime']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'sno': serializer.toJson<int>(sno),
      'url': serializer.toJson<String>(url),
      'soapaction': serializer.toJson<String>(soapaction),
      'id': serializer.toJson<String>(id),
      'pwd': serializer.toJson<String>(pwd),
      'xmlData': serializer.toJson<String>(xmlData),
      'response': serializer.toJson<String>(response),
      'syncTime': serializer.toJson<String>(syncTime),
    };
  }

  ResponseDataData copyWith({
    int? sno,
    String? url,
    String? soapaction,
    String? id,
    String? pwd,
    String? xmlData,
    String? response,
    String? syncTime,
  }) => ResponseDataData(
    sno: sno ?? this.sno,
    url: url ?? this.url,
    soapaction: soapaction ?? this.soapaction,
    id: id ?? this.id,
    pwd: pwd ?? this.pwd,
    xmlData: xmlData ?? this.xmlData,
    response: response ?? this.response,
    syncTime: syncTime ?? this.syncTime,
  );
  ResponseDataData copyWithCompanion(ResponseDataCompanion data) {
    return ResponseDataData(
      sno: data.sno.present ? data.sno.value : this.sno,
      url: data.url.present ? data.url.value : this.url,
      soapaction: data.soapaction.present
          ? data.soapaction.value
          : this.soapaction,
      id: data.id.present ? data.id.value : this.id,
      pwd: data.pwd.present ? data.pwd.value : this.pwd,
      xmlData: data.xmlData.present ? data.xmlData.value : this.xmlData,
      response: data.response.present ? data.response.value : this.response,
      syncTime: data.syncTime.present ? data.syncTime.value : this.syncTime,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ResponseDataData(')
          ..write('sno: $sno, ')
          ..write('url: $url, ')
          ..write('soapaction: $soapaction, ')
          ..write('id: $id, ')
          ..write('pwd: $pwd, ')
          ..write('xmlData: $xmlData, ')
          ..write('response: $response, ')
          ..write('syncTime: $syncTime')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(sno, url, soapaction, id, pwd, xmlData, response, syncTime);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ResponseDataData &&
          other.sno == this.sno &&
          other.url == this.url &&
          other.soapaction == this.soapaction &&
          other.id == this.id &&
          other.pwd == this.pwd &&
          other.xmlData == this.xmlData &&
          other.response == this.response &&
          other.syncTime == this.syncTime);
}

class ResponseDataCompanion extends UpdateCompanion<ResponseDataData> {
  final Value<int> sno;
  final Value<String> url;
  final Value<String> soapaction;
  final Value<String> id;
  final Value<String> pwd;
  final Value<String> xmlData;
  final Value<String> response;
  final Value<String> syncTime;
  const ResponseDataCompanion({
    this.sno = const Value.absent(),
    this.url = const Value.absent(),
    this.soapaction = const Value.absent(),
    this.id = const Value.absent(),
    this.pwd = const Value.absent(),
    this.xmlData = const Value.absent(),
    this.response = const Value.absent(),
    this.syncTime = const Value.absent(),
  });
  ResponseDataCompanion.insert({
    this.sno = const Value.absent(),
    required String url,
    required String soapaction,
    required String id,
    required String pwd,
    required String xmlData,
    required String response,
    required String syncTime,
  }) : url = Value(url),
       soapaction = Value(soapaction),
       id = Value(id),
       pwd = Value(pwd),
       xmlData = Value(xmlData),
       response = Value(response),
       syncTime = Value(syncTime);
  static Insertable<ResponseDataData> custom({
    Expression<int>? sno,
    Expression<String>? url,
    Expression<String>? soapaction,
    Expression<String>? id,
    Expression<String>? pwd,
    Expression<String>? xmlData,
    Expression<String>? response,
    Expression<String>? syncTime,
  }) {
    return RawValuesInsertable({
      if (sno != null) 'sno': sno,
      if (url != null) 'URL': url,
      if (soapaction != null) 'soapaction': soapaction,
      if (id != null) 'id': id,
      if (pwd != null) 'pwd': pwd,
      if (xmlData != null) 'xmlData': xmlData,
      if (response != null) 'response': response,
      if (syncTime != null) 'syncTime': syncTime,
    });
  }

  ResponseDataCompanion copyWith({
    Value<int>? sno,
    Value<String>? url,
    Value<String>? soapaction,
    Value<String>? id,
    Value<String>? pwd,
    Value<String>? xmlData,
    Value<String>? response,
    Value<String>? syncTime,
  }) {
    return ResponseDataCompanion(
      sno: sno ?? this.sno,
      url: url ?? this.url,
      soapaction: soapaction ?? this.soapaction,
      id: id ?? this.id,
      pwd: pwd ?? this.pwd,
      xmlData: xmlData ?? this.xmlData,
      response: response ?? this.response,
      syncTime: syncTime ?? this.syncTime,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (sno.present) {
      map['sno'] = Variable<int>(sno.value);
    }
    if (url.present) {
      map['URL'] = Variable<String>(url.value);
    }
    if (soapaction.present) {
      map['soapaction'] = Variable<String>(soapaction.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (pwd.present) {
      map['pwd'] = Variable<String>(pwd.value);
    }
    if (xmlData.present) {
      map['xmlData'] = Variable<String>(xmlData.value);
    }
    if (response.present) {
      map['response'] = Variable<String>(response.value);
    }
    if (syncTime.present) {
      map['syncTime'] = Variable<String>(syncTime.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ResponseDataCompanion(')
          ..write('sno: $sno, ')
          ..write('url: $url, ')
          ..write('soapaction: $soapaction, ')
          ..write('id: $id, ')
          ..write('pwd: $pwd, ')
          ..write('xmlData: $xmlData, ')
          ..write('response: $response, ')
          ..write('syncTime: $syncTime')
          ..write(')'))
        .toString();
  }
}

class $ApiLogsTable extends ApiLogs with TableInfo<$ApiLogsTable, ApiLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ApiLogsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _requestTypeMeta = const VerificationMeta(
    'requestType',
  );
  @override
  late final GeneratedColumn<String> requestType = GeneratedColumn<String>(
    'request_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _requestBodyMeta = const VerificationMeta(
    'requestBody',
  );
  @override
  late final GeneratedColumn<String> requestBody = GeneratedColumn<String>(
    'request_body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _responseBodyMeta = const VerificationMeta(
    'responseBody',
  );
  @override
  late final GeneratedColumn<String> responseBody = GeneratedColumn<String>(
    'response_body',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant("PENDING"),
  );
  static const VerificationMeta _stepMeta = const VerificationMeta('step');
  @override
  late final GeneratedColumn<int> step = GeneratedColumn<int>(
    'step',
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    requestType,
    requestBody,
    responseBody,
    status,
    step,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'api_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<ApiLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('request_type')) {
      context.handle(
        _requestTypeMeta,
        requestType.isAcceptableOrUnknown(
          data['request_type']!,
          _requestTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_requestTypeMeta);
    }
    if (data.containsKey('request_body')) {
      context.handle(
        _requestBodyMeta,
        requestBody.isAcceptableOrUnknown(
          data['request_body']!,
          _requestBodyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_requestBodyMeta);
    }
    if (data.containsKey('response_body')) {
      context.handle(
        _responseBodyMeta,
        responseBody.isAcceptableOrUnknown(
          data['response_body']!,
          _responseBodyMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('step')) {
      context.handle(
        _stepMeta,
        step.isAcceptableOrUnknown(data['step']!, _stepMeta),
      );
    } else if (isInserting) {
      context.missing(_stepMeta);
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
  ApiLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ApiLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      requestType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}request_type'],
      )!,
      requestBody: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}request_body'],
      )!,
      responseBody: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}response_body'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      step: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}step'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ApiLogsTable createAlias(String alias) {
    return $ApiLogsTable(attachedDatabase, alias);
  }
}

class ApiLog extends DataClass implements Insertable<ApiLog> {
  final int id;
  final String requestType;
  final String requestBody;
  final String? responseBody;
  final String status;
  final int step;
  final DateTime createdAt;
  const ApiLog({
    required this.id,
    required this.requestType,
    required this.requestBody,
    this.responseBody,
    required this.status,
    required this.step,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['request_type'] = Variable<String>(requestType);
    map['request_body'] = Variable<String>(requestBody);
    if (!nullToAbsent || responseBody != null) {
      map['response_body'] = Variable<String>(responseBody);
    }
    map['status'] = Variable<String>(status);
    map['step'] = Variable<int>(step);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ApiLogsCompanion toCompanion(bool nullToAbsent) {
    return ApiLogsCompanion(
      id: Value(id),
      requestType: Value(requestType),
      requestBody: Value(requestBody),
      responseBody: responseBody == null && nullToAbsent
          ? const Value.absent()
          : Value(responseBody),
      status: Value(status),
      step: Value(step),
      createdAt: Value(createdAt),
    );
  }

  factory ApiLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ApiLog(
      id: serializer.fromJson<int>(json['id']),
      requestType: serializer.fromJson<String>(json['requestType']),
      requestBody: serializer.fromJson<String>(json['requestBody']),
      responseBody: serializer.fromJson<String?>(json['responseBody']),
      status: serializer.fromJson<String>(json['status']),
      step: serializer.fromJson<int>(json['step']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'requestType': serializer.toJson<String>(requestType),
      'requestBody': serializer.toJson<String>(requestBody),
      'responseBody': serializer.toJson<String?>(responseBody),
      'status': serializer.toJson<String>(status),
      'step': serializer.toJson<int>(step),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ApiLog copyWith({
    int? id,
    String? requestType,
    String? requestBody,
    Value<String?> responseBody = const Value.absent(),
    String? status,
    int? step,
    DateTime? createdAt,
  }) => ApiLog(
    id: id ?? this.id,
    requestType: requestType ?? this.requestType,
    requestBody: requestBody ?? this.requestBody,
    responseBody: responseBody.present ? responseBody.value : this.responseBody,
    status: status ?? this.status,
    step: step ?? this.step,
    createdAt: createdAt ?? this.createdAt,
  );
  ApiLog copyWithCompanion(ApiLogsCompanion data) {
    return ApiLog(
      id: data.id.present ? data.id.value : this.id,
      requestType: data.requestType.present
          ? data.requestType.value
          : this.requestType,
      requestBody: data.requestBody.present
          ? data.requestBody.value
          : this.requestBody,
      responseBody: data.responseBody.present
          ? data.responseBody.value
          : this.responseBody,
      status: data.status.present ? data.status.value : this.status,
      step: data.step.present ? data.step.value : this.step,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ApiLog(')
          ..write('id: $id, ')
          ..write('requestType: $requestType, ')
          ..write('requestBody: $requestBody, ')
          ..write('responseBody: $responseBody, ')
          ..write('status: $status, ')
          ..write('step: $step, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    requestType,
    requestBody,
    responseBody,
    status,
    step,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ApiLog &&
          other.id == this.id &&
          other.requestType == this.requestType &&
          other.requestBody == this.requestBody &&
          other.responseBody == this.responseBody &&
          other.status == this.status &&
          other.step == this.step &&
          other.createdAt == this.createdAt);
}

class ApiLogsCompanion extends UpdateCompanion<ApiLog> {
  final Value<int> id;
  final Value<String> requestType;
  final Value<String> requestBody;
  final Value<String?> responseBody;
  final Value<String> status;
  final Value<int> step;
  final Value<DateTime> createdAt;
  const ApiLogsCompanion({
    this.id = const Value.absent(),
    this.requestType = const Value.absent(),
    this.requestBody = const Value.absent(),
    this.responseBody = const Value.absent(),
    this.status = const Value.absent(),
    this.step = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ApiLogsCompanion.insert({
    this.id = const Value.absent(),
    required String requestType,
    required String requestBody,
    this.responseBody = const Value.absent(),
    this.status = const Value.absent(),
    required int step,
    this.createdAt = const Value.absent(),
  }) : requestType = Value(requestType),
       requestBody = Value(requestBody),
       step = Value(step);
  static Insertable<ApiLog> custom({
    Expression<int>? id,
    Expression<String>? requestType,
    Expression<String>? requestBody,
    Expression<String>? responseBody,
    Expression<String>? status,
    Expression<int>? step,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (requestType != null) 'request_type': requestType,
      if (requestBody != null) 'request_body': requestBody,
      if (responseBody != null) 'response_body': responseBody,
      if (status != null) 'status': status,
      if (step != null) 'step': step,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ApiLogsCompanion copyWith({
    Value<int>? id,
    Value<String>? requestType,
    Value<String>? requestBody,
    Value<String?>? responseBody,
    Value<String>? status,
    Value<int>? step,
    Value<DateTime>? createdAt,
  }) {
    return ApiLogsCompanion(
      id: id ?? this.id,
      requestType: requestType ?? this.requestType,
      requestBody: requestBody ?? this.requestBody,
      responseBody: responseBody ?? this.responseBody,
      status: status ?? this.status,
      step: step ?? this.step,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (requestType.present) {
      map['request_type'] = Variable<String>(requestType.value);
    }
    if (requestBody.present) {
      map['request_body'] = Variable<String>(requestBody.value);
    }
    if (responseBody.present) {
      map['response_body'] = Variable<String>(responseBody.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (step.present) {
      map['step'] = Variable<int>(step.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ApiLogsCompanion(')
          ..write('id: $id, ')
          ..write('requestType: $requestType, ')
          ..write('requestBody: $requestBody, ')
          ..write('responseBody: $responseBody, ')
          ..write('status: $status, ')
          ..write('step: $step, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $AshaDetsNicTable extends AshaDetsNic
    with TableInfo<$AshaDetsNicTable, AshaDetsNicData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AshaDetsNicTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _stateCodeMeta = const VerificationMeta(
    'stateCode',
  );
  @override
  late final GeneratedColumn<String> stateCode = GeneratedColumn<String>(
    'State_Code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stateNameMeta = const VerificationMeta(
    'stateName',
  );
  @override
  late final GeneratedColumn<String> stateName = GeneratedColumn<String>(
    'StateName',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _districtCodeMeta = const VerificationMeta(
    'districtCode',
  );
  @override
  late final GeneratedColumn<String> districtCode = GeneratedColumn<String>(
    'District_Code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _districtNameMeta = const VerificationMeta(
    'districtName',
  );
  @override
  late final GeneratedColumn<String> districtName = GeneratedColumn<String>(
    'Dist_Name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _healthBlockCodeMeta = const VerificationMeta(
    'healthBlockCode',
  );
  @override
  late final GeneratedColumn<String> healthBlockCode = GeneratedColumn<String>(
    'HealthBlock_Code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _blockNameMeta = const VerificationMeta(
    'blockName',
  );
  @override
  late final GeneratedColumn<String> blockName = GeneratedColumn<String>(
    'Block_Name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _healthFacilityTypeMeta =
      const VerificationMeta('healthFacilityType');
  @override
  late final GeneratedColumn<String> healthFacilityType =
      GeneratedColumn<String>(
        'HealthFacility_Type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _healthFacilityCodeMeta =
      const VerificationMeta('healthFacilityCode');
  @override
  late final GeneratedColumn<String> healthFacilityCode =
      GeneratedColumn<String>(
        'HealthFacilityCode',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _phcNameMeta = const VerificationMeta(
    'phcName',
  );
  @override
  late final GeneratedColumn<String> phcName = GeneratedColumn<String>(
    'Phc_Name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _healthSubFacilityCodeMeta =
      const VerificationMeta('healthSubFacilityCode');
  @override
  late final GeneratedColumn<String> healthSubFacilityCode =
      GeneratedColumn<String>(
        'HealthSubFacility_Code',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _subPhcNameMeta = const VerificationMeta(
    'subPhcName',
  );
  @override
  late final GeneratedColumn<String> subPhcName = GeneratedColumn<String>(
    'SubPhc_Name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _villageCodeMeta = const VerificationMeta(
    'villageCode',
  );
  @override
  late final GeneratedColumn<String> villageCode = GeneratedColumn<String>(
    'Village_Code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _villageNameMeta = const VerificationMeta(
    'villageName',
  );
  @override
  late final GeneratedColumn<String> villageName = GeneratedColumn<String>(
    'Village_Name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'Name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _talukaCodeMeta = const VerificationMeta(
    'talukaCode',
  );
  @override
  late final GeneratedColumn<String> talukaCode = GeneratedColumn<String>(
    'Taluka_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _talukaNameMeta = const VerificationMeta(
    'talukaName',
  );
  @override
  late final GeneratedColumn<String> talukaName = GeneratedColumn<String>(
    'Taluka_Name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contactNoMeta = const VerificationMeta(
    'contactNo',
  );
  @override
  late final GeneratedColumn<String> contactNo = GeneratedColumn<String>(
    'Contact_no',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _aadharNoMeta = const VerificationMeta(
    'aadharNo',
  );
  @override
  late final GeneratedColumn<String> aadharNo = GeneratedColumn<String>(
    'Aadhar_no',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ashaNameMeta = const VerificationMeta(
    'ashaName',
  );
  @override
  late final GeneratedColumn<String> ashaName = GeneratedColumn<String>(
    'Asha_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ashaIdMeta = const VerificationMeta('ashaId');
  @override
  late final GeneratedColumn<String> ashaId = GeneratedColumn<String>(
    'asha_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ruralUrbanMeta = const VerificationMeta(
    'ruralUrban',
  );
  @override
  late final GeneratedColumn<String> ruralUrban = GeneratedColumn<String>(
    'Rural_Urban',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userNameMeta = const VerificationMeta(
    'userName',
  );
  @override
  late final GeneratedColumn<String> userName = GeneratedColumn<String>(
    'user_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pwdMeta = const VerificationMeta('pwd');
  @override
  late final GeneratedColumn<String> pwd = GeneratedColumn<String>(
    'pwd',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _asha_dets_nic_ex1Meta = const VerificationMeta(
    'asha_dets_nic_ex1',
  );
  @override
  late final GeneratedColumn<String> asha_dets_nic_ex1 =
      GeneratedColumn<String>(
        'asha_dets_nic_ex1',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _asha_dets_nic_ex2Meta = const VerificationMeta(
    'asha_dets_nic_ex2',
  );
  @override
  late final GeneratedColumn<String> asha_dets_nic_ex2 =
      GeneratedColumn<String>(
        'asha_dets_nic_ex2',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _districtMddsCodeMeta = const VerificationMeta(
    'districtMddsCode',
  );
  @override
  late final GeneratedColumn<String> districtMddsCode = GeneratedColumn<String>(
    'District_MDDSCode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ANM_IDMeta = const VerificationMeta('ANM_ID');
  @override
  late final GeneratedColumn<String> ANM_ID = GeneratedColumn<String>(
    'ANM_ID',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hprIdMeta = const VerificationMeta('hprId');
  @override
  late final GeneratedColumn<String> hprId = GeneratedColumn<String>(
    'HPR_ID',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _genderMeta = const VerificationMeta('gender');
  @override
  late final GeneratedColumn<String> gender = GeneratedColumn<String>(
    'Gender',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _healthSubFacilityMappedMeta =
      const VerificationMeta('healthSubFacilityMapped');
  @override
  late final GeneratedColumn<String> healthSubFacilityMapped =
      GeneratedColumn<String>(
        'HealthSubFacilityMapped',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _totalVillageMappedMeta =
      const VerificationMeta('totalVillageMapped');
  @override
  late final GeneratedColumn<String> totalVillageMapped =
      GeneratedColumn<String>(
        'TotalVillageMapped',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [
    stateCode,
    stateName,
    districtCode,
    districtName,
    healthBlockCode,
    blockName,
    healthFacilityType,
    healthFacilityCode,
    phcName,
    healthSubFacilityCode,
    subPhcName,
    villageCode,
    villageName,
    name,
    talukaCode,
    talukaName,
    contactNo,
    aadharNo,
    ashaName,
    ashaId,
    ruralUrban,
    userName,
    pwd,
    asha_dets_nic_ex1,
    asha_dets_nic_ex2,
    districtMddsCode,
    ANM_ID,
    hprId,
    gender,
    healthSubFacilityMapped,
    totalVillageMapped,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'asha_dets_nic';
  @override
  VerificationContext validateIntegrity(
    Insertable<AshaDetsNicData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('State_Code')) {
      context.handle(
        _stateCodeMeta,
        stateCode.isAcceptableOrUnknown(data['State_Code']!, _stateCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_stateCodeMeta);
    }
    if (data.containsKey('StateName')) {
      context.handle(
        _stateNameMeta,
        stateName.isAcceptableOrUnknown(data['StateName']!, _stateNameMeta),
      );
    } else if (isInserting) {
      context.missing(_stateNameMeta);
    }
    if (data.containsKey('District_Code')) {
      context.handle(
        _districtCodeMeta,
        districtCode.isAcceptableOrUnknown(
          data['District_Code']!,
          _districtCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_districtCodeMeta);
    }
    if (data.containsKey('Dist_Name')) {
      context.handle(
        _districtNameMeta,
        districtName.isAcceptableOrUnknown(
          data['Dist_Name']!,
          _districtNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_districtNameMeta);
    }
    if (data.containsKey('HealthBlock_Code')) {
      context.handle(
        _healthBlockCodeMeta,
        healthBlockCode.isAcceptableOrUnknown(
          data['HealthBlock_Code']!,
          _healthBlockCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_healthBlockCodeMeta);
    }
    if (data.containsKey('Block_Name')) {
      context.handle(
        _blockNameMeta,
        blockName.isAcceptableOrUnknown(data['Block_Name']!, _blockNameMeta),
      );
    } else if (isInserting) {
      context.missing(_blockNameMeta);
    }
    if (data.containsKey('HealthFacility_Type')) {
      context.handle(
        _healthFacilityTypeMeta,
        healthFacilityType.isAcceptableOrUnknown(
          data['HealthFacility_Type']!,
          _healthFacilityTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_healthFacilityTypeMeta);
    }
    if (data.containsKey('HealthFacilityCode')) {
      context.handle(
        _healthFacilityCodeMeta,
        healthFacilityCode.isAcceptableOrUnknown(
          data['HealthFacilityCode']!,
          _healthFacilityCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_healthFacilityCodeMeta);
    }
    if (data.containsKey('Phc_Name')) {
      context.handle(
        _phcNameMeta,
        phcName.isAcceptableOrUnknown(data['Phc_Name']!, _phcNameMeta),
      );
    } else if (isInserting) {
      context.missing(_phcNameMeta);
    }
    if (data.containsKey('HealthSubFacility_Code')) {
      context.handle(
        _healthSubFacilityCodeMeta,
        healthSubFacilityCode.isAcceptableOrUnknown(
          data['HealthSubFacility_Code']!,
          _healthSubFacilityCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_healthSubFacilityCodeMeta);
    }
    if (data.containsKey('SubPhc_Name')) {
      context.handle(
        _subPhcNameMeta,
        subPhcName.isAcceptableOrUnknown(data['SubPhc_Name']!, _subPhcNameMeta),
      );
    } else if (isInserting) {
      context.missing(_subPhcNameMeta);
    }
    if (data.containsKey('Village_Code')) {
      context.handle(
        _villageCodeMeta,
        villageCode.isAcceptableOrUnknown(
          data['Village_Code']!,
          _villageCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_villageCodeMeta);
    }
    if (data.containsKey('Village_Name')) {
      context.handle(
        _villageNameMeta,
        villageName.isAcceptableOrUnknown(
          data['Village_Name']!,
          _villageNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_villageNameMeta);
    }
    if (data.containsKey('Name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['Name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('Taluka_code')) {
      context.handle(
        _talukaCodeMeta,
        talukaCode.isAcceptableOrUnknown(data['Taluka_code']!, _talukaCodeMeta),
      );
    }
    if (data.containsKey('Taluka_Name')) {
      context.handle(
        _talukaNameMeta,
        talukaName.isAcceptableOrUnknown(data['Taluka_Name']!, _talukaNameMeta),
      );
    } else if (isInserting) {
      context.missing(_talukaNameMeta);
    }
    if (data.containsKey('Contact_no')) {
      context.handle(
        _contactNoMeta,
        contactNo.isAcceptableOrUnknown(data['Contact_no']!, _contactNoMeta),
      );
    } else if (isInserting) {
      context.missing(_contactNoMeta);
    }
    if (data.containsKey('Aadhar_no')) {
      context.handle(
        _aadharNoMeta,
        aadharNo.isAcceptableOrUnknown(data['Aadhar_no']!, _aadharNoMeta),
      );
    } else if (isInserting) {
      context.missing(_aadharNoMeta);
    }
    if (data.containsKey('Asha_name')) {
      context.handle(
        _ashaNameMeta,
        ashaName.isAcceptableOrUnknown(data['Asha_name']!, _ashaNameMeta),
      );
    } else if (isInserting) {
      context.missing(_ashaNameMeta);
    }
    if (data.containsKey('asha_id')) {
      context.handle(
        _ashaIdMeta,
        ashaId.isAcceptableOrUnknown(data['asha_id']!, _ashaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_ashaIdMeta);
    }
    if (data.containsKey('Rural_Urban')) {
      context.handle(
        _ruralUrbanMeta,
        ruralUrban.isAcceptableOrUnknown(data['Rural_Urban']!, _ruralUrbanMeta),
      );
    } else if (isInserting) {
      context.missing(_ruralUrbanMeta);
    }
    if (data.containsKey('user_name')) {
      context.handle(
        _userNameMeta,
        userName.isAcceptableOrUnknown(data['user_name']!, _userNameMeta),
      );
    } else if (isInserting) {
      context.missing(_userNameMeta);
    }
    if (data.containsKey('pwd')) {
      context.handle(
        _pwdMeta,
        pwd.isAcceptableOrUnknown(data['pwd']!, _pwdMeta),
      );
    } else if (isInserting) {
      context.missing(_pwdMeta);
    }
    if (data.containsKey('asha_dets_nic_ex1')) {
      context.handle(
        _asha_dets_nic_ex1Meta,
        asha_dets_nic_ex1.isAcceptableOrUnknown(
          data['asha_dets_nic_ex1']!,
          _asha_dets_nic_ex1Meta,
        ),
      );
    } else if (isInserting) {
      context.missing(_asha_dets_nic_ex1Meta);
    }
    if (data.containsKey('asha_dets_nic_ex2')) {
      context.handle(
        _asha_dets_nic_ex2Meta,
        asha_dets_nic_ex2.isAcceptableOrUnknown(
          data['asha_dets_nic_ex2']!,
          _asha_dets_nic_ex2Meta,
        ),
      );
    } else if (isInserting) {
      context.missing(_asha_dets_nic_ex2Meta);
    }
    if (data.containsKey('District_MDDSCode')) {
      context.handle(
        _districtMddsCodeMeta,
        districtMddsCode.isAcceptableOrUnknown(
          data['District_MDDSCode']!,
          _districtMddsCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_districtMddsCodeMeta);
    }
    if (data.containsKey('ANM_ID')) {
      context.handle(
        _ANM_IDMeta,
        ANM_ID.isAcceptableOrUnknown(data['ANM_ID']!, _ANM_IDMeta),
      );
    } else if (isInserting) {
      context.missing(_ANM_IDMeta);
    }
    if (data.containsKey('HPR_ID')) {
      context.handle(
        _hprIdMeta,
        hprId.isAcceptableOrUnknown(data['HPR_ID']!, _hprIdMeta),
      );
    } else if (isInserting) {
      context.missing(_hprIdMeta);
    }
    if (data.containsKey('Gender')) {
      context.handle(
        _genderMeta,
        gender.isAcceptableOrUnknown(data['Gender']!, _genderMeta),
      );
    } else if (isInserting) {
      context.missing(_genderMeta);
    }
    if (data.containsKey('HealthSubFacilityMapped')) {
      context.handle(
        _healthSubFacilityMappedMeta,
        healthSubFacilityMapped.isAcceptableOrUnknown(
          data['HealthSubFacilityMapped']!,
          _healthSubFacilityMappedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_healthSubFacilityMappedMeta);
    }
    if (data.containsKey('TotalVillageMapped')) {
      context.handle(
        _totalVillageMappedMeta,
        totalVillageMapped.isAcceptableOrUnknown(
          data['TotalVillageMapped']!,
          _totalVillageMappedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalVillageMappedMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  AshaDetsNicData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AshaDetsNicData(
      stateCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}State_Code'],
      )!,
      stateName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}StateName'],
      )!,
      districtCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}District_Code'],
      )!,
      districtName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}Dist_Name'],
      )!,
      healthBlockCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}HealthBlock_Code'],
      )!,
      blockName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}Block_Name'],
      )!,
      healthFacilityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}HealthFacility_Type'],
      )!,
      healthFacilityCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}HealthFacilityCode'],
      )!,
      phcName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}Phc_Name'],
      )!,
      healthSubFacilityCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}HealthSubFacility_Code'],
      )!,
      subPhcName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}SubPhc_Name'],
      )!,
      villageCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}Village_Code'],
      )!,
      villageName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}Village_Name'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}Name'],
      )!,
      talukaCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}Taluka_code'],
      ),
      talukaName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}Taluka_Name'],
      )!,
      contactNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}Contact_no'],
      )!,
      aadharNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}Aadhar_no'],
      )!,
      ashaName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}Asha_name'],
      )!,
      ashaId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}asha_id'],
      )!,
      ruralUrban: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}Rural_Urban'],
      )!,
      userName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_name'],
      )!,
      pwd: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pwd'],
      )!,
      asha_dets_nic_ex1: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}asha_dets_nic_ex1'],
      )!,
      asha_dets_nic_ex2: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}asha_dets_nic_ex2'],
      )!,
      districtMddsCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}District_MDDSCode'],
      )!,
      ANM_ID: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ANM_ID'],
      )!,
      hprId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}HPR_ID'],
      )!,
      gender: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}Gender'],
      )!,
      healthSubFacilityMapped: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}HealthSubFacilityMapped'],
      )!,
      totalVillageMapped: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}TotalVillageMapped'],
      )!,
    );
  }

  @override
  $AshaDetsNicTable createAlias(String alias) {
    return $AshaDetsNicTable(attachedDatabase, alias);
  }
}

class AshaDetsNicData extends DataClass implements Insertable<AshaDetsNicData> {
  final String stateCode;
  final String stateName;
  final String districtCode;
  final String districtName;
  final String healthBlockCode;
  final String blockName;
  final String healthFacilityType;
  final String healthFacilityCode;
  final String phcName;
  final String healthSubFacilityCode;
  final String subPhcName;
  final String villageCode;
  final String villageName;
  final String name;
  final String? talukaCode;
  final String talukaName;
  final String contactNo;
  final String aadharNo;
  final String ashaName;
  final String ashaId;
  final String ruralUrban;
  final String userName;
  final String pwd;
  final String asha_dets_nic_ex1;
  final String asha_dets_nic_ex2;
  final String districtMddsCode;
  final String ANM_ID;
  final String hprId;
  final String gender;
  final String healthSubFacilityMapped;
  final String totalVillageMapped;
  const AshaDetsNicData({
    required this.stateCode,
    required this.stateName,
    required this.districtCode,
    required this.districtName,
    required this.healthBlockCode,
    required this.blockName,
    required this.healthFacilityType,
    required this.healthFacilityCode,
    required this.phcName,
    required this.healthSubFacilityCode,
    required this.subPhcName,
    required this.villageCode,
    required this.villageName,
    required this.name,
    this.talukaCode,
    required this.talukaName,
    required this.contactNo,
    required this.aadharNo,
    required this.ashaName,
    required this.ashaId,
    required this.ruralUrban,
    required this.userName,
    required this.pwd,
    required this.asha_dets_nic_ex1,
    required this.asha_dets_nic_ex2,
    required this.districtMddsCode,
    required this.ANM_ID,
    required this.hprId,
    required this.gender,
    required this.healthSubFacilityMapped,
    required this.totalVillageMapped,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['State_Code'] = Variable<String>(stateCode);
    map['StateName'] = Variable<String>(stateName);
    map['District_Code'] = Variable<String>(districtCode);
    map['Dist_Name'] = Variable<String>(districtName);
    map['HealthBlock_Code'] = Variable<String>(healthBlockCode);
    map['Block_Name'] = Variable<String>(blockName);
    map['HealthFacility_Type'] = Variable<String>(healthFacilityType);
    map['HealthFacilityCode'] = Variable<String>(healthFacilityCode);
    map['Phc_Name'] = Variable<String>(phcName);
    map['HealthSubFacility_Code'] = Variable<String>(healthSubFacilityCode);
    map['SubPhc_Name'] = Variable<String>(subPhcName);
    map['Village_Code'] = Variable<String>(villageCode);
    map['Village_Name'] = Variable<String>(villageName);
    map['Name'] = Variable<String>(name);
    if (!nullToAbsent || talukaCode != null) {
      map['Taluka_code'] = Variable<String>(talukaCode);
    }
    map['Taluka_Name'] = Variable<String>(talukaName);
    map['Contact_no'] = Variable<String>(contactNo);
    map['Aadhar_no'] = Variable<String>(aadharNo);
    map['Asha_name'] = Variable<String>(ashaName);
    map['asha_id'] = Variable<String>(ashaId);
    map['Rural_Urban'] = Variable<String>(ruralUrban);
    map['user_name'] = Variable<String>(userName);
    map['pwd'] = Variable<String>(pwd);
    map['asha_dets_nic_ex1'] = Variable<String>(asha_dets_nic_ex1);
    map['asha_dets_nic_ex2'] = Variable<String>(asha_dets_nic_ex2);
    map['District_MDDSCode'] = Variable<String>(districtMddsCode);
    map['ANM_ID'] = Variable<String>(ANM_ID);
    map['HPR_ID'] = Variable<String>(hprId);
    map['Gender'] = Variable<String>(gender);
    map['HealthSubFacilityMapped'] = Variable<String>(healthSubFacilityMapped);
    map['TotalVillageMapped'] = Variable<String>(totalVillageMapped);
    return map;
  }

  AshaDetsNicCompanion toCompanion(bool nullToAbsent) {
    return AshaDetsNicCompanion(
      stateCode: Value(stateCode),
      stateName: Value(stateName),
      districtCode: Value(districtCode),
      districtName: Value(districtName),
      healthBlockCode: Value(healthBlockCode),
      blockName: Value(blockName),
      healthFacilityType: Value(healthFacilityType),
      healthFacilityCode: Value(healthFacilityCode),
      phcName: Value(phcName),
      healthSubFacilityCode: Value(healthSubFacilityCode),
      subPhcName: Value(subPhcName),
      villageCode: Value(villageCode),
      villageName: Value(villageName),
      name: Value(name),
      talukaCode: talukaCode == null && nullToAbsent
          ? const Value.absent()
          : Value(talukaCode),
      talukaName: Value(talukaName),
      contactNo: Value(contactNo),
      aadharNo: Value(aadharNo),
      ashaName: Value(ashaName),
      ashaId: Value(ashaId),
      ruralUrban: Value(ruralUrban),
      userName: Value(userName),
      pwd: Value(pwd),
      asha_dets_nic_ex1: Value(asha_dets_nic_ex1),
      asha_dets_nic_ex2: Value(asha_dets_nic_ex2),
      districtMddsCode: Value(districtMddsCode),
      ANM_ID: Value(ANM_ID),
      hprId: Value(hprId),
      gender: Value(gender),
      healthSubFacilityMapped: Value(healthSubFacilityMapped),
      totalVillageMapped: Value(totalVillageMapped),
    );
  }

  factory AshaDetsNicData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AshaDetsNicData(
      stateCode: serializer.fromJson<String>(json['stateCode']),
      stateName: serializer.fromJson<String>(json['stateName']),
      districtCode: serializer.fromJson<String>(json['districtCode']),
      districtName: serializer.fromJson<String>(json['districtName']),
      healthBlockCode: serializer.fromJson<String>(json['healthBlockCode']),
      blockName: serializer.fromJson<String>(json['blockName']),
      healthFacilityType: serializer.fromJson<String>(
        json['healthFacilityType'],
      ),
      healthFacilityCode: serializer.fromJson<String>(
        json['healthFacilityCode'],
      ),
      phcName: serializer.fromJson<String>(json['phcName']),
      healthSubFacilityCode: serializer.fromJson<String>(
        json['healthSubFacilityCode'],
      ),
      subPhcName: serializer.fromJson<String>(json['subPhcName']),
      villageCode: serializer.fromJson<String>(json['villageCode']),
      villageName: serializer.fromJson<String>(json['villageName']),
      name: serializer.fromJson<String>(json['name']),
      talukaCode: serializer.fromJson<String?>(json['talukaCode']),
      talukaName: serializer.fromJson<String>(json['talukaName']),
      contactNo: serializer.fromJson<String>(json['contactNo']),
      aadharNo: serializer.fromJson<String>(json['aadharNo']),
      ashaName: serializer.fromJson<String>(json['ashaName']),
      ashaId: serializer.fromJson<String>(json['ashaId']),
      ruralUrban: serializer.fromJson<String>(json['ruralUrban']),
      userName: serializer.fromJson<String>(json['userName']),
      pwd: serializer.fromJson<String>(json['pwd']),
      asha_dets_nic_ex1: serializer.fromJson<String>(json['asha_dets_nic_ex1']),
      asha_dets_nic_ex2: serializer.fromJson<String>(json['asha_dets_nic_ex2']),
      districtMddsCode: serializer.fromJson<String>(json['districtMddsCode']),
      ANM_ID: serializer.fromJson<String>(json['ANM_ID']),
      hprId: serializer.fromJson<String>(json['hprId']),
      gender: serializer.fromJson<String>(json['gender']),
      healthSubFacilityMapped: serializer.fromJson<String>(
        json['healthSubFacilityMapped'],
      ),
      totalVillageMapped: serializer.fromJson<String>(
        json['totalVillageMapped'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'stateCode': serializer.toJson<String>(stateCode),
      'stateName': serializer.toJson<String>(stateName),
      'districtCode': serializer.toJson<String>(districtCode),
      'districtName': serializer.toJson<String>(districtName),
      'healthBlockCode': serializer.toJson<String>(healthBlockCode),
      'blockName': serializer.toJson<String>(blockName),
      'healthFacilityType': serializer.toJson<String>(healthFacilityType),
      'healthFacilityCode': serializer.toJson<String>(healthFacilityCode),
      'phcName': serializer.toJson<String>(phcName),
      'healthSubFacilityCode': serializer.toJson<String>(healthSubFacilityCode),
      'subPhcName': serializer.toJson<String>(subPhcName),
      'villageCode': serializer.toJson<String>(villageCode),
      'villageName': serializer.toJson<String>(villageName),
      'name': serializer.toJson<String>(name),
      'talukaCode': serializer.toJson<String?>(talukaCode),
      'talukaName': serializer.toJson<String>(talukaName),
      'contactNo': serializer.toJson<String>(contactNo),
      'aadharNo': serializer.toJson<String>(aadharNo),
      'ashaName': serializer.toJson<String>(ashaName),
      'ashaId': serializer.toJson<String>(ashaId),
      'ruralUrban': serializer.toJson<String>(ruralUrban),
      'userName': serializer.toJson<String>(userName),
      'pwd': serializer.toJson<String>(pwd),
      'asha_dets_nic_ex1': serializer.toJson<String>(asha_dets_nic_ex1),
      'asha_dets_nic_ex2': serializer.toJson<String>(asha_dets_nic_ex2),
      'districtMddsCode': serializer.toJson<String>(districtMddsCode),
      'ANM_ID': serializer.toJson<String>(ANM_ID),
      'hprId': serializer.toJson<String>(hprId),
      'gender': serializer.toJson<String>(gender),
      'healthSubFacilityMapped': serializer.toJson<String>(
        healthSubFacilityMapped,
      ),
      'totalVillageMapped': serializer.toJson<String>(totalVillageMapped),
    };
  }

  AshaDetsNicData copyWith({
    String? stateCode,
    String? stateName,
    String? districtCode,
    String? districtName,
    String? healthBlockCode,
    String? blockName,
    String? healthFacilityType,
    String? healthFacilityCode,
    String? phcName,
    String? healthSubFacilityCode,
    String? subPhcName,
    String? villageCode,
    String? villageName,
    String? name,
    Value<String?> talukaCode = const Value.absent(),
    String? talukaName,
    String? contactNo,
    String? aadharNo,
    String? ashaName,
    String? ashaId,
    String? ruralUrban,
    String? userName,
    String? pwd,
    String? asha_dets_nic_ex1,
    String? asha_dets_nic_ex2,
    String? districtMddsCode,
    String? ANM_ID,
    String? hprId,
    String? gender,
    String? healthSubFacilityMapped,
    String? totalVillageMapped,
  }) => AshaDetsNicData(
    stateCode: stateCode ?? this.stateCode,
    stateName: stateName ?? this.stateName,
    districtCode: districtCode ?? this.districtCode,
    districtName: districtName ?? this.districtName,
    healthBlockCode: healthBlockCode ?? this.healthBlockCode,
    blockName: blockName ?? this.blockName,
    healthFacilityType: healthFacilityType ?? this.healthFacilityType,
    healthFacilityCode: healthFacilityCode ?? this.healthFacilityCode,
    phcName: phcName ?? this.phcName,
    healthSubFacilityCode: healthSubFacilityCode ?? this.healthSubFacilityCode,
    subPhcName: subPhcName ?? this.subPhcName,
    villageCode: villageCode ?? this.villageCode,
    villageName: villageName ?? this.villageName,
    name: name ?? this.name,
    talukaCode: talukaCode.present ? talukaCode.value : this.talukaCode,
    talukaName: talukaName ?? this.talukaName,
    contactNo: contactNo ?? this.contactNo,
    aadharNo: aadharNo ?? this.aadharNo,
    ashaName: ashaName ?? this.ashaName,
    ashaId: ashaId ?? this.ashaId,
    ruralUrban: ruralUrban ?? this.ruralUrban,
    userName: userName ?? this.userName,
    pwd: pwd ?? this.pwd,
    asha_dets_nic_ex1: asha_dets_nic_ex1 ?? this.asha_dets_nic_ex1,
    asha_dets_nic_ex2: asha_dets_nic_ex2 ?? this.asha_dets_nic_ex2,
    districtMddsCode: districtMddsCode ?? this.districtMddsCode,
    ANM_ID: ANM_ID ?? this.ANM_ID,
    hprId: hprId ?? this.hprId,
    gender: gender ?? this.gender,
    healthSubFacilityMapped:
        healthSubFacilityMapped ?? this.healthSubFacilityMapped,
    totalVillageMapped: totalVillageMapped ?? this.totalVillageMapped,
  );
  AshaDetsNicData copyWithCompanion(AshaDetsNicCompanion data) {
    return AshaDetsNicData(
      stateCode: data.stateCode.present ? data.stateCode.value : this.stateCode,
      stateName: data.stateName.present ? data.stateName.value : this.stateName,
      districtCode: data.districtCode.present
          ? data.districtCode.value
          : this.districtCode,
      districtName: data.districtName.present
          ? data.districtName.value
          : this.districtName,
      healthBlockCode: data.healthBlockCode.present
          ? data.healthBlockCode.value
          : this.healthBlockCode,
      blockName: data.blockName.present ? data.blockName.value : this.blockName,
      healthFacilityType: data.healthFacilityType.present
          ? data.healthFacilityType.value
          : this.healthFacilityType,
      healthFacilityCode: data.healthFacilityCode.present
          ? data.healthFacilityCode.value
          : this.healthFacilityCode,
      phcName: data.phcName.present ? data.phcName.value : this.phcName,
      healthSubFacilityCode: data.healthSubFacilityCode.present
          ? data.healthSubFacilityCode.value
          : this.healthSubFacilityCode,
      subPhcName: data.subPhcName.present
          ? data.subPhcName.value
          : this.subPhcName,
      villageCode: data.villageCode.present
          ? data.villageCode.value
          : this.villageCode,
      villageName: data.villageName.present
          ? data.villageName.value
          : this.villageName,
      name: data.name.present ? data.name.value : this.name,
      talukaCode: data.talukaCode.present
          ? data.talukaCode.value
          : this.talukaCode,
      talukaName: data.talukaName.present
          ? data.talukaName.value
          : this.talukaName,
      contactNo: data.contactNo.present ? data.contactNo.value : this.contactNo,
      aadharNo: data.aadharNo.present ? data.aadharNo.value : this.aadharNo,
      ashaName: data.ashaName.present ? data.ashaName.value : this.ashaName,
      ashaId: data.ashaId.present ? data.ashaId.value : this.ashaId,
      ruralUrban: data.ruralUrban.present
          ? data.ruralUrban.value
          : this.ruralUrban,
      userName: data.userName.present ? data.userName.value : this.userName,
      pwd: data.pwd.present ? data.pwd.value : this.pwd,
      asha_dets_nic_ex1: data.asha_dets_nic_ex1.present
          ? data.asha_dets_nic_ex1.value
          : this.asha_dets_nic_ex1,
      asha_dets_nic_ex2: data.asha_dets_nic_ex2.present
          ? data.asha_dets_nic_ex2.value
          : this.asha_dets_nic_ex2,
      districtMddsCode: data.districtMddsCode.present
          ? data.districtMddsCode.value
          : this.districtMddsCode,
      ANM_ID: data.ANM_ID.present ? data.ANM_ID.value : this.ANM_ID,
      hprId: data.hprId.present ? data.hprId.value : this.hprId,
      gender: data.gender.present ? data.gender.value : this.gender,
      healthSubFacilityMapped: data.healthSubFacilityMapped.present
          ? data.healthSubFacilityMapped.value
          : this.healthSubFacilityMapped,
      totalVillageMapped: data.totalVillageMapped.present
          ? data.totalVillageMapped.value
          : this.totalVillageMapped,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AshaDetsNicData(')
          ..write('stateCode: $stateCode, ')
          ..write('stateName: $stateName, ')
          ..write('districtCode: $districtCode, ')
          ..write('districtName: $districtName, ')
          ..write('healthBlockCode: $healthBlockCode, ')
          ..write('blockName: $blockName, ')
          ..write('healthFacilityType: $healthFacilityType, ')
          ..write('healthFacilityCode: $healthFacilityCode, ')
          ..write('phcName: $phcName, ')
          ..write('healthSubFacilityCode: $healthSubFacilityCode, ')
          ..write('subPhcName: $subPhcName, ')
          ..write('villageCode: $villageCode, ')
          ..write('villageName: $villageName, ')
          ..write('name: $name, ')
          ..write('talukaCode: $talukaCode, ')
          ..write('talukaName: $talukaName, ')
          ..write('contactNo: $contactNo, ')
          ..write('aadharNo: $aadharNo, ')
          ..write('ashaName: $ashaName, ')
          ..write('ashaId: $ashaId, ')
          ..write('ruralUrban: $ruralUrban, ')
          ..write('userName: $userName, ')
          ..write('pwd: $pwd, ')
          ..write('asha_dets_nic_ex1: $asha_dets_nic_ex1, ')
          ..write('asha_dets_nic_ex2: $asha_dets_nic_ex2, ')
          ..write('districtMddsCode: $districtMddsCode, ')
          ..write('ANM_ID: $ANM_ID, ')
          ..write('hprId: $hprId, ')
          ..write('gender: $gender, ')
          ..write('healthSubFacilityMapped: $healthSubFacilityMapped, ')
          ..write('totalVillageMapped: $totalVillageMapped')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    stateCode,
    stateName,
    districtCode,
    districtName,
    healthBlockCode,
    blockName,
    healthFacilityType,
    healthFacilityCode,
    phcName,
    healthSubFacilityCode,
    subPhcName,
    villageCode,
    villageName,
    name,
    talukaCode,
    talukaName,
    contactNo,
    aadharNo,
    ashaName,
    ashaId,
    ruralUrban,
    userName,
    pwd,
    asha_dets_nic_ex1,
    asha_dets_nic_ex2,
    districtMddsCode,
    ANM_ID,
    hprId,
    gender,
    healthSubFacilityMapped,
    totalVillageMapped,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AshaDetsNicData &&
          other.stateCode == this.stateCode &&
          other.stateName == this.stateName &&
          other.districtCode == this.districtCode &&
          other.districtName == this.districtName &&
          other.healthBlockCode == this.healthBlockCode &&
          other.blockName == this.blockName &&
          other.healthFacilityType == this.healthFacilityType &&
          other.healthFacilityCode == this.healthFacilityCode &&
          other.phcName == this.phcName &&
          other.healthSubFacilityCode == this.healthSubFacilityCode &&
          other.subPhcName == this.subPhcName &&
          other.villageCode == this.villageCode &&
          other.villageName == this.villageName &&
          other.name == this.name &&
          other.talukaCode == this.talukaCode &&
          other.talukaName == this.talukaName &&
          other.contactNo == this.contactNo &&
          other.aadharNo == this.aadharNo &&
          other.ashaName == this.ashaName &&
          other.ashaId == this.ashaId &&
          other.ruralUrban == this.ruralUrban &&
          other.userName == this.userName &&
          other.pwd == this.pwd &&
          other.asha_dets_nic_ex1 == this.asha_dets_nic_ex1 &&
          other.asha_dets_nic_ex2 == this.asha_dets_nic_ex2 &&
          other.districtMddsCode == this.districtMddsCode &&
          other.ANM_ID == this.ANM_ID &&
          other.hprId == this.hprId &&
          other.gender == this.gender &&
          other.healthSubFacilityMapped == this.healthSubFacilityMapped &&
          other.totalVillageMapped == this.totalVillageMapped);
}

class AshaDetsNicCompanion extends UpdateCompanion<AshaDetsNicData> {
  final Value<String> stateCode;
  final Value<String> stateName;
  final Value<String> districtCode;
  final Value<String> districtName;
  final Value<String> healthBlockCode;
  final Value<String> blockName;
  final Value<String> healthFacilityType;
  final Value<String> healthFacilityCode;
  final Value<String> phcName;
  final Value<String> healthSubFacilityCode;
  final Value<String> subPhcName;
  final Value<String> villageCode;
  final Value<String> villageName;
  final Value<String> name;
  final Value<String?> talukaCode;
  final Value<String> talukaName;
  final Value<String> contactNo;
  final Value<String> aadharNo;
  final Value<String> ashaName;
  final Value<String> ashaId;
  final Value<String> ruralUrban;
  final Value<String> userName;
  final Value<String> pwd;
  final Value<String> asha_dets_nic_ex1;
  final Value<String> asha_dets_nic_ex2;
  final Value<String> districtMddsCode;
  final Value<String> ANM_ID;
  final Value<String> hprId;
  final Value<String> gender;
  final Value<String> healthSubFacilityMapped;
  final Value<String> totalVillageMapped;
  final Value<int> rowid;
  const AshaDetsNicCompanion({
    this.stateCode = const Value.absent(),
    this.stateName = const Value.absent(),
    this.districtCode = const Value.absent(),
    this.districtName = const Value.absent(),
    this.healthBlockCode = const Value.absent(),
    this.blockName = const Value.absent(),
    this.healthFacilityType = const Value.absent(),
    this.healthFacilityCode = const Value.absent(),
    this.phcName = const Value.absent(),
    this.healthSubFacilityCode = const Value.absent(),
    this.subPhcName = const Value.absent(),
    this.villageCode = const Value.absent(),
    this.villageName = const Value.absent(),
    this.name = const Value.absent(),
    this.talukaCode = const Value.absent(),
    this.talukaName = const Value.absent(),
    this.contactNo = const Value.absent(),
    this.aadharNo = const Value.absent(),
    this.ashaName = const Value.absent(),
    this.ashaId = const Value.absent(),
    this.ruralUrban = const Value.absent(),
    this.userName = const Value.absent(),
    this.pwd = const Value.absent(),
    this.asha_dets_nic_ex1 = const Value.absent(),
    this.asha_dets_nic_ex2 = const Value.absent(),
    this.districtMddsCode = const Value.absent(),
    this.ANM_ID = const Value.absent(),
    this.hprId = const Value.absent(),
    this.gender = const Value.absent(),
    this.healthSubFacilityMapped = const Value.absent(),
    this.totalVillageMapped = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AshaDetsNicCompanion.insert({
    required String stateCode,
    required String stateName,
    required String districtCode,
    required String districtName,
    required String healthBlockCode,
    required String blockName,
    required String healthFacilityType,
    required String healthFacilityCode,
    required String phcName,
    required String healthSubFacilityCode,
    required String subPhcName,
    required String villageCode,
    required String villageName,
    required String name,
    this.talukaCode = const Value.absent(),
    required String talukaName,
    required String contactNo,
    required String aadharNo,
    required String ashaName,
    required String ashaId,
    required String ruralUrban,
    required String userName,
    required String pwd,
    required String asha_dets_nic_ex1,
    required String asha_dets_nic_ex2,
    required String districtMddsCode,
    required String ANM_ID,
    required String hprId,
    required String gender,
    required String healthSubFacilityMapped,
    required String totalVillageMapped,
    this.rowid = const Value.absent(),
  }) : stateCode = Value(stateCode),
       stateName = Value(stateName),
       districtCode = Value(districtCode),
       districtName = Value(districtName),
       healthBlockCode = Value(healthBlockCode),
       blockName = Value(blockName),
       healthFacilityType = Value(healthFacilityType),
       healthFacilityCode = Value(healthFacilityCode),
       phcName = Value(phcName),
       healthSubFacilityCode = Value(healthSubFacilityCode),
       subPhcName = Value(subPhcName),
       villageCode = Value(villageCode),
       villageName = Value(villageName),
       name = Value(name),
       talukaName = Value(talukaName),
       contactNo = Value(contactNo),
       aadharNo = Value(aadharNo),
       ashaName = Value(ashaName),
       ashaId = Value(ashaId),
       ruralUrban = Value(ruralUrban),
       userName = Value(userName),
       pwd = Value(pwd),
       asha_dets_nic_ex1 = Value(asha_dets_nic_ex1),
       asha_dets_nic_ex2 = Value(asha_dets_nic_ex2),
       districtMddsCode = Value(districtMddsCode),
       ANM_ID = Value(ANM_ID),
       hprId = Value(hprId),
       gender = Value(gender),
       healthSubFacilityMapped = Value(healthSubFacilityMapped),
       totalVillageMapped = Value(totalVillageMapped);
  static Insertable<AshaDetsNicData> custom({
    Expression<String>? stateCode,
    Expression<String>? stateName,
    Expression<String>? districtCode,
    Expression<String>? districtName,
    Expression<String>? healthBlockCode,
    Expression<String>? blockName,
    Expression<String>? healthFacilityType,
    Expression<String>? healthFacilityCode,
    Expression<String>? phcName,
    Expression<String>? healthSubFacilityCode,
    Expression<String>? subPhcName,
    Expression<String>? villageCode,
    Expression<String>? villageName,
    Expression<String>? name,
    Expression<String>? talukaCode,
    Expression<String>? talukaName,
    Expression<String>? contactNo,
    Expression<String>? aadharNo,
    Expression<String>? ashaName,
    Expression<String>? ashaId,
    Expression<String>? ruralUrban,
    Expression<String>? userName,
    Expression<String>? pwd,
    Expression<String>? asha_dets_nic_ex1,
    Expression<String>? asha_dets_nic_ex2,
    Expression<String>? districtMddsCode,
    Expression<String>? ANM_ID,
    Expression<String>? hprId,
    Expression<String>? gender,
    Expression<String>? healthSubFacilityMapped,
    Expression<String>? totalVillageMapped,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (stateCode != null) 'State_Code': stateCode,
      if (stateName != null) 'StateName': stateName,
      if (districtCode != null) 'District_Code': districtCode,
      if (districtName != null) 'Dist_Name': districtName,
      if (healthBlockCode != null) 'HealthBlock_Code': healthBlockCode,
      if (blockName != null) 'Block_Name': blockName,
      if (healthFacilityType != null) 'HealthFacility_Type': healthFacilityType,
      if (healthFacilityCode != null) 'HealthFacilityCode': healthFacilityCode,
      if (phcName != null) 'Phc_Name': phcName,
      if (healthSubFacilityCode != null)
        'HealthSubFacility_Code': healthSubFacilityCode,
      if (subPhcName != null) 'SubPhc_Name': subPhcName,
      if (villageCode != null) 'Village_Code': villageCode,
      if (villageName != null) 'Village_Name': villageName,
      if (name != null) 'Name': name,
      if (talukaCode != null) 'Taluka_code': talukaCode,
      if (talukaName != null) 'Taluka_Name': talukaName,
      if (contactNo != null) 'Contact_no': contactNo,
      if (aadharNo != null) 'Aadhar_no': aadharNo,
      if (ashaName != null) 'Asha_name': ashaName,
      if (ashaId != null) 'asha_id': ashaId,
      if (ruralUrban != null) 'Rural_Urban': ruralUrban,
      if (userName != null) 'user_name': userName,
      if (pwd != null) 'pwd': pwd,
      if (asha_dets_nic_ex1 != null) 'asha_dets_nic_ex1': asha_dets_nic_ex1,
      if (asha_dets_nic_ex2 != null) 'asha_dets_nic_ex2': asha_dets_nic_ex2,
      if (districtMddsCode != null) 'District_MDDSCode': districtMddsCode,
      if (ANM_ID != null) 'ANM_ID': ANM_ID,
      if (hprId != null) 'HPR_ID': hprId,
      if (gender != null) 'Gender': gender,
      if (healthSubFacilityMapped != null)
        'HealthSubFacilityMapped': healthSubFacilityMapped,
      if (totalVillageMapped != null) 'TotalVillageMapped': totalVillageMapped,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AshaDetsNicCompanion copyWith({
    Value<String>? stateCode,
    Value<String>? stateName,
    Value<String>? districtCode,
    Value<String>? districtName,
    Value<String>? healthBlockCode,
    Value<String>? blockName,
    Value<String>? healthFacilityType,
    Value<String>? healthFacilityCode,
    Value<String>? phcName,
    Value<String>? healthSubFacilityCode,
    Value<String>? subPhcName,
    Value<String>? villageCode,
    Value<String>? villageName,
    Value<String>? name,
    Value<String?>? talukaCode,
    Value<String>? talukaName,
    Value<String>? contactNo,
    Value<String>? aadharNo,
    Value<String>? ashaName,
    Value<String>? ashaId,
    Value<String>? ruralUrban,
    Value<String>? userName,
    Value<String>? pwd,
    Value<String>? asha_dets_nic_ex1,
    Value<String>? asha_dets_nic_ex2,
    Value<String>? districtMddsCode,
    Value<String>? ANM_ID,
    Value<String>? hprId,
    Value<String>? gender,
    Value<String>? healthSubFacilityMapped,
    Value<String>? totalVillageMapped,
    Value<int>? rowid,
  }) {
    return AshaDetsNicCompanion(
      stateCode: stateCode ?? this.stateCode,
      stateName: stateName ?? this.stateName,
      districtCode: districtCode ?? this.districtCode,
      districtName: districtName ?? this.districtName,
      healthBlockCode: healthBlockCode ?? this.healthBlockCode,
      blockName: blockName ?? this.blockName,
      healthFacilityType: healthFacilityType ?? this.healthFacilityType,
      healthFacilityCode: healthFacilityCode ?? this.healthFacilityCode,
      phcName: phcName ?? this.phcName,
      healthSubFacilityCode:
          healthSubFacilityCode ?? this.healthSubFacilityCode,
      subPhcName: subPhcName ?? this.subPhcName,
      villageCode: villageCode ?? this.villageCode,
      villageName: villageName ?? this.villageName,
      name: name ?? this.name,
      talukaCode: talukaCode ?? this.talukaCode,
      talukaName: talukaName ?? this.talukaName,
      contactNo: contactNo ?? this.contactNo,
      aadharNo: aadharNo ?? this.aadharNo,
      ashaName: ashaName ?? this.ashaName,
      ashaId: ashaId ?? this.ashaId,
      ruralUrban: ruralUrban ?? this.ruralUrban,
      userName: userName ?? this.userName,
      pwd: pwd ?? this.pwd,
      asha_dets_nic_ex1: asha_dets_nic_ex1 ?? this.asha_dets_nic_ex1,
      asha_dets_nic_ex2: asha_dets_nic_ex2 ?? this.asha_dets_nic_ex2,
      districtMddsCode: districtMddsCode ?? this.districtMddsCode,
      ANM_ID: ANM_ID ?? this.ANM_ID,
      hprId: hprId ?? this.hprId,
      gender: gender ?? this.gender,
      healthSubFacilityMapped:
          healthSubFacilityMapped ?? this.healthSubFacilityMapped,
      totalVillageMapped: totalVillageMapped ?? this.totalVillageMapped,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (stateCode.present) {
      map['State_Code'] = Variable<String>(stateCode.value);
    }
    if (stateName.present) {
      map['StateName'] = Variable<String>(stateName.value);
    }
    if (districtCode.present) {
      map['District_Code'] = Variable<String>(districtCode.value);
    }
    if (districtName.present) {
      map['Dist_Name'] = Variable<String>(districtName.value);
    }
    if (healthBlockCode.present) {
      map['HealthBlock_Code'] = Variable<String>(healthBlockCode.value);
    }
    if (blockName.present) {
      map['Block_Name'] = Variable<String>(blockName.value);
    }
    if (healthFacilityType.present) {
      map['HealthFacility_Type'] = Variable<String>(healthFacilityType.value);
    }
    if (healthFacilityCode.present) {
      map['HealthFacilityCode'] = Variable<String>(healthFacilityCode.value);
    }
    if (phcName.present) {
      map['Phc_Name'] = Variable<String>(phcName.value);
    }
    if (healthSubFacilityCode.present) {
      map['HealthSubFacility_Code'] = Variable<String>(
        healthSubFacilityCode.value,
      );
    }
    if (subPhcName.present) {
      map['SubPhc_Name'] = Variable<String>(subPhcName.value);
    }
    if (villageCode.present) {
      map['Village_Code'] = Variable<String>(villageCode.value);
    }
    if (villageName.present) {
      map['Village_Name'] = Variable<String>(villageName.value);
    }
    if (name.present) {
      map['Name'] = Variable<String>(name.value);
    }
    if (talukaCode.present) {
      map['Taluka_code'] = Variable<String>(talukaCode.value);
    }
    if (talukaName.present) {
      map['Taluka_Name'] = Variable<String>(talukaName.value);
    }
    if (contactNo.present) {
      map['Contact_no'] = Variable<String>(contactNo.value);
    }
    if (aadharNo.present) {
      map['Aadhar_no'] = Variable<String>(aadharNo.value);
    }
    if (ashaName.present) {
      map['Asha_name'] = Variable<String>(ashaName.value);
    }
    if (ashaId.present) {
      map['asha_id'] = Variable<String>(ashaId.value);
    }
    if (ruralUrban.present) {
      map['Rural_Urban'] = Variable<String>(ruralUrban.value);
    }
    if (userName.present) {
      map['user_name'] = Variable<String>(userName.value);
    }
    if (pwd.present) {
      map['pwd'] = Variable<String>(pwd.value);
    }
    if (asha_dets_nic_ex1.present) {
      map['asha_dets_nic_ex1'] = Variable<String>(asha_dets_nic_ex1.value);
    }
    if (asha_dets_nic_ex2.present) {
      map['asha_dets_nic_ex2'] = Variable<String>(asha_dets_nic_ex2.value);
    }
    if (districtMddsCode.present) {
      map['District_MDDSCode'] = Variable<String>(districtMddsCode.value);
    }
    if (ANM_ID.present) {
      map['ANM_ID'] = Variable<String>(ANM_ID.value);
    }
    if (hprId.present) {
      map['HPR_ID'] = Variable<String>(hprId.value);
    }
    if (gender.present) {
      map['Gender'] = Variable<String>(gender.value);
    }
    if (healthSubFacilityMapped.present) {
      map['HealthSubFacilityMapped'] = Variable<String>(
        healthSubFacilityMapped.value,
      );
    }
    if (totalVillageMapped.present) {
      map['TotalVillageMapped'] = Variable<String>(totalVillageMapped.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AshaDetsNicCompanion(')
          ..write('stateCode: $stateCode, ')
          ..write('stateName: $stateName, ')
          ..write('districtCode: $districtCode, ')
          ..write('districtName: $districtName, ')
          ..write('healthBlockCode: $healthBlockCode, ')
          ..write('blockName: $blockName, ')
          ..write('healthFacilityType: $healthFacilityType, ')
          ..write('healthFacilityCode: $healthFacilityCode, ')
          ..write('phcName: $phcName, ')
          ..write('healthSubFacilityCode: $healthSubFacilityCode, ')
          ..write('subPhcName: $subPhcName, ')
          ..write('villageCode: $villageCode, ')
          ..write('villageName: $villageName, ')
          ..write('name: $name, ')
          ..write('talukaCode: $talukaCode, ')
          ..write('talukaName: $talukaName, ')
          ..write('contactNo: $contactNo, ')
          ..write('aadharNo: $aadharNo, ')
          ..write('ashaName: $ashaName, ')
          ..write('ashaId: $ashaId, ')
          ..write('ruralUrban: $ruralUrban, ')
          ..write('userName: $userName, ')
          ..write('pwd: $pwd, ')
          ..write('asha_dets_nic_ex1: $asha_dets_nic_ex1, ')
          ..write('asha_dets_nic_ex2: $asha_dets_nic_ex2, ')
          ..write('districtMddsCode: $districtMddsCode, ')
          ..write('ANM_ID: $ANM_ID, ')
          ..write('hprId: $hprId, ')
          ..write('gender: $gender, ')
          ..write('healthSubFacilityMapped: $healthSubFacilityMapped, ')
          ..write('totalVillageMapped: $totalVillageMapped, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VillageDetsTable extends VillageDets
    with TableInfo<$VillageDetsTable, VillageDet> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VillageDetsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _villageCodeMeta = const VerificationMeta(
    'villageCode',
  );
  @override
  late final GeneratedColumn<String> villageCode = GeneratedColumn<String>(
    'village_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _villageNameMeta = const VerificationMeta(
    'villageName',
  );
  @override
  late final GeneratedColumn<String> villageName = GeneratedColumn<String>(
    'village_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _subCenterCodeMeta = const VerificationMeta(
    'subCenterCode',
  );
  @override
  late final GeneratedColumn<String> subCenterCode = GeneratedColumn<String>(
    'sub_center_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _vilagePopulationMeta = const VerificationMeta(
    'vilagePopulation',
  );
  @override
  late final GeneratedColumn<String> vilagePopulation = GeneratedColumn<String>(
    'vilage_population',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _eligibleCoupleMeta = const VerificationMeta(
    'eligibleCouple',
  );
  @override
  late final GeneratedColumn<int> eligibleCouple = GeneratedColumn<int>(
    'eligible_couple',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _estimatedPwMeta = const VerificationMeta(
    'estimatedPw',
  );
  @override
  late final GeneratedColumn<int> estimatedPw = GeneratedColumn<int>(
    'estimated_pw',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _estimatedInfantMeta = const VerificationMeta(
    'estimatedInfant',
  );
  @override
  late final GeneratedColumn<int> estimatedInfant = GeneratedColumn<int>(
    'estimated_infant',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pchLandlineMeta = const VerificationMeta(
    'pchLandline',
  );
  @override
  late final GeneratedColumn<String> pchLandline = GeneratedColumn<String>(
    'pch_landline',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _phcMobMeta = const VerificationMeta('phcMob');
  @override
  late final GeneratedColumn<String> phcMob = GeneratedColumn<String>(
    'phc_mob',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fruNameMeta = const VerificationMeta(
    'fruName',
  );
  @override
  late final GeneratedColumn<String> fruName = GeneratedColumn<String>(
    'fru_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fruLandlineMeta = const VerificationMeta(
    'fruLandline',
  );
  @override
  late final GeneratedColumn<String> fruLandline = GeneratedColumn<String>(
    'fru_landline',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fruMobMeta = const VerificationMeta('fruMob');
  @override
  late final GeneratedColumn<String> fruMob = GeneratedColumn<String>(
    'fru_mob',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _transportMobMeta = const VerificationMeta(
    'transportMob',
  );
  @override
  late final GeneratedColumn<String> transportMob = GeneratedColumn<String>(
    'transport_mob',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _transportLandlineMeta = const VerificationMeta(
    'transportLandline',
  );
  @override
  late final GeneratedColumn<String> transportLandline =
      GeneratedColumn<String>(
        'transport_landline',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdOnMeta = const VerificationMeta(
    'createdOn',
  );
  @override
  late final GeneratedColumn<String> createdOn = GeneratedColumn<String>(
    'created_on',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedByMeta = const VerificationMeta(
    'updatedBy',
  );
  @override
  late final GeneratedColumn<String> updatedBy = GeneratedColumn<String>(
    'updated_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedOnMeta = const VerificationMeta(
    'updatedOn',
  );
  @override
  late final GeneratedColumn<String> updatedOn = GeneratedColumn<String>(
    'updated_on',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _phcNameMeta = const VerificationMeta(
    'phcName',
  );
  @override
  late final GeneratedColumn<String> phcName = GeneratedColumn<String>(
    'phc_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _phcAddressMeta = const VerificationMeta(
    'phcAddress',
  );
  @override
  late final GeneratedColumn<String> phcAddress = GeneratedColumn<String>(
    'phc_address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fruAddressMeta = const VerificationMeta(
    'fruAddress',
  );
  @override
  late final GeneratedColumn<String> fruAddress = GeneratedColumn<String>(
    'fru_address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _anmcountMeta = const VerificationMeta(
    'anmcount',
  );
  @override
  late final GeneratedColumn<int> anmcount = GeneratedColumn<int>(
    'anmcount',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ashacountMeta = const VerificationMeta(
    'ashacount',
  );
  @override
  late final GeneratedColumn<int> ashacount = GeneratedColumn<int>(
    'ashacount',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _awwcountMeta = const VerificationMeta(
    'awwcount',
  );
  @override
  late final GeneratedColumn<int> awwcount = GeneratedColumn<int>(
    'awwcount',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _mpwcountMeta = const VerificationMeta(
    'mpwcount',
  );
  @override
  late final GeneratedColumn<int> mpwcount = GeneratedColumn<int>(
    'mpwcount',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _add1Meta = const VerificationMeta('add1');
  @override
  late final GeneratedColumn<String> add1 = GeneratedColumn<String>(
    'add1',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _add2Meta = const VerificationMeta('add2');
  @override
  late final GeneratedColumn<String> add2 = GeneratedColumn<String>(
    'add2',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _villageEx1Meta = const VerificationMeta(
    'villageEx1',
  );
  @override
  late final GeneratedColumn<String> villageEx1 = GeneratedColumn<String>(
    'village_ex1',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ecCountMeta = const VerificationMeta(
    'ecCount',
  );
  @override
  late final GeneratedColumn<int> ecCount = GeneratedColumn<int>(
    'ec_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _ecTrackingCountMeta = const VerificationMeta(
    'ecTrackingCount',
  );
  @override
  late final GeneratedColumn<int> ecTrackingCount = GeneratedColumn<int>(
    'ec_tracking_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _pwCountMeta = const VerificationMeta(
    'pwCount',
  );
  @override
  late final GeneratedColumn<int> pwCount = GeneratedColumn<int>(
    'pw_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _pwMedicalCountMeta = const VerificationMeta(
    'pwMedicalCount',
  );
  @override
  late final GeneratedColumn<int> pwMedicalCount = GeneratedColumn<int>(
    'pw_medical_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _ancCountMeta = const VerificationMeta(
    'ancCount',
  );
  @override
  late final GeneratedColumn<int> ancCount = GeneratedColumn<int>(
    'anc_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _deliveryCountMeta = const VerificationMeta(
    'deliveryCount',
  );
  @override
  late final GeneratedColumn<int> deliveryCount = GeneratedColumn<int>(
    'delivery_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _pncCountMeta = const VerificationMeta(
    'pncCount',
  );
  @override
  late final GeneratedColumn<int> pncCount = GeneratedColumn<int>(
    'pnc_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _infantCountMeta = const VerificationMeta(
    'infantCount',
  );
  @override
  late final GeneratedColumn<int> infantCount = GeneratedColumn<int>(
    'infant_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _infantPncCountMeta = const VerificationMeta(
    'infantPncCount',
  );
  @override
  late final GeneratedColumn<int> infantPncCount = GeneratedColumn<int>(
    'infant_pnc_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _childRegistrationCountMeta =
      const VerificationMeta('childRegistrationCount');
  @override
  late final GeneratedColumn<int> childRegistrationCount = GeneratedColumn<int>(
    'child_registration_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _vaccinationCountMeta = const VerificationMeta(
    'vaccinationCount',
  );
  @override
  late final GeneratedColumn<int> vaccinationCount = GeneratedColumn<int>(
    'vaccination_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _childMedicalCountMeta = const VerificationMeta(
    'childMedicalCount',
  );
  @override
  late final GeneratedColumn<int> childMedicalCount = GeneratedColumn<int>(
    'child_medical_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _ecCountDownloadStatusMeta =
      const VerificationMeta('ecCountDownloadStatus');
  @override
  late final GeneratedColumn<int> ecCountDownloadStatus = GeneratedColumn<int>(
    'ec_count_download_status',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _ecTrackingCountDownloadStatusMeta =
      const VerificationMeta('ecTrackingCountDownloadStatus');
  @override
  late final GeneratedColumn<int> ecTrackingCountDownloadStatus =
      GeneratedColumn<int>(
        'ec_tracking_count_download_status',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(0),
      );
  static const VerificationMeta _pwCountDownloadStatusMeta =
      const VerificationMeta('pwCountDownloadStatus');
  @override
  late final GeneratedColumn<int> pwCountDownloadStatus = GeneratedColumn<int>(
    'pw_count_download_status',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _pwMedicalCountDownloadStatusMeta =
      const VerificationMeta('pwMedicalCountDownloadStatus');
  @override
  late final GeneratedColumn<int> pwMedicalCountDownloadStatus =
      GeneratedColumn<int>(
        'pw_medical_count_download_status',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(0),
      );
  static const VerificationMeta _ancCountDownloadStatusMeta =
      const VerificationMeta('ancCountDownloadStatus');
  @override
  late final GeneratedColumn<int> ancCountDownloadStatus = GeneratedColumn<int>(
    'anc_count_download_status',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _deliveryCountDownloadStatusMeta =
      const VerificationMeta('deliveryCountDownloadStatus');
  @override
  late final GeneratedColumn<int> deliveryCountDownloadStatus =
      GeneratedColumn<int>(
        'delivery_count_download_status',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(0),
      );
  static const VerificationMeta _pncCountDownloadStatusMeta =
      const VerificationMeta('pncCountDownloadStatus');
  @override
  late final GeneratedColumn<int> pncCountDownloadStatus = GeneratedColumn<int>(
    'pnc_count_download_status',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _infantCountDownloadStatusMeta =
      const VerificationMeta('infantCountDownloadStatus');
  @override
  late final GeneratedColumn<int> infantCountDownloadStatus =
      GeneratedColumn<int>(
        'infant_count_download_status',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(0),
      );
  static const VerificationMeta _infantPncCountDownloadStatusMeta =
      const VerificationMeta('infantPncCountDownloadStatus');
  @override
  late final GeneratedColumn<int> infantPncCountDownloadStatus =
      GeneratedColumn<int>(
        'infant_pnc_count_download_status',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(0),
      );
  static const VerificationMeta _childRegCountDownloadStatusMeta =
      const VerificationMeta('childRegCountDownloadStatus');
  @override
  late final GeneratedColumn<int> childRegCountDownloadStatus =
      GeneratedColumn<int>(
        'child_reg_count_download_status',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(0),
      );
  static const VerificationMeta _vaccinationCountDownloadStatusMeta =
      const VerificationMeta('vaccinationCountDownloadStatus');
  @override
  late final GeneratedColumn<int> vaccinationCountDownloadStatus =
      GeneratedColumn<int>(
        'vaccination_count_download_status',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(0),
      );
  static const VerificationMeta _childMedicalCountDownloadStatusMeta =
      const VerificationMeta('childMedicalCountDownloadStatus');
  @override
  late final GeneratedColumn<int> childMedicalCountDownloadStatus =
      GeneratedColumn<int>(
        'child_medical_count_download_status',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(0),
      );
  static const VerificationMeta _fullDownloadStatusMeta =
      const VerificationMeta('fullDownloadStatus');
  @override
  late final GeneratedColumn<int> fullDownloadStatus = GeneratedColumn<int>(
    'full_download_status',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _subCenterNameMeta = const VerificationMeta(
    'subCenterName',
  );
  @override
  late final GeneratedColumn<String> subCenterName = GeneratedColumn<String>(
    'sub_center_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _facilityNameMeta = const VerificationMeta(
    'facilityName',
  );
  @override
  late final GeneratedColumn<String> facilityName = GeneratedColumn<String>(
    'Facility_Name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _healthFacilityCodeMeta =
      const VerificationMeta('healthFacilityCode');
  @override
  late final GeneratedColumn<String> healthFacilityCode =
      GeneratedColumn<String>(
        'HealthFacilty_Code',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _talukaCodeMeta = const VerificationMeta(
    'talukaCode',
  );
  @override
  late final GeneratedColumn<String> talukaCode = GeneratedColumn<String>(
    'Taluka_Code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _talukaNameMeta = const VerificationMeta(
    'talukaName',
  );
  @override
  late final GeneratedColumn<String> talukaName = GeneratedColumn<String>(
    'Taluka_Name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _blockCodeMeta = const VerificationMeta(
    'blockCode',
  );
  @override
  late final GeneratedColumn<String> blockCode = GeneratedColumn<String>(
    'BLOCK_CODE',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _blockNameMeta = const VerificationMeta(
    'blockName',
  );
  @override
  late final GeneratedColumn<String> blockName = GeneratedColumn<String>(
    'Block_NAME',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _districtCodeMeta = const VerificationMeta(
    'districtCode',
  );
  @override
  late final GeneratedColumn<String> districtCode = GeneratedColumn<String>(
    'DISTRICT_CODE',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _districtNameMeta = const VerificationMeta(
    'districtName',
  );
  @override
  late final GeneratedColumn<String> districtName = GeneratedColumn<String>(
    'DISTRICT_NAME',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _abhaCountDownloadStatusMeta =
      const VerificationMeta('abhaCountDownloadStatus');
  @override
  late final GeneratedColumn<int> abhaCountDownloadStatus =
      GeneratedColumn<int>(
        'abha_count_download_status',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(0),
      );
  static const VerificationMeta _stateCodeMeta = const VerificationMeta(
    'stateCode',
  );
  @override
  late final GeneratedColumn<String> stateCode = GeneratedColumn<String>(
    'StateCode',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _healthFacilityTypeMeta =
      const VerificationMeta('healthFacilityType');
  @override
  late final GeneratedColumn<String> healthFacilityType =
      GeneratedColumn<String>(
        'HealthFacilityType',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    villageCode,
    villageName,
    subCenterCode,
    vilagePopulation,
    eligibleCouple,
    estimatedPw,
    estimatedInfant,
    pchLandline,
    phcMob,
    fruName,
    fruLandline,
    fruMob,
    transportMob,
    transportLandline,
    createdBy,
    createdOn,
    updatedBy,
    updatedOn,
    phcName,
    phcAddress,
    fruAddress,
    anmcount,
    ashacount,
    awwcount,
    mpwcount,
    add1,
    add2,
    villageEx1,
    ecCount,
    ecTrackingCount,
    pwCount,
    pwMedicalCount,
    ancCount,
    deliveryCount,
    pncCount,
    infantCount,
    infantPncCount,
    childRegistrationCount,
    vaccinationCount,
    childMedicalCount,
    ecCountDownloadStatus,
    ecTrackingCountDownloadStatus,
    pwCountDownloadStatus,
    pwMedicalCountDownloadStatus,
    ancCountDownloadStatus,
    deliveryCountDownloadStatus,
    pncCountDownloadStatus,
    infantCountDownloadStatus,
    infantPncCountDownloadStatus,
    childRegCountDownloadStatus,
    vaccinationCountDownloadStatus,
    childMedicalCountDownloadStatus,
    fullDownloadStatus,
    subCenterName,
    facilityName,
    healthFacilityCode,
    talukaCode,
    talukaName,
    blockCode,
    blockName,
    districtCode,
    districtName,
    abhaCountDownloadStatus,
    stateCode,
    healthFacilityType,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'village_dets';
  @override
  VerificationContext validateIntegrity(
    Insertable<VillageDet> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('village_code')) {
      context.handle(
        _villageCodeMeta,
        villageCode.isAcceptableOrUnknown(
          data['village_code']!,
          _villageCodeMeta,
        ),
      );
    }
    if (data.containsKey('village_name')) {
      context.handle(
        _villageNameMeta,
        villageName.isAcceptableOrUnknown(
          data['village_name']!,
          _villageNameMeta,
        ),
      );
    }
    if (data.containsKey('sub_center_code')) {
      context.handle(
        _subCenterCodeMeta,
        subCenterCode.isAcceptableOrUnknown(
          data['sub_center_code']!,
          _subCenterCodeMeta,
        ),
      );
    }
    if (data.containsKey('vilage_population')) {
      context.handle(
        _vilagePopulationMeta,
        vilagePopulation.isAcceptableOrUnknown(
          data['vilage_population']!,
          _vilagePopulationMeta,
        ),
      );
    }
    if (data.containsKey('eligible_couple')) {
      context.handle(
        _eligibleCoupleMeta,
        eligibleCouple.isAcceptableOrUnknown(
          data['eligible_couple']!,
          _eligibleCoupleMeta,
        ),
      );
    }
    if (data.containsKey('estimated_pw')) {
      context.handle(
        _estimatedPwMeta,
        estimatedPw.isAcceptableOrUnknown(
          data['estimated_pw']!,
          _estimatedPwMeta,
        ),
      );
    }
    if (data.containsKey('estimated_infant')) {
      context.handle(
        _estimatedInfantMeta,
        estimatedInfant.isAcceptableOrUnknown(
          data['estimated_infant']!,
          _estimatedInfantMeta,
        ),
      );
    }
    if (data.containsKey('pch_landline')) {
      context.handle(
        _pchLandlineMeta,
        pchLandline.isAcceptableOrUnknown(
          data['pch_landline']!,
          _pchLandlineMeta,
        ),
      );
    }
    if (data.containsKey('phc_mob')) {
      context.handle(
        _phcMobMeta,
        phcMob.isAcceptableOrUnknown(data['phc_mob']!, _phcMobMeta),
      );
    }
    if (data.containsKey('fru_name')) {
      context.handle(
        _fruNameMeta,
        fruName.isAcceptableOrUnknown(data['fru_name']!, _fruNameMeta),
      );
    }
    if (data.containsKey('fru_landline')) {
      context.handle(
        _fruLandlineMeta,
        fruLandline.isAcceptableOrUnknown(
          data['fru_landline']!,
          _fruLandlineMeta,
        ),
      );
    }
    if (data.containsKey('fru_mob')) {
      context.handle(
        _fruMobMeta,
        fruMob.isAcceptableOrUnknown(data['fru_mob']!, _fruMobMeta),
      );
    }
    if (data.containsKey('transport_mob')) {
      context.handle(
        _transportMobMeta,
        transportMob.isAcceptableOrUnknown(
          data['transport_mob']!,
          _transportMobMeta,
        ),
      );
    }
    if (data.containsKey('transport_landline')) {
      context.handle(
        _transportLandlineMeta,
        transportLandline.isAcceptableOrUnknown(
          data['transport_landline']!,
          _transportLandlineMeta,
        ),
      );
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('created_on')) {
      context.handle(
        _createdOnMeta,
        createdOn.isAcceptableOrUnknown(data['created_on']!, _createdOnMeta),
      );
    }
    if (data.containsKey('updated_by')) {
      context.handle(
        _updatedByMeta,
        updatedBy.isAcceptableOrUnknown(data['updated_by']!, _updatedByMeta),
      );
    }
    if (data.containsKey('updated_on')) {
      context.handle(
        _updatedOnMeta,
        updatedOn.isAcceptableOrUnknown(data['updated_on']!, _updatedOnMeta),
      );
    }
    if (data.containsKey('phc_name')) {
      context.handle(
        _phcNameMeta,
        phcName.isAcceptableOrUnknown(data['phc_name']!, _phcNameMeta),
      );
    }
    if (data.containsKey('phc_address')) {
      context.handle(
        _phcAddressMeta,
        phcAddress.isAcceptableOrUnknown(data['phc_address']!, _phcAddressMeta),
      );
    }
    if (data.containsKey('fru_address')) {
      context.handle(
        _fruAddressMeta,
        fruAddress.isAcceptableOrUnknown(data['fru_address']!, _fruAddressMeta),
      );
    }
    if (data.containsKey('anmcount')) {
      context.handle(
        _anmcountMeta,
        anmcount.isAcceptableOrUnknown(data['anmcount']!, _anmcountMeta),
      );
    }
    if (data.containsKey('ashacount')) {
      context.handle(
        _ashacountMeta,
        ashacount.isAcceptableOrUnknown(data['ashacount']!, _ashacountMeta),
      );
    }
    if (data.containsKey('awwcount')) {
      context.handle(
        _awwcountMeta,
        awwcount.isAcceptableOrUnknown(data['awwcount']!, _awwcountMeta),
      );
    }
    if (data.containsKey('mpwcount')) {
      context.handle(
        _mpwcountMeta,
        mpwcount.isAcceptableOrUnknown(data['mpwcount']!, _mpwcountMeta),
      );
    }
    if (data.containsKey('add1')) {
      context.handle(
        _add1Meta,
        add1.isAcceptableOrUnknown(data['add1']!, _add1Meta),
      );
    }
    if (data.containsKey('add2')) {
      context.handle(
        _add2Meta,
        add2.isAcceptableOrUnknown(data['add2']!, _add2Meta),
      );
    }
    if (data.containsKey('village_ex1')) {
      context.handle(
        _villageEx1Meta,
        villageEx1.isAcceptableOrUnknown(data['village_ex1']!, _villageEx1Meta),
      );
    }
    if (data.containsKey('ec_count')) {
      context.handle(
        _ecCountMeta,
        ecCount.isAcceptableOrUnknown(data['ec_count']!, _ecCountMeta),
      );
    }
    if (data.containsKey('ec_tracking_count')) {
      context.handle(
        _ecTrackingCountMeta,
        ecTrackingCount.isAcceptableOrUnknown(
          data['ec_tracking_count']!,
          _ecTrackingCountMeta,
        ),
      );
    }
    if (data.containsKey('pw_count')) {
      context.handle(
        _pwCountMeta,
        pwCount.isAcceptableOrUnknown(data['pw_count']!, _pwCountMeta),
      );
    }
    if (data.containsKey('pw_medical_count')) {
      context.handle(
        _pwMedicalCountMeta,
        pwMedicalCount.isAcceptableOrUnknown(
          data['pw_medical_count']!,
          _pwMedicalCountMeta,
        ),
      );
    }
    if (data.containsKey('anc_count')) {
      context.handle(
        _ancCountMeta,
        ancCount.isAcceptableOrUnknown(data['anc_count']!, _ancCountMeta),
      );
    }
    if (data.containsKey('delivery_count')) {
      context.handle(
        _deliveryCountMeta,
        deliveryCount.isAcceptableOrUnknown(
          data['delivery_count']!,
          _deliveryCountMeta,
        ),
      );
    }
    if (data.containsKey('pnc_count')) {
      context.handle(
        _pncCountMeta,
        pncCount.isAcceptableOrUnknown(data['pnc_count']!, _pncCountMeta),
      );
    }
    if (data.containsKey('infant_count')) {
      context.handle(
        _infantCountMeta,
        infantCount.isAcceptableOrUnknown(
          data['infant_count']!,
          _infantCountMeta,
        ),
      );
    }
    if (data.containsKey('infant_pnc_count')) {
      context.handle(
        _infantPncCountMeta,
        infantPncCount.isAcceptableOrUnknown(
          data['infant_pnc_count']!,
          _infantPncCountMeta,
        ),
      );
    }
    if (data.containsKey('child_registration_count')) {
      context.handle(
        _childRegistrationCountMeta,
        childRegistrationCount.isAcceptableOrUnknown(
          data['child_registration_count']!,
          _childRegistrationCountMeta,
        ),
      );
    }
    if (data.containsKey('vaccination_count')) {
      context.handle(
        _vaccinationCountMeta,
        vaccinationCount.isAcceptableOrUnknown(
          data['vaccination_count']!,
          _vaccinationCountMeta,
        ),
      );
    }
    if (data.containsKey('child_medical_count')) {
      context.handle(
        _childMedicalCountMeta,
        childMedicalCount.isAcceptableOrUnknown(
          data['child_medical_count']!,
          _childMedicalCountMeta,
        ),
      );
    }
    if (data.containsKey('ec_count_download_status')) {
      context.handle(
        _ecCountDownloadStatusMeta,
        ecCountDownloadStatus.isAcceptableOrUnknown(
          data['ec_count_download_status']!,
          _ecCountDownloadStatusMeta,
        ),
      );
    }
    if (data.containsKey('ec_tracking_count_download_status')) {
      context.handle(
        _ecTrackingCountDownloadStatusMeta,
        ecTrackingCountDownloadStatus.isAcceptableOrUnknown(
          data['ec_tracking_count_download_status']!,
          _ecTrackingCountDownloadStatusMeta,
        ),
      );
    }
    if (data.containsKey('pw_count_download_status')) {
      context.handle(
        _pwCountDownloadStatusMeta,
        pwCountDownloadStatus.isAcceptableOrUnknown(
          data['pw_count_download_status']!,
          _pwCountDownloadStatusMeta,
        ),
      );
    }
    if (data.containsKey('pw_medical_count_download_status')) {
      context.handle(
        _pwMedicalCountDownloadStatusMeta,
        pwMedicalCountDownloadStatus.isAcceptableOrUnknown(
          data['pw_medical_count_download_status']!,
          _pwMedicalCountDownloadStatusMeta,
        ),
      );
    }
    if (data.containsKey('anc_count_download_status')) {
      context.handle(
        _ancCountDownloadStatusMeta,
        ancCountDownloadStatus.isAcceptableOrUnknown(
          data['anc_count_download_status']!,
          _ancCountDownloadStatusMeta,
        ),
      );
    }
    if (data.containsKey('delivery_count_download_status')) {
      context.handle(
        _deliveryCountDownloadStatusMeta,
        deliveryCountDownloadStatus.isAcceptableOrUnknown(
          data['delivery_count_download_status']!,
          _deliveryCountDownloadStatusMeta,
        ),
      );
    }
    if (data.containsKey('pnc_count_download_status')) {
      context.handle(
        _pncCountDownloadStatusMeta,
        pncCountDownloadStatus.isAcceptableOrUnknown(
          data['pnc_count_download_status']!,
          _pncCountDownloadStatusMeta,
        ),
      );
    }
    if (data.containsKey('infant_count_download_status')) {
      context.handle(
        _infantCountDownloadStatusMeta,
        infantCountDownloadStatus.isAcceptableOrUnknown(
          data['infant_count_download_status']!,
          _infantCountDownloadStatusMeta,
        ),
      );
    }
    if (data.containsKey('infant_pnc_count_download_status')) {
      context.handle(
        _infantPncCountDownloadStatusMeta,
        infantPncCountDownloadStatus.isAcceptableOrUnknown(
          data['infant_pnc_count_download_status']!,
          _infantPncCountDownloadStatusMeta,
        ),
      );
    }
    if (data.containsKey('child_reg_count_download_status')) {
      context.handle(
        _childRegCountDownloadStatusMeta,
        childRegCountDownloadStatus.isAcceptableOrUnknown(
          data['child_reg_count_download_status']!,
          _childRegCountDownloadStatusMeta,
        ),
      );
    }
    if (data.containsKey('vaccination_count_download_status')) {
      context.handle(
        _vaccinationCountDownloadStatusMeta,
        vaccinationCountDownloadStatus.isAcceptableOrUnknown(
          data['vaccination_count_download_status']!,
          _vaccinationCountDownloadStatusMeta,
        ),
      );
    }
    if (data.containsKey('child_medical_count_download_status')) {
      context.handle(
        _childMedicalCountDownloadStatusMeta,
        childMedicalCountDownloadStatus.isAcceptableOrUnknown(
          data['child_medical_count_download_status']!,
          _childMedicalCountDownloadStatusMeta,
        ),
      );
    }
    if (data.containsKey('full_download_status')) {
      context.handle(
        _fullDownloadStatusMeta,
        fullDownloadStatus.isAcceptableOrUnknown(
          data['full_download_status']!,
          _fullDownloadStatusMeta,
        ),
      );
    }
    if (data.containsKey('sub_center_name')) {
      context.handle(
        _subCenterNameMeta,
        subCenterName.isAcceptableOrUnknown(
          data['sub_center_name']!,
          _subCenterNameMeta,
        ),
      );
    }
    if (data.containsKey('Facility_Name')) {
      context.handle(
        _facilityNameMeta,
        facilityName.isAcceptableOrUnknown(
          data['Facility_Name']!,
          _facilityNameMeta,
        ),
      );
    }
    if (data.containsKey('HealthFacilty_Code')) {
      context.handle(
        _healthFacilityCodeMeta,
        healthFacilityCode.isAcceptableOrUnknown(
          data['HealthFacilty_Code']!,
          _healthFacilityCodeMeta,
        ),
      );
    }
    if (data.containsKey('Taluka_Code')) {
      context.handle(
        _talukaCodeMeta,
        talukaCode.isAcceptableOrUnknown(data['Taluka_Code']!, _talukaCodeMeta),
      );
    }
    if (data.containsKey('Taluka_Name')) {
      context.handle(
        _talukaNameMeta,
        talukaName.isAcceptableOrUnknown(data['Taluka_Name']!, _talukaNameMeta),
      );
    }
    if (data.containsKey('BLOCK_CODE')) {
      context.handle(
        _blockCodeMeta,
        blockCode.isAcceptableOrUnknown(data['BLOCK_CODE']!, _blockCodeMeta),
      );
    }
    if (data.containsKey('Block_NAME')) {
      context.handle(
        _blockNameMeta,
        blockName.isAcceptableOrUnknown(data['Block_NAME']!, _blockNameMeta),
      );
    }
    if (data.containsKey('DISTRICT_CODE')) {
      context.handle(
        _districtCodeMeta,
        districtCode.isAcceptableOrUnknown(
          data['DISTRICT_CODE']!,
          _districtCodeMeta,
        ),
      );
    }
    if (data.containsKey('DISTRICT_NAME')) {
      context.handle(
        _districtNameMeta,
        districtName.isAcceptableOrUnknown(
          data['DISTRICT_NAME']!,
          _districtNameMeta,
        ),
      );
    }
    if (data.containsKey('abha_count_download_status')) {
      context.handle(
        _abhaCountDownloadStatusMeta,
        abhaCountDownloadStatus.isAcceptableOrUnknown(
          data['abha_count_download_status']!,
          _abhaCountDownloadStatusMeta,
        ),
      );
    }
    if (data.containsKey('StateCode')) {
      context.handle(
        _stateCodeMeta,
        stateCode.isAcceptableOrUnknown(data['StateCode']!, _stateCodeMeta),
      );
    }
    if (data.containsKey('HealthFacilityType')) {
      context.handle(
        _healthFacilityTypeMeta,
        healthFacilityType.isAcceptableOrUnknown(
          data['HealthFacilityType']!,
          _healthFacilityTypeMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VillageDet map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VillageDet(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      villageCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}village_code'],
      ),
      villageName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}village_name'],
      ),
      subCenterCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sub_center_code'],
      ),
      vilagePopulation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vilage_population'],
      ),
      eligibleCouple: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}eligible_couple'],
      ),
      estimatedPw: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}estimated_pw'],
      ),
      estimatedInfant: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}estimated_infant'],
      ),
      pchLandline: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pch_landline'],
      ),
      phcMob: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phc_mob'],
      ),
      fruName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fru_name'],
      ),
      fruLandline: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fru_landline'],
      ),
      fruMob: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fru_mob'],
      ),
      transportMob: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transport_mob'],
      ),
      transportLandline: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transport_landline'],
      ),
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by'],
      ),
      createdOn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_on'],
      ),
      updatedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_by'],
      ),
      updatedOn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_on'],
      ),
      phcName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phc_name'],
      ),
      phcAddress: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phc_address'],
      ),
      fruAddress: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fru_address'],
      ),
      anmcount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}anmcount'],
      ),
      ashacount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ashacount'],
      ),
      awwcount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}awwcount'],
      ),
      mpwcount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mpwcount'],
      ),
      add1: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}add1'],
      ),
      add2: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}add2'],
      ),
      villageEx1: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}village_ex1'],
      ),
      ecCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ec_count'],
      )!,
      ecTrackingCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ec_tracking_count'],
      )!,
      pwCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pw_count'],
      )!,
      pwMedicalCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pw_medical_count'],
      )!,
      ancCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}anc_count'],
      )!,
      deliveryCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}delivery_count'],
      )!,
      pncCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pnc_count'],
      )!,
      infantCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}infant_count'],
      )!,
      infantPncCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}infant_pnc_count'],
      )!,
      childRegistrationCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}child_registration_count'],
      )!,
      vaccinationCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}vaccination_count'],
      )!,
      childMedicalCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}child_medical_count'],
      )!,
      ecCountDownloadStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ec_count_download_status'],
      )!,
      ecTrackingCountDownloadStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ec_tracking_count_download_status'],
      )!,
      pwCountDownloadStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pw_count_download_status'],
      )!,
      pwMedicalCountDownloadStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pw_medical_count_download_status'],
      )!,
      ancCountDownloadStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}anc_count_download_status'],
      )!,
      deliveryCountDownloadStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}delivery_count_download_status'],
      )!,
      pncCountDownloadStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pnc_count_download_status'],
      )!,
      infantCountDownloadStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}infant_count_download_status'],
      )!,
      infantPncCountDownloadStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}infant_pnc_count_download_status'],
      )!,
      childRegCountDownloadStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}child_reg_count_download_status'],
      )!,
      vaccinationCountDownloadStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}vaccination_count_download_status'],
      )!,
      childMedicalCountDownloadStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}child_medical_count_download_status'],
      )!,
      fullDownloadStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}full_download_status'],
      )!,
      subCenterName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sub_center_name'],
      ),
      facilityName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}Facility_Name'],
      ),
      healthFacilityCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}HealthFacilty_Code'],
      ),
      talukaCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}Taluka_Code'],
      ),
      talukaName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}Taluka_Name'],
      ),
      blockCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}BLOCK_CODE'],
      ),
      blockName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}Block_NAME'],
      ),
      districtCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}DISTRICT_CODE'],
      ),
      districtName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}DISTRICT_NAME'],
      ),
      abhaCountDownloadStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}abha_count_download_status'],
      )!,
      stateCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}StateCode'],
      ),
      healthFacilityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}HealthFacilityType'],
      ),
    );
  }

  @override
  $VillageDetsTable createAlias(String alias) {
    return $VillageDetsTable(attachedDatabase, alias);
  }
}

class VillageDet extends DataClass implements Insertable<VillageDet> {
  final int id;
  final String? villageCode;
  final String? villageName;
  final String? subCenterCode;
  final String? vilagePopulation;
  final int? eligibleCouple;
  final int? estimatedPw;
  final int? estimatedInfant;
  final String? pchLandline;
  final String? phcMob;
  final String? fruName;
  final String? fruLandline;
  final String? fruMob;
  final String? transportMob;
  final String? transportLandline;
  final String? createdBy;
  final String? createdOn;
  final String? updatedBy;
  final String? updatedOn;
  final String? phcName;
  final String? phcAddress;
  final String? fruAddress;
  final int? anmcount;
  final int? ashacount;
  final int? awwcount;
  final int? mpwcount;
  final String? add1;
  final String? add2;
  final String? villageEx1;
  final int ecCount;
  final int ecTrackingCount;
  final int pwCount;
  final int pwMedicalCount;
  final int ancCount;
  final int deliveryCount;
  final int pncCount;
  final int infantCount;
  final int infantPncCount;
  final int childRegistrationCount;
  final int vaccinationCount;
  final int childMedicalCount;
  final int ecCountDownloadStatus;
  final int ecTrackingCountDownloadStatus;
  final int pwCountDownloadStatus;
  final int pwMedicalCountDownloadStatus;
  final int ancCountDownloadStatus;
  final int deliveryCountDownloadStatus;
  final int pncCountDownloadStatus;
  final int infantCountDownloadStatus;
  final int infantPncCountDownloadStatus;
  final int childRegCountDownloadStatus;
  final int vaccinationCountDownloadStatus;
  final int childMedicalCountDownloadStatus;
  final int fullDownloadStatus;
  final String? subCenterName;
  final String? facilityName;
  final String? healthFacilityCode;
  final String? talukaCode;
  final String? talukaName;
  final String? blockCode;
  final String? blockName;
  final String? districtCode;
  final String? districtName;
  final int abhaCountDownloadStatus;
  final String? stateCode;
  final String? healthFacilityType;
  const VillageDet({
    required this.id,
    this.villageCode,
    this.villageName,
    this.subCenterCode,
    this.vilagePopulation,
    this.eligibleCouple,
    this.estimatedPw,
    this.estimatedInfant,
    this.pchLandline,
    this.phcMob,
    this.fruName,
    this.fruLandline,
    this.fruMob,
    this.transportMob,
    this.transportLandline,
    this.createdBy,
    this.createdOn,
    this.updatedBy,
    this.updatedOn,
    this.phcName,
    this.phcAddress,
    this.fruAddress,
    this.anmcount,
    this.ashacount,
    this.awwcount,
    this.mpwcount,
    this.add1,
    this.add2,
    this.villageEx1,
    required this.ecCount,
    required this.ecTrackingCount,
    required this.pwCount,
    required this.pwMedicalCount,
    required this.ancCount,
    required this.deliveryCount,
    required this.pncCount,
    required this.infantCount,
    required this.infantPncCount,
    required this.childRegistrationCount,
    required this.vaccinationCount,
    required this.childMedicalCount,
    required this.ecCountDownloadStatus,
    required this.ecTrackingCountDownloadStatus,
    required this.pwCountDownloadStatus,
    required this.pwMedicalCountDownloadStatus,
    required this.ancCountDownloadStatus,
    required this.deliveryCountDownloadStatus,
    required this.pncCountDownloadStatus,
    required this.infantCountDownloadStatus,
    required this.infantPncCountDownloadStatus,
    required this.childRegCountDownloadStatus,
    required this.vaccinationCountDownloadStatus,
    required this.childMedicalCountDownloadStatus,
    required this.fullDownloadStatus,
    this.subCenterName,
    this.facilityName,
    this.healthFacilityCode,
    this.talukaCode,
    this.talukaName,
    this.blockCode,
    this.blockName,
    this.districtCode,
    this.districtName,
    required this.abhaCountDownloadStatus,
    this.stateCode,
    this.healthFacilityType,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || villageCode != null) {
      map['village_code'] = Variable<String>(villageCode);
    }
    if (!nullToAbsent || villageName != null) {
      map['village_name'] = Variable<String>(villageName);
    }
    if (!nullToAbsent || subCenterCode != null) {
      map['sub_center_code'] = Variable<String>(subCenterCode);
    }
    if (!nullToAbsent || vilagePopulation != null) {
      map['vilage_population'] = Variable<String>(vilagePopulation);
    }
    if (!nullToAbsent || eligibleCouple != null) {
      map['eligible_couple'] = Variable<int>(eligibleCouple);
    }
    if (!nullToAbsent || estimatedPw != null) {
      map['estimated_pw'] = Variable<int>(estimatedPw);
    }
    if (!nullToAbsent || estimatedInfant != null) {
      map['estimated_infant'] = Variable<int>(estimatedInfant);
    }
    if (!nullToAbsent || pchLandline != null) {
      map['pch_landline'] = Variable<String>(pchLandline);
    }
    if (!nullToAbsent || phcMob != null) {
      map['phc_mob'] = Variable<String>(phcMob);
    }
    if (!nullToAbsent || fruName != null) {
      map['fru_name'] = Variable<String>(fruName);
    }
    if (!nullToAbsent || fruLandline != null) {
      map['fru_landline'] = Variable<String>(fruLandline);
    }
    if (!nullToAbsent || fruMob != null) {
      map['fru_mob'] = Variable<String>(fruMob);
    }
    if (!nullToAbsent || transportMob != null) {
      map['transport_mob'] = Variable<String>(transportMob);
    }
    if (!nullToAbsent || transportLandline != null) {
      map['transport_landline'] = Variable<String>(transportLandline);
    }
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    if (!nullToAbsent || createdOn != null) {
      map['created_on'] = Variable<String>(createdOn);
    }
    if (!nullToAbsent || updatedBy != null) {
      map['updated_by'] = Variable<String>(updatedBy);
    }
    if (!nullToAbsent || updatedOn != null) {
      map['updated_on'] = Variable<String>(updatedOn);
    }
    if (!nullToAbsent || phcName != null) {
      map['phc_name'] = Variable<String>(phcName);
    }
    if (!nullToAbsent || phcAddress != null) {
      map['phc_address'] = Variable<String>(phcAddress);
    }
    if (!nullToAbsent || fruAddress != null) {
      map['fru_address'] = Variable<String>(fruAddress);
    }
    if (!nullToAbsent || anmcount != null) {
      map['anmcount'] = Variable<int>(anmcount);
    }
    if (!nullToAbsent || ashacount != null) {
      map['ashacount'] = Variable<int>(ashacount);
    }
    if (!nullToAbsent || awwcount != null) {
      map['awwcount'] = Variable<int>(awwcount);
    }
    if (!nullToAbsent || mpwcount != null) {
      map['mpwcount'] = Variable<int>(mpwcount);
    }
    if (!nullToAbsent || add1 != null) {
      map['add1'] = Variable<String>(add1);
    }
    if (!nullToAbsent || add2 != null) {
      map['add2'] = Variable<String>(add2);
    }
    if (!nullToAbsent || villageEx1 != null) {
      map['village_ex1'] = Variable<String>(villageEx1);
    }
    map['ec_count'] = Variable<int>(ecCount);
    map['ec_tracking_count'] = Variable<int>(ecTrackingCount);
    map['pw_count'] = Variable<int>(pwCount);
    map['pw_medical_count'] = Variable<int>(pwMedicalCount);
    map['anc_count'] = Variable<int>(ancCount);
    map['delivery_count'] = Variable<int>(deliveryCount);
    map['pnc_count'] = Variable<int>(pncCount);
    map['infant_count'] = Variable<int>(infantCount);
    map['infant_pnc_count'] = Variable<int>(infantPncCount);
    map['child_registration_count'] = Variable<int>(childRegistrationCount);
    map['vaccination_count'] = Variable<int>(vaccinationCount);
    map['child_medical_count'] = Variable<int>(childMedicalCount);
    map['ec_count_download_status'] = Variable<int>(ecCountDownloadStatus);
    map['ec_tracking_count_download_status'] = Variable<int>(
      ecTrackingCountDownloadStatus,
    );
    map['pw_count_download_status'] = Variable<int>(pwCountDownloadStatus);
    map['pw_medical_count_download_status'] = Variable<int>(
      pwMedicalCountDownloadStatus,
    );
    map['anc_count_download_status'] = Variable<int>(ancCountDownloadStatus);
    map['delivery_count_download_status'] = Variable<int>(
      deliveryCountDownloadStatus,
    );
    map['pnc_count_download_status'] = Variable<int>(pncCountDownloadStatus);
    map['infant_count_download_status'] = Variable<int>(
      infantCountDownloadStatus,
    );
    map['infant_pnc_count_download_status'] = Variable<int>(
      infantPncCountDownloadStatus,
    );
    map['child_reg_count_download_status'] = Variable<int>(
      childRegCountDownloadStatus,
    );
    map['vaccination_count_download_status'] = Variable<int>(
      vaccinationCountDownloadStatus,
    );
    map['child_medical_count_download_status'] = Variable<int>(
      childMedicalCountDownloadStatus,
    );
    map['full_download_status'] = Variable<int>(fullDownloadStatus);
    if (!nullToAbsent || subCenterName != null) {
      map['sub_center_name'] = Variable<String>(subCenterName);
    }
    if (!nullToAbsent || facilityName != null) {
      map['Facility_Name'] = Variable<String>(facilityName);
    }
    if (!nullToAbsent || healthFacilityCode != null) {
      map['HealthFacilty_Code'] = Variable<String>(healthFacilityCode);
    }
    if (!nullToAbsent || talukaCode != null) {
      map['Taluka_Code'] = Variable<String>(talukaCode);
    }
    if (!nullToAbsent || talukaName != null) {
      map['Taluka_Name'] = Variable<String>(talukaName);
    }
    if (!nullToAbsent || blockCode != null) {
      map['BLOCK_CODE'] = Variable<String>(blockCode);
    }
    if (!nullToAbsent || blockName != null) {
      map['Block_NAME'] = Variable<String>(blockName);
    }
    if (!nullToAbsent || districtCode != null) {
      map['DISTRICT_CODE'] = Variable<String>(districtCode);
    }
    if (!nullToAbsent || districtName != null) {
      map['DISTRICT_NAME'] = Variable<String>(districtName);
    }
    map['abha_count_download_status'] = Variable<int>(abhaCountDownloadStatus);
    if (!nullToAbsent || stateCode != null) {
      map['StateCode'] = Variable<String>(stateCode);
    }
    if (!nullToAbsent || healthFacilityType != null) {
      map['HealthFacilityType'] = Variable<String>(healthFacilityType);
    }
    return map;
  }

  VillageDetsCompanion toCompanion(bool nullToAbsent) {
    return VillageDetsCompanion(
      id: Value(id),
      villageCode: villageCode == null && nullToAbsent
          ? const Value.absent()
          : Value(villageCode),
      villageName: villageName == null && nullToAbsent
          ? const Value.absent()
          : Value(villageName),
      subCenterCode: subCenterCode == null && nullToAbsent
          ? const Value.absent()
          : Value(subCenterCode),
      vilagePopulation: vilagePopulation == null && nullToAbsent
          ? const Value.absent()
          : Value(vilagePopulation),
      eligibleCouple: eligibleCouple == null && nullToAbsent
          ? const Value.absent()
          : Value(eligibleCouple),
      estimatedPw: estimatedPw == null && nullToAbsent
          ? const Value.absent()
          : Value(estimatedPw),
      estimatedInfant: estimatedInfant == null && nullToAbsent
          ? const Value.absent()
          : Value(estimatedInfant),
      pchLandline: pchLandline == null && nullToAbsent
          ? const Value.absent()
          : Value(pchLandline),
      phcMob: phcMob == null && nullToAbsent
          ? const Value.absent()
          : Value(phcMob),
      fruName: fruName == null && nullToAbsent
          ? const Value.absent()
          : Value(fruName),
      fruLandline: fruLandline == null && nullToAbsent
          ? const Value.absent()
          : Value(fruLandline),
      fruMob: fruMob == null && nullToAbsent
          ? const Value.absent()
          : Value(fruMob),
      transportMob: transportMob == null && nullToAbsent
          ? const Value.absent()
          : Value(transportMob),
      transportLandline: transportLandline == null && nullToAbsent
          ? const Value.absent()
          : Value(transportLandline),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      createdOn: createdOn == null && nullToAbsent
          ? const Value.absent()
          : Value(createdOn),
      updatedBy: updatedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedBy),
      updatedOn: updatedOn == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedOn),
      phcName: phcName == null && nullToAbsent
          ? const Value.absent()
          : Value(phcName),
      phcAddress: phcAddress == null && nullToAbsent
          ? const Value.absent()
          : Value(phcAddress),
      fruAddress: fruAddress == null && nullToAbsent
          ? const Value.absent()
          : Value(fruAddress),
      anmcount: anmcount == null && nullToAbsent
          ? const Value.absent()
          : Value(anmcount),
      ashacount: ashacount == null && nullToAbsent
          ? const Value.absent()
          : Value(ashacount),
      awwcount: awwcount == null && nullToAbsent
          ? const Value.absent()
          : Value(awwcount),
      mpwcount: mpwcount == null && nullToAbsent
          ? const Value.absent()
          : Value(mpwcount),
      add1: add1 == null && nullToAbsent ? const Value.absent() : Value(add1),
      add2: add2 == null && nullToAbsent ? const Value.absent() : Value(add2),
      villageEx1: villageEx1 == null && nullToAbsent
          ? const Value.absent()
          : Value(villageEx1),
      ecCount: Value(ecCount),
      ecTrackingCount: Value(ecTrackingCount),
      pwCount: Value(pwCount),
      pwMedicalCount: Value(pwMedicalCount),
      ancCount: Value(ancCount),
      deliveryCount: Value(deliveryCount),
      pncCount: Value(pncCount),
      infantCount: Value(infantCount),
      infantPncCount: Value(infantPncCount),
      childRegistrationCount: Value(childRegistrationCount),
      vaccinationCount: Value(vaccinationCount),
      childMedicalCount: Value(childMedicalCount),
      ecCountDownloadStatus: Value(ecCountDownloadStatus),
      ecTrackingCountDownloadStatus: Value(ecTrackingCountDownloadStatus),
      pwCountDownloadStatus: Value(pwCountDownloadStatus),
      pwMedicalCountDownloadStatus: Value(pwMedicalCountDownloadStatus),
      ancCountDownloadStatus: Value(ancCountDownloadStatus),
      deliveryCountDownloadStatus: Value(deliveryCountDownloadStatus),
      pncCountDownloadStatus: Value(pncCountDownloadStatus),
      infantCountDownloadStatus: Value(infantCountDownloadStatus),
      infantPncCountDownloadStatus: Value(infantPncCountDownloadStatus),
      childRegCountDownloadStatus: Value(childRegCountDownloadStatus),
      vaccinationCountDownloadStatus: Value(vaccinationCountDownloadStatus),
      childMedicalCountDownloadStatus: Value(childMedicalCountDownloadStatus),
      fullDownloadStatus: Value(fullDownloadStatus),
      subCenterName: subCenterName == null && nullToAbsent
          ? const Value.absent()
          : Value(subCenterName),
      facilityName: facilityName == null && nullToAbsent
          ? const Value.absent()
          : Value(facilityName),
      healthFacilityCode: healthFacilityCode == null && nullToAbsent
          ? const Value.absent()
          : Value(healthFacilityCode),
      talukaCode: talukaCode == null && nullToAbsent
          ? const Value.absent()
          : Value(talukaCode),
      talukaName: talukaName == null && nullToAbsent
          ? const Value.absent()
          : Value(talukaName),
      blockCode: blockCode == null && nullToAbsent
          ? const Value.absent()
          : Value(blockCode),
      blockName: blockName == null && nullToAbsent
          ? const Value.absent()
          : Value(blockName),
      districtCode: districtCode == null && nullToAbsent
          ? const Value.absent()
          : Value(districtCode),
      districtName: districtName == null && nullToAbsent
          ? const Value.absent()
          : Value(districtName),
      abhaCountDownloadStatus: Value(abhaCountDownloadStatus),
      stateCode: stateCode == null && nullToAbsent
          ? const Value.absent()
          : Value(stateCode),
      healthFacilityType: healthFacilityType == null && nullToAbsent
          ? const Value.absent()
          : Value(healthFacilityType),
    );
  }

  factory VillageDet.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VillageDet(
      id: serializer.fromJson<int>(json['id']),
      villageCode: serializer.fromJson<String?>(json['villageCode']),
      villageName: serializer.fromJson<String?>(json['villageName']),
      subCenterCode: serializer.fromJson<String?>(json['subCenterCode']),
      vilagePopulation: serializer.fromJson<String?>(json['vilagePopulation']),
      eligibleCouple: serializer.fromJson<int?>(json['eligibleCouple']),
      estimatedPw: serializer.fromJson<int?>(json['estimatedPw']),
      estimatedInfant: serializer.fromJson<int?>(json['estimatedInfant']),
      pchLandline: serializer.fromJson<String?>(json['pchLandline']),
      phcMob: serializer.fromJson<String?>(json['phcMob']),
      fruName: serializer.fromJson<String?>(json['fruName']),
      fruLandline: serializer.fromJson<String?>(json['fruLandline']),
      fruMob: serializer.fromJson<String?>(json['fruMob']),
      transportMob: serializer.fromJson<String?>(json['transportMob']),
      transportLandline: serializer.fromJson<String?>(
        json['transportLandline'],
      ),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      createdOn: serializer.fromJson<String?>(json['createdOn']),
      updatedBy: serializer.fromJson<String?>(json['updatedBy']),
      updatedOn: serializer.fromJson<String?>(json['updatedOn']),
      phcName: serializer.fromJson<String?>(json['phcName']),
      phcAddress: serializer.fromJson<String?>(json['phcAddress']),
      fruAddress: serializer.fromJson<String?>(json['fruAddress']),
      anmcount: serializer.fromJson<int?>(json['anmcount']),
      ashacount: serializer.fromJson<int?>(json['ashacount']),
      awwcount: serializer.fromJson<int?>(json['awwcount']),
      mpwcount: serializer.fromJson<int?>(json['mpwcount']),
      add1: serializer.fromJson<String?>(json['add1']),
      add2: serializer.fromJson<String?>(json['add2']),
      villageEx1: serializer.fromJson<String?>(json['villageEx1']),
      ecCount: serializer.fromJson<int>(json['ecCount']),
      ecTrackingCount: serializer.fromJson<int>(json['ecTrackingCount']),
      pwCount: serializer.fromJson<int>(json['pwCount']),
      pwMedicalCount: serializer.fromJson<int>(json['pwMedicalCount']),
      ancCount: serializer.fromJson<int>(json['ancCount']),
      deliveryCount: serializer.fromJson<int>(json['deliveryCount']),
      pncCount: serializer.fromJson<int>(json['pncCount']),
      infantCount: serializer.fromJson<int>(json['infantCount']),
      infantPncCount: serializer.fromJson<int>(json['infantPncCount']),
      childRegistrationCount: serializer.fromJson<int>(
        json['childRegistrationCount'],
      ),
      vaccinationCount: serializer.fromJson<int>(json['vaccinationCount']),
      childMedicalCount: serializer.fromJson<int>(json['childMedicalCount']),
      ecCountDownloadStatus: serializer.fromJson<int>(
        json['ecCountDownloadStatus'],
      ),
      ecTrackingCountDownloadStatus: serializer.fromJson<int>(
        json['ecTrackingCountDownloadStatus'],
      ),
      pwCountDownloadStatus: serializer.fromJson<int>(
        json['pwCountDownloadStatus'],
      ),
      pwMedicalCountDownloadStatus: serializer.fromJson<int>(
        json['pwMedicalCountDownloadStatus'],
      ),
      ancCountDownloadStatus: serializer.fromJson<int>(
        json['ancCountDownloadStatus'],
      ),
      deliveryCountDownloadStatus: serializer.fromJson<int>(
        json['deliveryCountDownloadStatus'],
      ),
      pncCountDownloadStatus: serializer.fromJson<int>(
        json['pncCountDownloadStatus'],
      ),
      infantCountDownloadStatus: serializer.fromJson<int>(
        json['infantCountDownloadStatus'],
      ),
      infantPncCountDownloadStatus: serializer.fromJson<int>(
        json['infantPncCountDownloadStatus'],
      ),
      childRegCountDownloadStatus: serializer.fromJson<int>(
        json['childRegCountDownloadStatus'],
      ),
      vaccinationCountDownloadStatus: serializer.fromJson<int>(
        json['vaccinationCountDownloadStatus'],
      ),
      childMedicalCountDownloadStatus: serializer.fromJson<int>(
        json['childMedicalCountDownloadStatus'],
      ),
      fullDownloadStatus: serializer.fromJson<int>(json['fullDownloadStatus']),
      subCenterName: serializer.fromJson<String?>(json['subCenterName']),
      facilityName: serializer.fromJson<String?>(json['facilityName']),
      healthFacilityCode: serializer.fromJson<String?>(
        json['healthFacilityCode'],
      ),
      talukaCode: serializer.fromJson<String?>(json['talukaCode']),
      talukaName: serializer.fromJson<String?>(json['talukaName']),
      blockCode: serializer.fromJson<String?>(json['blockCode']),
      blockName: serializer.fromJson<String?>(json['blockName']),
      districtCode: serializer.fromJson<String?>(json['districtCode']),
      districtName: serializer.fromJson<String?>(json['districtName']),
      abhaCountDownloadStatus: serializer.fromJson<int>(
        json['abhaCountDownloadStatus'],
      ),
      stateCode: serializer.fromJson<String?>(json['stateCode']),
      healthFacilityType: serializer.fromJson<String?>(
        json['healthFacilityType'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'villageCode': serializer.toJson<String?>(villageCode),
      'villageName': serializer.toJson<String?>(villageName),
      'subCenterCode': serializer.toJson<String?>(subCenterCode),
      'vilagePopulation': serializer.toJson<String?>(vilagePopulation),
      'eligibleCouple': serializer.toJson<int?>(eligibleCouple),
      'estimatedPw': serializer.toJson<int?>(estimatedPw),
      'estimatedInfant': serializer.toJson<int?>(estimatedInfant),
      'pchLandline': serializer.toJson<String?>(pchLandline),
      'phcMob': serializer.toJson<String?>(phcMob),
      'fruName': serializer.toJson<String?>(fruName),
      'fruLandline': serializer.toJson<String?>(fruLandline),
      'fruMob': serializer.toJson<String?>(fruMob),
      'transportMob': serializer.toJson<String?>(transportMob),
      'transportLandline': serializer.toJson<String?>(transportLandline),
      'createdBy': serializer.toJson<String?>(createdBy),
      'createdOn': serializer.toJson<String?>(createdOn),
      'updatedBy': serializer.toJson<String?>(updatedBy),
      'updatedOn': serializer.toJson<String?>(updatedOn),
      'phcName': serializer.toJson<String?>(phcName),
      'phcAddress': serializer.toJson<String?>(phcAddress),
      'fruAddress': serializer.toJson<String?>(fruAddress),
      'anmcount': serializer.toJson<int?>(anmcount),
      'ashacount': serializer.toJson<int?>(ashacount),
      'awwcount': serializer.toJson<int?>(awwcount),
      'mpwcount': serializer.toJson<int?>(mpwcount),
      'add1': serializer.toJson<String?>(add1),
      'add2': serializer.toJson<String?>(add2),
      'villageEx1': serializer.toJson<String?>(villageEx1),
      'ecCount': serializer.toJson<int>(ecCount),
      'ecTrackingCount': serializer.toJson<int>(ecTrackingCount),
      'pwCount': serializer.toJson<int>(pwCount),
      'pwMedicalCount': serializer.toJson<int>(pwMedicalCount),
      'ancCount': serializer.toJson<int>(ancCount),
      'deliveryCount': serializer.toJson<int>(deliveryCount),
      'pncCount': serializer.toJson<int>(pncCount),
      'infantCount': serializer.toJson<int>(infantCount),
      'infantPncCount': serializer.toJson<int>(infantPncCount),
      'childRegistrationCount': serializer.toJson<int>(childRegistrationCount),
      'vaccinationCount': serializer.toJson<int>(vaccinationCount),
      'childMedicalCount': serializer.toJson<int>(childMedicalCount),
      'ecCountDownloadStatus': serializer.toJson<int>(ecCountDownloadStatus),
      'ecTrackingCountDownloadStatus': serializer.toJson<int>(
        ecTrackingCountDownloadStatus,
      ),
      'pwCountDownloadStatus': serializer.toJson<int>(pwCountDownloadStatus),
      'pwMedicalCountDownloadStatus': serializer.toJson<int>(
        pwMedicalCountDownloadStatus,
      ),
      'ancCountDownloadStatus': serializer.toJson<int>(ancCountDownloadStatus),
      'deliveryCountDownloadStatus': serializer.toJson<int>(
        deliveryCountDownloadStatus,
      ),
      'pncCountDownloadStatus': serializer.toJson<int>(pncCountDownloadStatus),
      'infantCountDownloadStatus': serializer.toJson<int>(
        infantCountDownloadStatus,
      ),
      'infantPncCountDownloadStatus': serializer.toJson<int>(
        infantPncCountDownloadStatus,
      ),
      'childRegCountDownloadStatus': serializer.toJson<int>(
        childRegCountDownloadStatus,
      ),
      'vaccinationCountDownloadStatus': serializer.toJson<int>(
        vaccinationCountDownloadStatus,
      ),
      'childMedicalCountDownloadStatus': serializer.toJson<int>(
        childMedicalCountDownloadStatus,
      ),
      'fullDownloadStatus': serializer.toJson<int>(fullDownloadStatus),
      'subCenterName': serializer.toJson<String?>(subCenterName),
      'facilityName': serializer.toJson<String?>(facilityName),
      'healthFacilityCode': serializer.toJson<String?>(healthFacilityCode),
      'talukaCode': serializer.toJson<String?>(talukaCode),
      'talukaName': serializer.toJson<String?>(talukaName),
      'blockCode': serializer.toJson<String?>(blockCode),
      'blockName': serializer.toJson<String?>(blockName),
      'districtCode': serializer.toJson<String?>(districtCode),
      'districtName': serializer.toJson<String?>(districtName),
      'abhaCountDownloadStatus': serializer.toJson<int>(
        abhaCountDownloadStatus,
      ),
      'stateCode': serializer.toJson<String?>(stateCode),
      'healthFacilityType': serializer.toJson<String?>(healthFacilityType),
    };
  }

  VillageDet copyWith({
    int? id,
    Value<String?> villageCode = const Value.absent(),
    Value<String?> villageName = const Value.absent(),
    Value<String?> subCenterCode = const Value.absent(),
    Value<String?> vilagePopulation = const Value.absent(),
    Value<int?> eligibleCouple = const Value.absent(),
    Value<int?> estimatedPw = const Value.absent(),
    Value<int?> estimatedInfant = const Value.absent(),
    Value<String?> pchLandline = const Value.absent(),
    Value<String?> phcMob = const Value.absent(),
    Value<String?> fruName = const Value.absent(),
    Value<String?> fruLandline = const Value.absent(),
    Value<String?> fruMob = const Value.absent(),
    Value<String?> transportMob = const Value.absent(),
    Value<String?> transportLandline = const Value.absent(),
    Value<String?> createdBy = const Value.absent(),
    Value<String?> createdOn = const Value.absent(),
    Value<String?> updatedBy = const Value.absent(),
    Value<String?> updatedOn = const Value.absent(),
    Value<String?> phcName = const Value.absent(),
    Value<String?> phcAddress = const Value.absent(),
    Value<String?> fruAddress = const Value.absent(),
    Value<int?> anmcount = const Value.absent(),
    Value<int?> ashacount = const Value.absent(),
    Value<int?> awwcount = const Value.absent(),
    Value<int?> mpwcount = const Value.absent(),
    Value<String?> add1 = const Value.absent(),
    Value<String?> add2 = const Value.absent(),
    Value<String?> villageEx1 = const Value.absent(),
    int? ecCount,
    int? ecTrackingCount,
    int? pwCount,
    int? pwMedicalCount,
    int? ancCount,
    int? deliveryCount,
    int? pncCount,
    int? infantCount,
    int? infantPncCount,
    int? childRegistrationCount,
    int? vaccinationCount,
    int? childMedicalCount,
    int? ecCountDownloadStatus,
    int? ecTrackingCountDownloadStatus,
    int? pwCountDownloadStatus,
    int? pwMedicalCountDownloadStatus,
    int? ancCountDownloadStatus,
    int? deliveryCountDownloadStatus,
    int? pncCountDownloadStatus,
    int? infantCountDownloadStatus,
    int? infantPncCountDownloadStatus,
    int? childRegCountDownloadStatus,
    int? vaccinationCountDownloadStatus,
    int? childMedicalCountDownloadStatus,
    int? fullDownloadStatus,
    Value<String?> subCenterName = const Value.absent(),
    Value<String?> facilityName = const Value.absent(),
    Value<String?> healthFacilityCode = const Value.absent(),
    Value<String?> talukaCode = const Value.absent(),
    Value<String?> talukaName = const Value.absent(),
    Value<String?> blockCode = const Value.absent(),
    Value<String?> blockName = const Value.absent(),
    Value<String?> districtCode = const Value.absent(),
    Value<String?> districtName = const Value.absent(),
    int? abhaCountDownloadStatus,
    Value<String?> stateCode = const Value.absent(),
    Value<String?> healthFacilityType = const Value.absent(),
  }) => VillageDet(
    id: id ?? this.id,
    villageCode: villageCode.present ? villageCode.value : this.villageCode,
    villageName: villageName.present ? villageName.value : this.villageName,
    subCenterCode: subCenterCode.present
        ? subCenterCode.value
        : this.subCenterCode,
    vilagePopulation: vilagePopulation.present
        ? vilagePopulation.value
        : this.vilagePopulation,
    eligibleCouple: eligibleCouple.present
        ? eligibleCouple.value
        : this.eligibleCouple,
    estimatedPw: estimatedPw.present ? estimatedPw.value : this.estimatedPw,
    estimatedInfant: estimatedInfant.present
        ? estimatedInfant.value
        : this.estimatedInfant,
    pchLandline: pchLandline.present ? pchLandline.value : this.pchLandline,
    phcMob: phcMob.present ? phcMob.value : this.phcMob,
    fruName: fruName.present ? fruName.value : this.fruName,
    fruLandline: fruLandline.present ? fruLandline.value : this.fruLandline,
    fruMob: fruMob.present ? fruMob.value : this.fruMob,
    transportMob: transportMob.present ? transportMob.value : this.transportMob,
    transportLandline: transportLandline.present
        ? transportLandline.value
        : this.transportLandline,
    createdBy: createdBy.present ? createdBy.value : this.createdBy,
    createdOn: createdOn.present ? createdOn.value : this.createdOn,
    updatedBy: updatedBy.present ? updatedBy.value : this.updatedBy,
    updatedOn: updatedOn.present ? updatedOn.value : this.updatedOn,
    phcName: phcName.present ? phcName.value : this.phcName,
    phcAddress: phcAddress.present ? phcAddress.value : this.phcAddress,
    fruAddress: fruAddress.present ? fruAddress.value : this.fruAddress,
    anmcount: anmcount.present ? anmcount.value : this.anmcount,
    ashacount: ashacount.present ? ashacount.value : this.ashacount,
    awwcount: awwcount.present ? awwcount.value : this.awwcount,
    mpwcount: mpwcount.present ? mpwcount.value : this.mpwcount,
    add1: add1.present ? add1.value : this.add1,
    add2: add2.present ? add2.value : this.add2,
    villageEx1: villageEx1.present ? villageEx1.value : this.villageEx1,
    ecCount: ecCount ?? this.ecCount,
    ecTrackingCount: ecTrackingCount ?? this.ecTrackingCount,
    pwCount: pwCount ?? this.pwCount,
    pwMedicalCount: pwMedicalCount ?? this.pwMedicalCount,
    ancCount: ancCount ?? this.ancCount,
    deliveryCount: deliveryCount ?? this.deliveryCount,
    pncCount: pncCount ?? this.pncCount,
    infantCount: infantCount ?? this.infantCount,
    infantPncCount: infantPncCount ?? this.infantPncCount,
    childRegistrationCount:
        childRegistrationCount ?? this.childRegistrationCount,
    vaccinationCount: vaccinationCount ?? this.vaccinationCount,
    childMedicalCount: childMedicalCount ?? this.childMedicalCount,
    ecCountDownloadStatus: ecCountDownloadStatus ?? this.ecCountDownloadStatus,
    ecTrackingCountDownloadStatus:
        ecTrackingCountDownloadStatus ?? this.ecTrackingCountDownloadStatus,
    pwCountDownloadStatus: pwCountDownloadStatus ?? this.pwCountDownloadStatus,
    pwMedicalCountDownloadStatus:
        pwMedicalCountDownloadStatus ?? this.pwMedicalCountDownloadStatus,
    ancCountDownloadStatus:
        ancCountDownloadStatus ?? this.ancCountDownloadStatus,
    deliveryCountDownloadStatus:
        deliveryCountDownloadStatus ?? this.deliveryCountDownloadStatus,
    pncCountDownloadStatus:
        pncCountDownloadStatus ?? this.pncCountDownloadStatus,
    infantCountDownloadStatus:
        infantCountDownloadStatus ?? this.infantCountDownloadStatus,
    infantPncCountDownloadStatus:
        infantPncCountDownloadStatus ?? this.infantPncCountDownloadStatus,
    childRegCountDownloadStatus:
        childRegCountDownloadStatus ?? this.childRegCountDownloadStatus,
    vaccinationCountDownloadStatus:
        vaccinationCountDownloadStatus ?? this.vaccinationCountDownloadStatus,
    childMedicalCountDownloadStatus:
        childMedicalCountDownloadStatus ?? this.childMedicalCountDownloadStatus,
    fullDownloadStatus: fullDownloadStatus ?? this.fullDownloadStatus,
    subCenterName: subCenterName.present
        ? subCenterName.value
        : this.subCenterName,
    facilityName: facilityName.present ? facilityName.value : this.facilityName,
    healthFacilityCode: healthFacilityCode.present
        ? healthFacilityCode.value
        : this.healthFacilityCode,
    talukaCode: talukaCode.present ? talukaCode.value : this.talukaCode,
    talukaName: talukaName.present ? talukaName.value : this.talukaName,
    blockCode: blockCode.present ? blockCode.value : this.blockCode,
    blockName: blockName.present ? blockName.value : this.blockName,
    districtCode: districtCode.present ? districtCode.value : this.districtCode,
    districtName: districtName.present ? districtName.value : this.districtName,
    abhaCountDownloadStatus:
        abhaCountDownloadStatus ?? this.abhaCountDownloadStatus,
    stateCode: stateCode.present ? stateCode.value : this.stateCode,
    healthFacilityType: healthFacilityType.present
        ? healthFacilityType.value
        : this.healthFacilityType,
  );
  VillageDet copyWithCompanion(VillageDetsCompanion data) {
    return VillageDet(
      id: data.id.present ? data.id.value : this.id,
      villageCode: data.villageCode.present
          ? data.villageCode.value
          : this.villageCode,
      villageName: data.villageName.present
          ? data.villageName.value
          : this.villageName,
      subCenterCode: data.subCenterCode.present
          ? data.subCenterCode.value
          : this.subCenterCode,
      vilagePopulation: data.vilagePopulation.present
          ? data.vilagePopulation.value
          : this.vilagePopulation,
      eligibleCouple: data.eligibleCouple.present
          ? data.eligibleCouple.value
          : this.eligibleCouple,
      estimatedPw: data.estimatedPw.present
          ? data.estimatedPw.value
          : this.estimatedPw,
      estimatedInfant: data.estimatedInfant.present
          ? data.estimatedInfant.value
          : this.estimatedInfant,
      pchLandline: data.pchLandline.present
          ? data.pchLandline.value
          : this.pchLandline,
      phcMob: data.phcMob.present ? data.phcMob.value : this.phcMob,
      fruName: data.fruName.present ? data.fruName.value : this.fruName,
      fruLandline: data.fruLandline.present
          ? data.fruLandline.value
          : this.fruLandline,
      fruMob: data.fruMob.present ? data.fruMob.value : this.fruMob,
      transportMob: data.transportMob.present
          ? data.transportMob.value
          : this.transportMob,
      transportLandline: data.transportLandline.present
          ? data.transportLandline.value
          : this.transportLandline,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      createdOn: data.createdOn.present ? data.createdOn.value : this.createdOn,
      updatedBy: data.updatedBy.present ? data.updatedBy.value : this.updatedBy,
      updatedOn: data.updatedOn.present ? data.updatedOn.value : this.updatedOn,
      phcName: data.phcName.present ? data.phcName.value : this.phcName,
      phcAddress: data.phcAddress.present
          ? data.phcAddress.value
          : this.phcAddress,
      fruAddress: data.fruAddress.present
          ? data.fruAddress.value
          : this.fruAddress,
      anmcount: data.anmcount.present ? data.anmcount.value : this.anmcount,
      ashacount: data.ashacount.present ? data.ashacount.value : this.ashacount,
      awwcount: data.awwcount.present ? data.awwcount.value : this.awwcount,
      mpwcount: data.mpwcount.present ? data.mpwcount.value : this.mpwcount,
      add1: data.add1.present ? data.add1.value : this.add1,
      add2: data.add2.present ? data.add2.value : this.add2,
      villageEx1: data.villageEx1.present
          ? data.villageEx1.value
          : this.villageEx1,
      ecCount: data.ecCount.present ? data.ecCount.value : this.ecCount,
      ecTrackingCount: data.ecTrackingCount.present
          ? data.ecTrackingCount.value
          : this.ecTrackingCount,
      pwCount: data.pwCount.present ? data.pwCount.value : this.pwCount,
      pwMedicalCount: data.pwMedicalCount.present
          ? data.pwMedicalCount.value
          : this.pwMedicalCount,
      ancCount: data.ancCount.present ? data.ancCount.value : this.ancCount,
      deliveryCount: data.deliveryCount.present
          ? data.deliveryCount.value
          : this.deliveryCount,
      pncCount: data.pncCount.present ? data.pncCount.value : this.pncCount,
      infantCount: data.infantCount.present
          ? data.infantCount.value
          : this.infantCount,
      infantPncCount: data.infantPncCount.present
          ? data.infantPncCount.value
          : this.infantPncCount,
      childRegistrationCount: data.childRegistrationCount.present
          ? data.childRegistrationCount.value
          : this.childRegistrationCount,
      vaccinationCount: data.vaccinationCount.present
          ? data.vaccinationCount.value
          : this.vaccinationCount,
      childMedicalCount: data.childMedicalCount.present
          ? data.childMedicalCount.value
          : this.childMedicalCount,
      ecCountDownloadStatus: data.ecCountDownloadStatus.present
          ? data.ecCountDownloadStatus.value
          : this.ecCountDownloadStatus,
      ecTrackingCountDownloadStatus: data.ecTrackingCountDownloadStatus.present
          ? data.ecTrackingCountDownloadStatus.value
          : this.ecTrackingCountDownloadStatus,
      pwCountDownloadStatus: data.pwCountDownloadStatus.present
          ? data.pwCountDownloadStatus.value
          : this.pwCountDownloadStatus,
      pwMedicalCountDownloadStatus: data.pwMedicalCountDownloadStatus.present
          ? data.pwMedicalCountDownloadStatus.value
          : this.pwMedicalCountDownloadStatus,
      ancCountDownloadStatus: data.ancCountDownloadStatus.present
          ? data.ancCountDownloadStatus.value
          : this.ancCountDownloadStatus,
      deliveryCountDownloadStatus: data.deliveryCountDownloadStatus.present
          ? data.deliveryCountDownloadStatus.value
          : this.deliveryCountDownloadStatus,
      pncCountDownloadStatus: data.pncCountDownloadStatus.present
          ? data.pncCountDownloadStatus.value
          : this.pncCountDownloadStatus,
      infantCountDownloadStatus: data.infantCountDownloadStatus.present
          ? data.infantCountDownloadStatus.value
          : this.infantCountDownloadStatus,
      infantPncCountDownloadStatus: data.infantPncCountDownloadStatus.present
          ? data.infantPncCountDownloadStatus.value
          : this.infantPncCountDownloadStatus,
      childRegCountDownloadStatus: data.childRegCountDownloadStatus.present
          ? data.childRegCountDownloadStatus.value
          : this.childRegCountDownloadStatus,
      vaccinationCountDownloadStatus:
          data.vaccinationCountDownloadStatus.present
          ? data.vaccinationCountDownloadStatus.value
          : this.vaccinationCountDownloadStatus,
      childMedicalCountDownloadStatus:
          data.childMedicalCountDownloadStatus.present
          ? data.childMedicalCountDownloadStatus.value
          : this.childMedicalCountDownloadStatus,
      fullDownloadStatus: data.fullDownloadStatus.present
          ? data.fullDownloadStatus.value
          : this.fullDownloadStatus,
      subCenterName: data.subCenterName.present
          ? data.subCenterName.value
          : this.subCenterName,
      facilityName: data.facilityName.present
          ? data.facilityName.value
          : this.facilityName,
      healthFacilityCode: data.healthFacilityCode.present
          ? data.healthFacilityCode.value
          : this.healthFacilityCode,
      talukaCode: data.talukaCode.present
          ? data.talukaCode.value
          : this.talukaCode,
      talukaName: data.talukaName.present
          ? data.talukaName.value
          : this.talukaName,
      blockCode: data.blockCode.present ? data.blockCode.value : this.blockCode,
      blockName: data.blockName.present ? data.blockName.value : this.blockName,
      districtCode: data.districtCode.present
          ? data.districtCode.value
          : this.districtCode,
      districtName: data.districtName.present
          ? data.districtName.value
          : this.districtName,
      abhaCountDownloadStatus: data.abhaCountDownloadStatus.present
          ? data.abhaCountDownloadStatus.value
          : this.abhaCountDownloadStatus,
      stateCode: data.stateCode.present ? data.stateCode.value : this.stateCode,
      healthFacilityType: data.healthFacilityType.present
          ? data.healthFacilityType.value
          : this.healthFacilityType,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VillageDet(')
          ..write('id: $id, ')
          ..write('villageCode: $villageCode, ')
          ..write('villageName: $villageName, ')
          ..write('subCenterCode: $subCenterCode, ')
          ..write('vilagePopulation: $vilagePopulation, ')
          ..write('eligibleCouple: $eligibleCouple, ')
          ..write('estimatedPw: $estimatedPw, ')
          ..write('estimatedInfant: $estimatedInfant, ')
          ..write('pchLandline: $pchLandline, ')
          ..write('phcMob: $phcMob, ')
          ..write('fruName: $fruName, ')
          ..write('fruLandline: $fruLandline, ')
          ..write('fruMob: $fruMob, ')
          ..write('transportMob: $transportMob, ')
          ..write('transportLandline: $transportLandline, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdOn: $createdOn, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('updatedOn: $updatedOn, ')
          ..write('phcName: $phcName, ')
          ..write('phcAddress: $phcAddress, ')
          ..write('fruAddress: $fruAddress, ')
          ..write('anmcount: $anmcount, ')
          ..write('ashacount: $ashacount, ')
          ..write('awwcount: $awwcount, ')
          ..write('mpwcount: $mpwcount, ')
          ..write('add1: $add1, ')
          ..write('add2: $add2, ')
          ..write('villageEx1: $villageEx1, ')
          ..write('ecCount: $ecCount, ')
          ..write('ecTrackingCount: $ecTrackingCount, ')
          ..write('pwCount: $pwCount, ')
          ..write('pwMedicalCount: $pwMedicalCount, ')
          ..write('ancCount: $ancCount, ')
          ..write('deliveryCount: $deliveryCount, ')
          ..write('pncCount: $pncCount, ')
          ..write('infantCount: $infantCount, ')
          ..write('infantPncCount: $infantPncCount, ')
          ..write('childRegistrationCount: $childRegistrationCount, ')
          ..write('vaccinationCount: $vaccinationCount, ')
          ..write('childMedicalCount: $childMedicalCount, ')
          ..write('ecCountDownloadStatus: $ecCountDownloadStatus, ')
          ..write(
            'ecTrackingCountDownloadStatus: $ecTrackingCountDownloadStatus, ',
          )
          ..write('pwCountDownloadStatus: $pwCountDownloadStatus, ')
          ..write(
            'pwMedicalCountDownloadStatus: $pwMedicalCountDownloadStatus, ',
          )
          ..write('ancCountDownloadStatus: $ancCountDownloadStatus, ')
          ..write('deliveryCountDownloadStatus: $deliveryCountDownloadStatus, ')
          ..write('pncCountDownloadStatus: $pncCountDownloadStatus, ')
          ..write('infantCountDownloadStatus: $infantCountDownloadStatus, ')
          ..write(
            'infantPncCountDownloadStatus: $infantPncCountDownloadStatus, ',
          )
          ..write('childRegCountDownloadStatus: $childRegCountDownloadStatus, ')
          ..write(
            'vaccinationCountDownloadStatus: $vaccinationCountDownloadStatus, ',
          )
          ..write(
            'childMedicalCountDownloadStatus: $childMedicalCountDownloadStatus, ',
          )
          ..write('fullDownloadStatus: $fullDownloadStatus, ')
          ..write('subCenterName: $subCenterName, ')
          ..write('facilityName: $facilityName, ')
          ..write('healthFacilityCode: $healthFacilityCode, ')
          ..write('talukaCode: $talukaCode, ')
          ..write('talukaName: $talukaName, ')
          ..write('blockCode: $blockCode, ')
          ..write('blockName: $blockName, ')
          ..write('districtCode: $districtCode, ')
          ..write('districtName: $districtName, ')
          ..write('abhaCountDownloadStatus: $abhaCountDownloadStatus, ')
          ..write('stateCode: $stateCode, ')
          ..write('healthFacilityType: $healthFacilityType')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    villageCode,
    villageName,
    subCenterCode,
    vilagePopulation,
    eligibleCouple,
    estimatedPw,
    estimatedInfant,
    pchLandline,
    phcMob,
    fruName,
    fruLandline,
    fruMob,
    transportMob,
    transportLandline,
    createdBy,
    createdOn,
    updatedBy,
    updatedOn,
    phcName,
    phcAddress,
    fruAddress,
    anmcount,
    ashacount,
    awwcount,
    mpwcount,
    add1,
    add2,
    villageEx1,
    ecCount,
    ecTrackingCount,
    pwCount,
    pwMedicalCount,
    ancCount,
    deliveryCount,
    pncCount,
    infantCount,
    infantPncCount,
    childRegistrationCount,
    vaccinationCount,
    childMedicalCount,
    ecCountDownloadStatus,
    ecTrackingCountDownloadStatus,
    pwCountDownloadStatus,
    pwMedicalCountDownloadStatus,
    ancCountDownloadStatus,
    deliveryCountDownloadStatus,
    pncCountDownloadStatus,
    infantCountDownloadStatus,
    infantPncCountDownloadStatus,
    childRegCountDownloadStatus,
    vaccinationCountDownloadStatus,
    childMedicalCountDownloadStatus,
    fullDownloadStatus,
    subCenterName,
    facilityName,
    healthFacilityCode,
    talukaCode,
    talukaName,
    blockCode,
    blockName,
    districtCode,
    districtName,
    abhaCountDownloadStatus,
    stateCode,
    healthFacilityType,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VillageDet &&
          other.id == this.id &&
          other.villageCode == this.villageCode &&
          other.villageName == this.villageName &&
          other.subCenterCode == this.subCenterCode &&
          other.vilagePopulation == this.vilagePopulation &&
          other.eligibleCouple == this.eligibleCouple &&
          other.estimatedPw == this.estimatedPw &&
          other.estimatedInfant == this.estimatedInfant &&
          other.pchLandline == this.pchLandline &&
          other.phcMob == this.phcMob &&
          other.fruName == this.fruName &&
          other.fruLandline == this.fruLandline &&
          other.fruMob == this.fruMob &&
          other.transportMob == this.transportMob &&
          other.transportLandline == this.transportLandline &&
          other.createdBy == this.createdBy &&
          other.createdOn == this.createdOn &&
          other.updatedBy == this.updatedBy &&
          other.updatedOn == this.updatedOn &&
          other.phcName == this.phcName &&
          other.phcAddress == this.phcAddress &&
          other.fruAddress == this.fruAddress &&
          other.anmcount == this.anmcount &&
          other.ashacount == this.ashacount &&
          other.awwcount == this.awwcount &&
          other.mpwcount == this.mpwcount &&
          other.add1 == this.add1 &&
          other.add2 == this.add2 &&
          other.villageEx1 == this.villageEx1 &&
          other.ecCount == this.ecCount &&
          other.ecTrackingCount == this.ecTrackingCount &&
          other.pwCount == this.pwCount &&
          other.pwMedicalCount == this.pwMedicalCount &&
          other.ancCount == this.ancCount &&
          other.deliveryCount == this.deliveryCount &&
          other.pncCount == this.pncCount &&
          other.infantCount == this.infantCount &&
          other.infantPncCount == this.infantPncCount &&
          other.childRegistrationCount == this.childRegistrationCount &&
          other.vaccinationCount == this.vaccinationCount &&
          other.childMedicalCount == this.childMedicalCount &&
          other.ecCountDownloadStatus == this.ecCountDownloadStatus &&
          other.ecTrackingCountDownloadStatus ==
              this.ecTrackingCountDownloadStatus &&
          other.pwCountDownloadStatus == this.pwCountDownloadStatus &&
          other.pwMedicalCountDownloadStatus ==
              this.pwMedicalCountDownloadStatus &&
          other.ancCountDownloadStatus == this.ancCountDownloadStatus &&
          other.deliveryCountDownloadStatus ==
              this.deliveryCountDownloadStatus &&
          other.pncCountDownloadStatus == this.pncCountDownloadStatus &&
          other.infantCountDownloadStatus == this.infantCountDownloadStatus &&
          other.infantPncCountDownloadStatus ==
              this.infantPncCountDownloadStatus &&
          other.childRegCountDownloadStatus ==
              this.childRegCountDownloadStatus &&
          other.vaccinationCountDownloadStatus ==
              this.vaccinationCountDownloadStatus &&
          other.childMedicalCountDownloadStatus ==
              this.childMedicalCountDownloadStatus &&
          other.fullDownloadStatus == this.fullDownloadStatus &&
          other.subCenterName == this.subCenterName &&
          other.facilityName == this.facilityName &&
          other.healthFacilityCode == this.healthFacilityCode &&
          other.talukaCode == this.talukaCode &&
          other.talukaName == this.talukaName &&
          other.blockCode == this.blockCode &&
          other.blockName == this.blockName &&
          other.districtCode == this.districtCode &&
          other.districtName == this.districtName &&
          other.abhaCountDownloadStatus == this.abhaCountDownloadStatus &&
          other.stateCode == this.stateCode &&
          other.healthFacilityType == this.healthFacilityType);
}

class VillageDetsCompanion extends UpdateCompanion<VillageDet> {
  final Value<int> id;
  final Value<String?> villageCode;
  final Value<String?> villageName;
  final Value<String?> subCenterCode;
  final Value<String?> vilagePopulation;
  final Value<int?> eligibleCouple;
  final Value<int?> estimatedPw;
  final Value<int?> estimatedInfant;
  final Value<String?> pchLandline;
  final Value<String?> phcMob;
  final Value<String?> fruName;
  final Value<String?> fruLandline;
  final Value<String?> fruMob;
  final Value<String?> transportMob;
  final Value<String?> transportLandline;
  final Value<String?> createdBy;
  final Value<String?> createdOn;
  final Value<String?> updatedBy;
  final Value<String?> updatedOn;
  final Value<String?> phcName;
  final Value<String?> phcAddress;
  final Value<String?> fruAddress;
  final Value<int?> anmcount;
  final Value<int?> ashacount;
  final Value<int?> awwcount;
  final Value<int?> mpwcount;
  final Value<String?> add1;
  final Value<String?> add2;
  final Value<String?> villageEx1;
  final Value<int> ecCount;
  final Value<int> ecTrackingCount;
  final Value<int> pwCount;
  final Value<int> pwMedicalCount;
  final Value<int> ancCount;
  final Value<int> deliveryCount;
  final Value<int> pncCount;
  final Value<int> infantCount;
  final Value<int> infantPncCount;
  final Value<int> childRegistrationCount;
  final Value<int> vaccinationCount;
  final Value<int> childMedicalCount;
  final Value<int> ecCountDownloadStatus;
  final Value<int> ecTrackingCountDownloadStatus;
  final Value<int> pwCountDownloadStatus;
  final Value<int> pwMedicalCountDownloadStatus;
  final Value<int> ancCountDownloadStatus;
  final Value<int> deliveryCountDownloadStatus;
  final Value<int> pncCountDownloadStatus;
  final Value<int> infantCountDownloadStatus;
  final Value<int> infantPncCountDownloadStatus;
  final Value<int> childRegCountDownloadStatus;
  final Value<int> vaccinationCountDownloadStatus;
  final Value<int> childMedicalCountDownloadStatus;
  final Value<int> fullDownloadStatus;
  final Value<String?> subCenterName;
  final Value<String?> facilityName;
  final Value<String?> healthFacilityCode;
  final Value<String?> talukaCode;
  final Value<String?> talukaName;
  final Value<String?> blockCode;
  final Value<String?> blockName;
  final Value<String?> districtCode;
  final Value<String?> districtName;
  final Value<int> abhaCountDownloadStatus;
  final Value<String?> stateCode;
  final Value<String?> healthFacilityType;
  const VillageDetsCompanion({
    this.id = const Value.absent(),
    this.villageCode = const Value.absent(),
    this.villageName = const Value.absent(),
    this.subCenterCode = const Value.absent(),
    this.vilagePopulation = const Value.absent(),
    this.eligibleCouple = const Value.absent(),
    this.estimatedPw = const Value.absent(),
    this.estimatedInfant = const Value.absent(),
    this.pchLandline = const Value.absent(),
    this.phcMob = const Value.absent(),
    this.fruName = const Value.absent(),
    this.fruLandline = const Value.absent(),
    this.fruMob = const Value.absent(),
    this.transportMob = const Value.absent(),
    this.transportLandline = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdOn = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.updatedOn = const Value.absent(),
    this.phcName = const Value.absent(),
    this.phcAddress = const Value.absent(),
    this.fruAddress = const Value.absent(),
    this.anmcount = const Value.absent(),
    this.ashacount = const Value.absent(),
    this.awwcount = const Value.absent(),
    this.mpwcount = const Value.absent(),
    this.add1 = const Value.absent(),
    this.add2 = const Value.absent(),
    this.villageEx1 = const Value.absent(),
    this.ecCount = const Value.absent(),
    this.ecTrackingCount = const Value.absent(),
    this.pwCount = const Value.absent(),
    this.pwMedicalCount = const Value.absent(),
    this.ancCount = const Value.absent(),
    this.deliveryCount = const Value.absent(),
    this.pncCount = const Value.absent(),
    this.infantCount = const Value.absent(),
    this.infantPncCount = const Value.absent(),
    this.childRegistrationCount = const Value.absent(),
    this.vaccinationCount = const Value.absent(),
    this.childMedicalCount = const Value.absent(),
    this.ecCountDownloadStatus = const Value.absent(),
    this.ecTrackingCountDownloadStatus = const Value.absent(),
    this.pwCountDownloadStatus = const Value.absent(),
    this.pwMedicalCountDownloadStatus = const Value.absent(),
    this.ancCountDownloadStatus = const Value.absent(),
    this.deliveryCountDownloadStatus = const Value.absent(),
    this.pncCountDownloadStatus = const Value.absent(),
    this.infantCountDownloadStatus = const Value.absent(),
    this.infantPncCountDownloadStatus = const Value.absent(),
    this.childRegCountDownloadStatus = const Value.absent(),
    this.vaccinationCountDownloadStatus = const Value.absent(),
    this.childMedicalCountDownloadStatus = const Value.absent(),
    this.fullDownloadStatus = const Value.absent(),
    this.subCenterName = const Value.absent(),
    this.facilityName = const Value.absent(),
    this.healthFacilityCode = const Value.absent(),
    this.talukaCode = const Value.absent(),
    this.talukaName = const Value.absent(),
    this.blockCode = const Value.absent(),
    this.blockName = const Value.absent(),
    this.districtCode = const Value.absent(),
    this.districtName = const Value.absent(),
    this.abhaCountDownloadStatus = const Value.absent(),
    this.stateCode = const Value.absent(),
    this.healthFacilityType = const Value.absent(),
  });
  VillageDetsCompanion.insert({
    this.id = const Value.absent(),
    this.villageCode = const Value.absent(),
    this.villageName = const Value.absent(),
    this.subCenterCode = const Value.absent(),
    this.vilagePopulation = const Value.absent(),
    this.eligibleCouple = const Value.absent(),
    this.estimatedPw = const Value.absent(),
    this.estimatedInfant = const Value.absent(),
    this.pchLandline = const Value.absent(),
    this.phcMob = const Value.absent(),
    this.fruName = const Value.absent(),
    this.fruLandline = const Value.absent(),
    this.fruMob = const Value.absent(),
    this.transportMob = const Value.absent(),
    this.transportLandline = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdOn = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.updatedOn = const Value.absent(),
    this.phcName = const Value.absent(),
    this.phcAddress = const Value.absent(),
    this.fruAddress = const Value.absent(),
    this.anmcount = const Value.absent(),
    this.ashacount = const Value.absent(),
    this.awwcount = const Value.absent(),
    this.mpwcount = const Value.absent(),
    this.add1 = const Value.absent(),
    this.add2 = const Value.absent(),
    this.villageEx1 = const Value.absent(),
    this.ecCount = const Value.absent(),
    this.ecTrackingCount = const Value.absent(),
    this.pwCount = const Value.absent(),
    this.pwMedicalCount = const Value.absent(),
    this.ancCount = const Value.absent(),
    this.deliveryCount = const Value.absent(),
    this.pncCount = const Value.absent(),
    this.infantCount = const Value.absent(),
    this.infantPncCount = const Value.absent(),
    this.childRegistrationCount = const Value.absent(),
    this.vaccinationCount = const Value.absent(),
    this.childMedicalCount = const Value.absent(),
    this.ecCountDownloadStatus = const Value.absent(),
    this.ecTrackingCountDownloadStatus = const Value.absent(),
    this.pwCountDownloadStatus = const Value.absent(),
    this.pwMedicalCountDownloadStatus = const Value.absent(),
    this.ancCountDownloadStatus = const Value.absent(),
    this.deliveryCountDownloadStatus = const Value.absent(),
    this.pncCountDownloadStatus = const Value.absent(),
    this.infantCountDownloadStatus = const Value.absent(),
    this.infantPncCountDownloadStatus = const Value.absent(),
    this.childRegCountDownloadStatus = const Value.absent(),
    this.vaccinationCountDownloadStatus = const Value.absent(),
    this.childMedicalCountDownloadStatus = const Value.absent(),
    this.fullDownloadStatus = const Value.absent(),
    this.subCenterName = const Value.absent(),
    this.facilityName = const Value.absent(),
    this.healthFacilityCode = const Value.absent(),
    this.talukaCode = const Value.absent(),
    this.talukaName = const Value.absent(),
    this.blockCode = const Value.absent(),
    this.blockName = const Value.absent(),
    this.districtCode = const Value.absent(),
    this.districtName = const Value.absent(),
    this.abhaCountDownloadStatus = const Value.absent(),
    this.stateCode = const Value.absent(),
    this.healthFacilityType = const Value.absent(),
  });
  static Insertable<VillageDet> custom({
    Expression<int>? id,
    Expression<String>? villageCode,
    Expression<String>? villageName,
    Expression<String>? subCenterCode,
    Expression<String>? vilagePopulation,
    Expression<int>? eligibleCouple,
    Expression<int>? estimatedPw,
    Expression<int>? estimatedInfant,
    Expression<String>? pchLandline,
    Expression<String>? phcMob,
    Expression<String>? fruName,
    Expression<String>? fruLandline,
    Expression<String>? fruMob,
    Expression<String>? transportMob,
    Expression<String>? transportLandline,
    Expression<String>? createdBy,
    Expression<String>? createdOn,
    Expression<String>? updatedBy,
    Expression<String>? updatedOn,
    Expression<String>? phcName,
    Expression<String>? phcAddress,
    Expression<String>? fruAddress,
    Expression<int>? anmcount,
    Expression<int>? ashacount,
    Expression<int>? awwcount,
    Expression<int>? mpwcount,
    Expression<String>? add1,
    Expression<String>? add2,
    Expression<String>? villageEx1,
    Expression<int>? ecCount,
    Expression<int>? ecTrackingCount,
    Expression<int>? pwCount,
    Expression<int>? pwMedicalCount,
    Expression<int>? ancCount,
    Expression<int>? deliveryCount,
    Expression<int>? pncCount,
    Expression<int>? infantCount,
    Expression<int>? infantPncCount,
    Expression<int>? childRegistrationCount,
    Expression<int>? vaccinationCount,
    Expression<int>? childMedicalCount,
    Expression<int>? ecCountDownloadStatus,
    Expression<int>? ecTrackingCountDownloadStatus,
    Expression<int>? pwCountDownloadStatus,
    Expression<int>? pwMedicalCountDownloadStatus,
    Expression<int>? ancCountDownloadStatus,
    Expression<int>? deliveryCountDownloadStatus,
    Expression<int>? pncCountDownloadStatus,
    Expression<int>? infantCountDownloadStatus,
    Expression<int>? infantPncCountDownloadStatus,
    Expression<int>? childRegCountDownloadStatus,
    Expression<int>? vaccinationCountDownloadStatus,
    Expression<int>? childMedicalCountDownloadStatus,
    Expression<int>? fullDownloadStatus,
    Expression<String>? subCenterName,
    Expression<String>? facilityName,
    Expression<String>? healthFacilityCode,
    Expression<String>? talukaCode,
    Expression<String>? talukaName,
    Expression<String>? blockCode,
    Expression<String>? blockName,
    Expression<String>? districtCode,
    Expression<String>? districtName,
    Expression<int>? abhaCountDownloadStatus,
    Expression<String>? stateCode,
    Expression<String>? healthFacilityType,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (villageCode != null) 'village_code': villageCode,
      if (villageName != null) 'village_name': villageName,
      if (subCenterCode != null) 'sub_center_code': subCenterCode,
      if (vilagePopulation != null) 'vilage_population': vilagePopulation,
      if (eligibleCouple != null) 'eligible_couple': eligibleCouple,
      if (estimatedPw != null) 'estimated_pw': estimatedPw,
      if (estimatedInfant != null) 'estimated_infant': estimatedInfant,
      if (pchLandline != null) 'pch_landline': pchLandline,
      if (phcMob != null) 'phc_mob': phcMob,
      if (fruName != null) 'fru_name': fruName,
      if (fruLandline != null) 'fru_landline': fruLandline,
      if (fruMob != null) 'fru_mob': fruMob,
      if (transportMob != null) 'transport_mob': transportMob,
      if (transportLandline != null) 'transport_landline': transportLandline,
      if (createdBy != null) 'created_by': createdBy,
      if (createdOn != null) 'created_on': createdOn,
      if (updatedBy != null) 'updated_by': updatedBy,
      if (updatedOn != null) 'updated_on': updatedOn,
      if (phcName != null) 'phc_name': phcName,
      if (phcAddress != null) 'phc_address': phcAddress,
      if (fruAddress != null) 'fru_address': fruAddress,
      if (anmcount != null) 'anmcount': anmcount,
      if (ashacount != null) 'ashacount': ashacount,
      if (awwcount != null) 'awwcount': awwcount,
      if (mpwcount != null) 'mpwcount': mpwcount,
      if (add1 != null) 'add1': add1,
      if (add2 != null) 'add2': add2,
      if (villageEx1 != null) 'village_ex1': villageEx1,
      if (ecCount != null) 'ec_count': ecCount,
      if (ecTrackingCount != null) 'ec_tracking_count': ecTrackingCount,
      if (pwCount != null) 'pw_count': pwCount,
      if (pwMedicalCount != null) 'pw_medical_count': pwMedicalCount,
      if (ancCount != null) 'anc_count': ancCount,
      if (deliveryCount != null) 'delivery_count': deliveryCount,
      if (pncCount != null) 'pnc_count': pncCount,
      if (infantCount != null) 'infant_count': infantCount,
      if (infantPncCount != null) 'infant_pnc_count': infantPncCount,
      if (childRegistrationCount != null)
        'child_registration_count': childRegistrationCount,
      if (vaccinationCount != null) 'vaccination_count': vaccinationCount,
      if (childMedicalCount != null) 'child_medical_count': childMedicalCount,
      if (ecCountDownloadStatus != null)
        'ec_count_download_status': ecCountDownloadStatus,
      if (ecTrackingCountDownloadStatus != null)
        'ec_tracking_count_download_status': ecTrackingCountDownloadStatus,
      if (pwCountDownloadStatus != null)
        'pw_count_download_status': pwCountDownloadStatus,
      if (pwMedicalCountDownloadStatus != null)
        'pw_medical_count_download_status': pwMedicalCountDownloadStatus,
      if (ancCountDownloadStatus != null)
        'anc_count_download_status': ancCountDownloadStatus,
      if (deliveryCountDownloadStatus != null)
        'delivery_count_download_status': deliveryCountDownloadStatus,
      if (pncCountDownloadStatus != null)
        'pnc_count_download_status': pncCountDownloadStatus,
      if (infantCountDownloadStatus != null)
        'infant_count_download_status': infantCountDownloadStatus,
      if (infantPncCountDownloadStatus != null)
        'infant_pnc_count_download_status': infantPncCountDownloadStatus,
      if (childRegCountDownloadStatus != null)
        'child_reg_count_download_status': childRegCountDownloadStatus,
      if (vaccinationCountDownloadStatus != null)
        'vaccination_count_download_status': vaccinationCountDownloadStatus,
      if (childMedicalCountDownloadStatus != null)
        'child_medical_count_download_status': childMedicalCountDownloadStatus,
      if (fullDownloadStatus != null)
        'full_download_status': fullDownloadStatus,
      if (subCenterName != null) 'sub_center_name': subCenterName,
      if (facilityName != null) 'Facility_Name': facilityName,
      if (healthFacilityCode != null) 'HealthFacilty_Code': healthFacilityCode,
      if (talukaCode != null) 'Taluka_Code': talukaCode,
      if (talukaName != null) 'Taluka_Name': talukaName,
      if (blockCode != null) 'BLOCK_CODE': blockCode,
      if (blockName != null) 'Block_NAME': blockName,
      if (districtCode != null) 'DISTRICT_CODE': districtCode,
      if (districtName != null) 'DISTRICT_NAME': districtName,
      if (abhaCountDownloadStatus != null)
        'abha_count_download_status': abhaCountDownloadStatus,
      if (stateCode != null) 'StateCode': stateCode,
      if (healthFacilityType != null) 'HealthFacilityType': healthFacilityType,
    });
  }

  VillageDetsCompanion copyWith({
    Value<int>? id,
    Value<String?>? villageCode,
    Value<String?>? villageName,
    Value<String?>? subCenterCode,
    Value<String?>? vilagePopulation,
    Value<int?>? eligibleCouple,
    Value<int?>? estimatedPw,
    Value<int?>? estimatedInfant,
    Value<String?>? pchLandline,
    Value<String?>? phcMob,
    Value<String?>? fruName,
    Value<String?>? fruLandline,
    Value<String?>? fruMob,
    Value<String?>? transportMob,
    Value<String?>? transportLandline,
    Value<String?>? createdBy,
    Value<String?>? createdOn,
    Value<String?>? updatedBy,
    Value<String?>? updatedOn,
    Value<String?>? phcName,
    Value<String?>? phcAddress,
    Value<String?>? fruAddress,
    Value<int?>? anmcount,
    Value<int?>? ashacount,
    Value<int?>? awwcount,
    Value<int?>? mpwcount,
    Value<String?>? add1,
    Value<String?>? add2,
    Value<String?>? villageEx1,
    Value<int>? ecCount,
    Value<int>? ecTrackingCount,
    Value<int>? pwCount,
    Value<int>? pwMedicalCount,
    Value<int>? ancCount,
    Value<int>? deliveryCount,
    Value<int>? pncCount,
    Value<int>? infantCount,
    Value<int>? infantPncCount,
    Value<int>? childRegistrationCount,
    Value<int>? vaccinationCount,
    Value<int>? childMedicalCount,
    Value<int>? ecCountDownloadStatus,
    Value<int>? ecTrackingCountDownloadStatus,
    Value<int>? pwCountDownloadStatus,
    Value<int>? pwMedicalCountDownloadStatus,
    Value<int>? ancCountDownloadStatus,
    Value<int>? deliveryCountDownloadStatus,
    Value<int>? pncCountDownloadStatus,
    Value<int>? infantCountDownloadStatus,
    Value<int>? infantPncCountDownloadStatus,
    Value<int>? childRegCountDownloadStatus,
    Value<int>? vaccinationCountDownloadStatus,
    Value<int>? childMedicalCountDownloadStatus,
    Value<int>? fullDownloadStatus,
    Value<String?>? subCenterName,
    Value<String?>? facilityName,
    Value<String?>? healthFacilityCode,
    Value<String?>? talukaCode,
    Value<String?>? talukaName,
    Value<String?>? blockCode,
    Value<String?>? blockName,
    Value<String?>? districtCode,
    Value<String?>? districtName,
    Value<int>? abhaCountDownloadStatus,
    Value<String?>? stateCode,
    Value<String?>? healthFacilityType,
  }) {
    return VillageDetsCompanion(
      id: id ?? this.id,
      villageCode: villageCode ?? this.villageCode,
      villageName: villageName ?? this.villageName,
      subCenterCode: subCenterCode ?? this.subCenterCode,
      vilagePopulation: vilagePopulation ?? this.vilagePopulation,
      eligibleCouple: eligibleCouple ?? this.eligibleCouple,
      estimatedPw: estimatedPw ?? this.estimatedPw,
      estimatedInfant: estimatedInfant ?? this.estimatedInfant,
      pchLandline: pchLandline ?? this.pchLandline,
      phcMob: phcMob ?? this.phcMob,
      fruName: fruName ?? this.fruName,
      fruLandline: fruLandline ?? this.fruLandline,
      fruMob: fruMob ?? this.fruMob,
      transportMob: transportMob ?? this.transportMob,
      transportLandline: transportLandline ?? this.transportLandline,
      createdBy: createdBy ?? this.createdBy,
      createdOn: createdOn ?? this.createdOn,
      updatedBy: updatedBy ?? this.updatedBy,
      updatedOn: updatedOn ?? this.updatedOn,
      phcName: phcName ?? this.phcName,
      phcAddress: phcAddress ?? this.phcAddress,
      fruAddress: fruAddress ?? this.fruAddress,
      anmcount: anmcount ?? this.anmcount,
      ashacount: ashacount ?? this.ashacount,
      awwcount: awwcount ?? this.awwcount,
      mpwcount: mpwcount ?? this.mpwcount,
      add1: add1 ?? this.add1,
      add2: add2 ?? this.add2,
      villageEx1: villageEx1 ?? this.villageEx1,
      ecCount: ecCount ?? this.ecCount,
      ecTrackingCount: ecTrackingCount ?? this.ecTrackingCount,
      pwCount: pwCount ?? this.pwCount,
      pwMedicalCount: pwMedicalCount ?? this.pwMedicalCount,
      ancCount: ancCount ?? this.ancCount,
      deliveryCount: deliveryCount ?? this.deliveryCount,
      pncCount: pncCount ?? this.pncCount,
      infantCount: infantCount ?? this.infantCount,
      infantPncCount: infantPncCount ?? this.infantPncCount,
      childRegistrationCount:
          childRegistrationCount ?? this.childRegistrationCount,
      vaccinationCount: vaccinationCount ?? this.vaccinationCount,
      childMedicalCount: childMedicalCount ?? this.childMedicalCount,
      ecCountDownloadStatus:
          ecCountDownloadStatus ?? this.ecCountDownloadStatus,
      ecTrackingCountDownloadStatus:
          ecTrackingCountDownloadStatus ?? this.ecTrackingCountDownloadStatus,
      pwCountDownloadStatus:
          pwCountDownloadStatus ?? this.pwCountDownloadStatus,
      pwMedicalCountDownloadStatus:
          pwMedicalCountDownloadStatus ?? this.pwMedicalCountDownloadStatus,
      ancCountDownloadStatus:
          ancCountDownloadStatus ?? this.ancCountDownloadStatus,
      deliveryCountDownloadStatus:
          deliveryCountDownloadStatus ?? this.deliveryCountDownloadStatus,
      pncCountDownloadStatus:
          pncCountDownloadStatus ?? this.pncCountDownloadStatus,
      infantCountDownloadStatus:
          infantCountDownloadStatus ?? this.infantCountDownloadStatus,
      infantPncCountDownloadStatus:
          infantPncCountDownloadStatus ?? this.infantPncCountDownloadStatus,
      childRegCountDownloadStatus:
          childRegCountDownloadStatus ?? this.childRegCountDownloadStatus,
      vaccinationCountDownloadStatus:
          vaccinationCountDownloadStatus ?? this.vaccinationCountDownloadStatus,
      childMedicalCountDownloadStatus:
          childMedicalCountDownloadStatus ??
          this.childMedicalCountDownloadStatus,
      fullDownloadStatus: fullDownloadStatus ?? this.fullDownloadStatus,
      subCenterName: subCenterName ?? this.subCenterName,
      facilityName: facilityName ?? this.facilityName,
      healthFacilityCode: healthFacilityCode ?? this.healthFacilityCode,
      talukaCode: talukaCode ?? this.talukaCode,
      talukaName: talukaName ?? this.talukaName,
      blockCode: blockCode ?? this.blockCode,
      blockName: blockName ?? this.blockName,
      districtCode: districtCode ?? this.districtCode,
      districtName: districtName ?? this.districtName,
      abhaCountDownloadStatus:
          abhaCountDownloadStatus ?? this.abhaCountDownloadStatus,
      stateCode: stateCode ?? this.stateCode,
      healthFacilityType: healthFacilityType ?? this.healthFacilityType,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (villageCode.present) {
      map['village_code'] = Variable<String>(villageCode.value);
    }
    if (villageName.present) {
      map['village_name'] = Variable<String>(villageName.value);
    }
    if (subCenterCode.present) {
      map['sub_center_code'] = Variable<String>(subCenterCode.value);
    }
    if (vilagePopulation.present) {
      map['vilage_population'] = Variable<String>(vilagePopulation.value);
    }
    if (eligibleCouple.present) {
      map['eligible_couple'] = Variable<int>(eligibleCouple.value);
    }
    if (estimatedPw.present) {
      map['estimated_pw'] = Variable<int>(estimatedPw.value);
    }
    if (estimatedInfant.present) {
      map['estimated_infant'] = Variable<int>(estimatedInfant.value);
    }
    if (pchLandline.present) {
      map['pch_landline'] = Variable<String>(pchLandline.value);
    }
    if (phcMob.present) {
      map['phc_mob'] = Variable<String>(phcMob.value);
    }
    if (fruName.present) {
      map['fru_name'] = Variable<String>(fruName.value);
    }
    if (fruLandline.present) {
      map['fru_landline'] = Variable<String>(fruLandline.value);
    }
    if (fruMob.present) {
      map['fru_mob'] = Variable<String>(fruMob.value);
    }
    if (transportMob.present) {
      map['transport_mob'] = Variable<String>(transportMob.value);
    }
    if (transportLandline.present) {
      map['transport_landline'] = Variable<String>(transportLandline.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (createdOn.present) {
      map['created_on'] = Variable<String>(createdOn.value);
    }
    if (updatedBy.present) {
      map['updated_by'] = Variable<String>(updatedBy.value);
    }
    if (updatedOn.present) {
      map['updated_on'] = Variable<String>(updatedOn.value);
    }
    if (phcName.present) {
      map['phc_name'] = Variable<String>(phcName.value);
    }
    if (phcAddress.present) {
      map['phc_address'] = Variable<String>(phcAddress.value);
    }
    if (fruAddress.present) {
      map['fru_address'] = Variable<String>(fruAddress.value);
    }
    if (anmcount.present) {
      map['anmcount'] = Variable<int>(anmcount.value);
    }
    if (ashacount.present) {
      map['ashacount'] = Variable<int>(ashacount.value);
    }
    if (awwcount.present) {
      map['awwcount'] = Variable<int>(awwcount.value);
    }
    if (mpwcount.present) {
      map['mpwcount'] = Variable<int>(mpwcount.value);
    }
    if (add1.present) {
      map['add1'] = Variable<String>(add1.value);
    }
    if (add2.present) {
      map['add2'] = Variable<String>(add2.value);
    }
    if (villageEx1.present) {
      map['village_ex1'] = Variable<String>(villageEx1.value);
    }
    if (ecCount.present) {
      map['ec_count'] = Variable<int>(ecCount.value);
    }
    if (ecTrackingCount.present) {
      map['ec_tracking_count'] = Variable<int>(ecTrackingCount.value);
    }
    if (pwCount.present) {
      map['pw_count'] = Variable<int>(pwCount.value);
    }
    if (pwMedicalCount.present) {
      map['pw_medical_count'] = Variable<int>(pwMedicalCount.value);
    }
    if (ancCount.present) {
      map['anc_count'] = Variable<int>(ancCount.value);
    }
    if (deliveryCount.present) {
      map['delivery_count'] = Variable<int>(deliveryCount.value);
    }
    if (pncCount.present) {
      map['pnc_count'] = Variable<int>(pncCount.value);
    }
    if (infantCount.present) {
      map['infant_count'] = Variable<int>(infantCount.value);
    }
    if (infantPncCount.present) {
      map['infant_pnc_count'] = Variable<int>(infantPncCount.value);
    }
    if (childRegistrationCount.present) {
      map['child_registration_count'] = Variable<int>(
        childRegistrationCount.value,
      );
    }
    if (vaccinationCount.present) {
      map['vaccination_count'] = Variable<int>(vaccinationCount.value);
    }
    if (childMedicalCount.present) {
      map['child_medical_count'] = Variable<int>(childMedicalCount.value);
    }
    if (ecCountDownloadStatus.present) {
      map['ec_count_download_status'] = Variable<int>(
        ecCountDownloadStatus.value,
      );
    }
    if (ecTrackingCountDownloadStatus.present) {
      map['ec_tracking_count_download_status'] = Variable<int>(
        ecTrackingCountDownloadStatus.value,
      );
    }
    if (pwCountDownloadStatus.present) {
      map['pw_count_download_status'] = Variable<int>(
        pwCountDownloadStatus.value,
      );
    }
    if (pwMedicalCountDownloadStatus.present) {
      map['pw_medical_count_download_status'] = Variable<int>(
        pwMedicalCountDownloadStatus.value,
      );
    }
    if (ancCountDownloadStatus.present) {
      map['anc_count_download_status'] = Variable<int>(
        ancCountDownloadStatus.value,
      );
    }
    if (deliveryCountDownloadStatus.present) {
      map['delivery_count_download_status'] = Variable<int>(
        deliveryCountDownloadStatus.value,
      );
    }
    if (pncCountDownloadStatus.present) {
      map['pnc_count_download_status'] = Variable<int>(
        pncCountDownloadStatus.value,
      );
    }
    if (infantCountDownloadStatus.present) {
      map['infant_count_download_status'] = Variable<int>(
        infantCountDownloadStatus.value,
      );
    }
    if (infantPncCountDownloadStatus.present) {
      map['infant_pnc_count_download_status'] = Variable<int>(
        infantPncCountDownloadStatus.value,
      );
    }
    if (childRegCountDownloadStatus.present) {
      map['child_reg_count_download_status'] = Variable<int>(
        childRegCountDownloadStatus.value,
      );
    }
    if (vaccinationCountDownloadStatus.present) {
      map['vaccination_count_download_status'] = Variable<int>(
        vaccinationCountDownloadStatus.value,
      );
    }
    if (childMedicalCountDownloadStatus.present) {
      map['child_medical_count_download_status'] = Variable<int>(
        childMedicalCountDownloadStatus.value,
      );
    }
    if (fullDownloadStatus.present) {
      map['full_download_status'] = Variable<int>(fullDownloadStatus.value);
    }
    if (subCenterName.present) {
      map['sub_center_name'] = Variable<String>(subCenterName.value);
    }
    if (facilityName.present) {
      map['Facility_Name'] = Variable<String>(facilityName.value);
    }
    if (healthFacilityCode.present) {
      map['HealthFacilty_Code'] = Variable<String>(healthFacilityCode.value);
    }
    if (talukaCode.present) {
      map['Taluka_Code'] = Variable<String>(talukaCode.value);
    }
    if (talukaName.present) {
      map['Taluka_Name'] = Variable<String>(talukaName.value);
    }
    if (blockCode.present) {
      map['BLOCK_CODE'] = Variable<String>(blockCode.value);
    }
    if (blockName.present) {
      map['Block_NAME'] = Variable<String>(blockName.value);
    }
    if (districtCode.present) {
      map['DISTRICT_CODE'] = Variable<String>(districtCode.value);
    }
    if (districtName.present) {
      map['DISTRICT_NAME'] = Variable<String>(districtName.value);
    }
    if (abhaCountDownloadStatus.present) {
      map['abha_count_download_status'] = Variable<int>(
        abhaCountDownloadStatus.value,
      );
    }
    if (stateCode.present) {
      map['StateCode'] = Variable<String>(stateCode.value);
    }
    if (healthFacilityType.present) {
      map['HealthFacilityType'] = Variable<String>(healthFacilityType.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VillageDetsCompanion(')
          ..write('id: $id, ')
          ..write('villageCode: $villageCode, ')
          ..write('villageName: $villageName, ')
          ..write('subCenterCode: $subCenterCode, ')
          ..write('vilagePopulation: $vilagePopulation, ')
          ..write('eligibleCouple: $eligibleCouple, ')
          ..write('estimatedPw: $estimatedPw, ')
          ..write('estimatedInfant: $estimatedInfant, ')
          ..write('pchLandline: $pchLandline, ')
          ..write('phcMob: $phcMob, ')
          ..write('fruName: $fruName, ')
          ..write('fruLandline: $fruLandline, ')
          ..write('fruMob: $fruMob, ')
          ..write('transportMob: $transportMob, ')
          ..write('transportLandline: $transportLandline, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdOn: $createdOn, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('updatedOn: $updatedOn, ')
          ..write('phcName: $phcName, ')
          ..write('phcAddress: $phcAddress, ')
          ..write('fruAddress: $fruAddress, ')
          ..write('anmcount: $anmcount, ')
          ..write('ashacount: $ashacount, ')
          ..write('awwcount: $awwcount, ')
          ..write('mpwcount: $mpwcount, ')
          ..write('add1: $add1, ')
          ..write('add2: $add2, ')
          ..write('villageEx1: $villageEx1, ')
          ..write('ecCount: $ecCount, ')
          ..write('ecTrackingCount: $ecTrackingCount, ')
          ..write('pwCount: $pwCount, ')
          ..write('pwMedicalCount: $pwMedicalCount, ')
          ..write('ancCount: $ancCount, ')
          ..write('deliveryCount: $deliveryCount, ')
          ..write('pncCount: $pncCount, ')
          ..write('infantCount: $infantCount, ')
          ..write('infantPncCount: $infantPncCount, ')
          ..write('childRegistrationCount: $childRegistrationCount, ')
          ..write('vaccinationCount: $vaccinationCount, ')
          ..write('childMedicalCount: $childMedicalCount, ')
          ..write('ecCountDownloadStatus: $ecCountDownloadStatus, ')
          ..write(
            'ecTrackingCountDownloadStatus: $ecTrackingCountDownloadStatus, ',
          )
          ..write('pwCountDownloadStatus: $pwCountDownloadStatus, ')
          ..write(
            'pwMedicalCountDownloadStatus: $pwMedicalCountDownloadStatus, ',
          )
          ..write('ancCountDownloadStatus: $ancCountDownloadStatus, ')
          ..write('deliveryCountDownloadStatus: $deliveryCountDownloadStatus, ')
          ..write('pncCountDownloadStatus: $pncCountDownloadStatus, ')
          ..write('infantCountDownloadStatus: $infantCountDownloadStatus, ')
          ..write(
            'infantPncCountDownloadStatus: $infantPncCountDownloadStatus, ',
          )
          ..write('childRegCountDownloadStatus: $childRegCountDownloadStatus, ')
          ..write(
            'vaccinationCountDownloadStatus: $vaccinationCountDownloadStatus, ',
          )
          ..write(
            'childMedicalCountDownloadStatus: $childMedicalCountDownloadStatus, ',
          )
          ..write('fullDownloadStatus: $fullDownloadStatus, ')
          ..write('subCenterName: $subCenterName, ')
          ..write('facilityName: $facilityName, ')
          ..write('healthFacilityCode: $healthFacilityCode, ')
          ..write('talukaCode: $talukaCode, ')
          ..write('talukaName: $talukaName, ')
          ..write('blockCode: $blockCode, ')
          ..write('blockName: $blockName, ')
          ..write('districtCode: $districtCode, ')
          ..write('districtName: $districtName, ')
          ..write('abhaCountDownloadStatus: $abhaCountDownloadStatus, ')
          ..write('stateCode: $stateCode, ')
          ..write('healthFacilityType: $healthFacilityType')
          ..write(')'))
        .toString();
  }
}

class $AshaDetailsTable extends AshaDetails
    with TableInfo<$AshaDetailsTable, AshaDetail> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AshaDetailsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _villageCodeMeta = const VerificationMeta(
    'villageCode',
  );
  @override
  late final GeneratedColumn<int> villageCode = GeneratedColumn<int>(
    'village_code',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _villageNameMeta = const VerificationMeta(
    'villageName',
  );
  @override
  late final GeneratedColumn<String> villageName = GeneratedColumn<String>(
    'village_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ashaNameMeta = const VerificationMeta(
    'ashaName',
  );
  @override
  late final GeneratedColumn<String> ashaName = GeneratedColumn<String>(
    'asha_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ashaMobMeta = const VerificationMeta(
    'ashaMob',
  );
  @override
  late final GeneratedColumn<int> ashaMob = GeneratedColumn<int>(
    'asha_mob',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ashaCodeMeta = const VerificationMeta(
    'ashaCode',
  );
  @override
  late final GeneratedColumn<int> ashaCode = GeneratedColumn<int>(
    'asha_code',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ashaEx1Meta = const VerificationMeta(
    'ashaEx1',
  );
  @override
  late final GeneratedColumn<String> ashaEx1 = GeneratedColumn<String>(
    'asha_ex1',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    villageCode,
    villageName,
    ashaName,
    ashaMob,
    ashaCode,
    ashaEx1,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'asha_details';
  @override
  VerificationContext validateIntegrity(
    Insertable<AshaDetail> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('village_code')) {
      context.handle(
        _villageCodeMeta,
        villageCode.isAcceptableOrUnknown(
          data['village_code']!,
          _villageCodeMeta,
        ),
      );
    }
    if (data.containsKey('village_name')) {
      context.handle(
        _villageNameMeta,
        villageName.isAcceptableOrUnknown(
          data['village_name']!,
          _villageNameMeta,
        ),
      );
    }
    if (data.containsKey('asha_name')) {
      context.handle(
        _ashaNameMeta,
        ashaName.isAcceptableOrUnknown(data['asha_name']!, _ashaNameMeta),
      );
    }
    if (data.containsKey('asha_mob')) {
      context.handle(
        _ashaMobMeta,
        ashaMob.isAcceptableOrUnknown(data['asha_mob']!, _ashaMobMeta),
      );
    }
    if (data.containsKey('asha_code')) {
      context.handle(
        _ashaCodeMeta,
        ashaCode.isAcceptableOrUnknown(data['asha_code']!, _ashaCodeMeta),
      );
    }
    if (data.containsKey('asha_ex1')) {
      context.handle(
        _ashaEx1Meta,
        ashaEx1.isAcceptableOrUnknown(data['asha_ex1']!, _ashaEx1Meta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  AshaDetail map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AshaDetail(
      villageCode: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}village_code'],
      ),
      villageName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}village_name'],
      ),
      ashaName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}asha_name'],
      ),
      ashaMob: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}asha_mob'],
      ),
      ashaCode: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}asha_code'],
      ),
      ashaEx1: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}asha_ex1'],
      ),
    );
  }

  @override
  $AshaDetailsTable createAlias(String alias) {
    return $AshaDetailsTable(attachedDatabase, alias);
  }
}

class AshaDetail extends DataClass implements Insertable<AshaDetail> {
  final int? villageCode;
  final String? villageName;
  final String? ashaName;
  final int? ashaMob;
  final int? ashaCode;
  final String? ashaEx1;
  const AshaDetail({
    this.villageCode,
    this.villageName,
    this.ashaName,
    this.ashaMob,
    this.ashaCode,
    this.ashaEx1,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || villageCode != null) {
      map['village_code'] = Variable<int>(villageCode);
    }
    if (!nullToAbsent || villageName != null) {
      map['village_name'] = Variable<String>(villageName);
    }
    if (!nullToAbsent || ashaName != null) {
      map['asha_name'] = Variable<String>(ashaName);
    }
    if (!nullToAbsent || ashaMob != null) {
      map['asha_mob'] = Variable<int>(ashaMob);
    }
    if (!nullToAbsent || ashaCode != null) {
      map['asha_code'] = Variable<int>(ashaCode);
    }
    if (!nullToAbsent || ashaEx1 != null) {
      map['asha_ex1'] = Variable<String>(ashaEx1);
    }
    return map;
  }

  AshaDetailsCompanion toCompanion(bool nullToAbsent) {
    return AshaDetailsCompanion(
      villageCode: villageCode == null && nullToAbsent
          ? const Value.absent()
          : Value(villageCode),
      villageName: villageName == null && nullToAbsent
          ? const Value.absent()
          : Value(villageName),
      ashaName: ashaName == null && nullToAbsent
          ? const Value.absent()
          : Value(ashaName),
      ashaMob: ashaMob == null && nullToAbsent
          ? const Value.absent()
          : Value(ashaMob),
      ashaCode: ashaCode == null && nullToAbsent
          ? const Value.absent()
          : Value(ashaCode),
      ashaEx1: ashaEx1 == null && nullToAbsent
          ? const Value.absent()
          : Value(ashaEx1),
    );
  }

  factory AshaDetail.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AshaDetail(
      villageCode: serializer.fromJson<int?>(json['villageCode']),
      villageName: serializer.fromJson<String?>(json['villageName']),
      ashaName: serializer.fromJson<String?>(json['ashaName']),
      ashaMob: serializer.fromJson<int?>(json['ashaMob']),
      ashaCode: serializer.fromJson<int?>(json['ashaCode']),
      ashaEx1: serializer.fromJson<String?>(json['ashaEx1']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'villageCode': serializer.toJson<int?>(villageCode),
      'villageName': serializer.toJson<String?>(villageName),
      'ashaName': serializer.toJson<String?>(ashaName),
      'ashaMob': serializer.toJson<int?>(ashaMob),
      'ashaCode': serializer.toJson<int?>(ashaCode),
      'ashaEx1': serializer.toJson<String?>(ashaEx1),
    };
  }

  AshaDetail copyWith({
    Value<int?> villageCode = const Value.absent(),
    Value<String?> villageName = const Value.absent(),
    Value<String?> ashaName = const Value.absent(),
    Value<int?> ashaMob = const Value.absent(),
    Value<int?> ashaCode = const Value.absent(),
    Value<String?> ashaEx1 = const Value.absent(),
  }) => AshaDetail(
    villageCode: villageCode.present ? villageCode.value : this.villageCode,
    villageName: villageName.present ? villageName.value : this.villageName,
    ashaName: ashaName.present ? ashaName.value : this.ashaName,
    ashaMob: ashaMob.present ? ashaMob.value : this.ashaMob,
    ashaCode: ashaCode.present ? ashaCode.value : this.ashaCode,
    ashaEx1: ashaEx1.present ? ashaEx1.value : this.ashaEx1,
  );
  AshaDetail copyWithCompanion(AshaDetailsCompanion data) {
    return AshaDetail(
      villageCode: data.villageCode.present
          ? data.villageCode.value
          : this.villageCode,
      villageName: data.villageName.present
          ? data.villageName.value
          : this.villageName,
      ashaName: data.ashaName.present ? data.ashaName.value : this.ashaName,
      ashaMob: data.ashaMob.present ? data.ashaMob.value : this.ashaMob,
      ashaCode: data.ashaCode.present ? data.ashaCode.value : this.ashaCode,
      ashaEx1: data.ashaEx1.present ? data.ashaEx1.value : this.ashaEx1,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AshaDetail(')
          ..write('villageCode: $villageCode, ')
          ..write('villageName: $villageName, ')
          ..write('ashaName: $ashaName, ')
          ..write('ashaMob: $ashaMob, ')
          ..write('ashaCode: $ashaCode, ')
          ..write('ashaEx1: $ashaEx1')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    villageCode,
    villageName,
    ashaName,
    ashaMob,
    ashaCode,
    ashaEx1,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AshaDetail &&
          other.villageCode == this.villageCode &&
          other.villageName == this.villageName &&
          other.ashaName == this.ashaName &&
          other.ashaMob == this.ashaMob &&
          other.ashaCode == this.ashaCode &&
          other.ashaEx1 == this.ashaEx1);
}

class AshaDetailsCompanion extends UpdateCompanion<AshaDetail> {
  final Value<int?> villageCode;
  final Value<String?> villageName;
  final Value<String?> ashaName;
  final Value<int?> ashaMob;
  final Value<int?> ashaCode;
  final Value<String?> ashaEx1;
  final Value<int> rowid;
  const AshaDetailsCompanion({
    this.villageCode = const Value.absent(),
    this.villageName = const Value.absent(),
    this.ashaName = const Value.absent(),
    this.ashaMob = const Value.absent(),
    this.ashaCode = const Value.absent(),
    this.ashaEx1 = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AshaDetailsCompanion.insert({
    this.villageCode = const Value.absent(),
    this.villageName = const Value.absent(),
    this.ashaName = const Value.absent(),
    this.ashaMob = const Value.absent(),
    this.ashaCode = const Value.absent(),
    this.ashaEx1 = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  static Insertable<AshaDetail> custom({
    Expression<int>? villageCode,
    Expression<String>? villageName,
    Expression<String>? ashaName,
    Expression<int>? ashaMob,
    Expression<int>? ashaCode,
    Expression<String>? ashaEx1,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (villageCode != null) 'village_code': villageCode,
      if (villageName != null) 'village_name': villageName,
      if (ashaName != null) 'asha_name': ashaName,
      if (ashaMob != null) 'asha_mob': ashaMob,
      if (ashaCode != null) 'asha_code': ashaCode,
      if (ashaEx1 != null) 'asha_ex1': ashaEx1,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AshaDetailsCompanion copyWith({
    Value<int?>? villageCode,
    Value<String?>? villageName,
    Value<String?>? ashaName,
    Value<int?>? ashaMob,
    Value<int?>? ashaCode,
    Value<String?>? ashaEx1,
    Value<int>? rowid,
  }) {
    return AshaDetailsCompanion(
      villageCode: villageCode ?? this.villageCode,
      villageName: villageName ?? this.villageName,
      ashaName: ashaName ?? this.ashaName,
      ashaMob: ashaMob ?? this.ashaMob,
      ashaCode: ashaCode ?? this.ashaCode,
      ashaEx1: ashaEx1 ?? this.ashaEx1,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (villageCode.present) {
      map['village_code'] = Variable<int>(villageCode.value);
    }
    if (villageName.present) {
      map['village_name'] = Variable<String>(villageName.value);
    }
    if (ashaName.present) {
      map['asha_name'] = Variable<String>(ashaName.value);
    }
    if (ashaMob.present) {
      map['asha_mob'] = Variable<int>(ashaMob.value);
    }
    if (ashaCode.present) {
      map['asha_code'] = Variable<int>(ashaCode.value);
    }
    if (ashaEx1.present) {
      map['asha_ex1'] = Variable<String>(ashaEx1.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AshaDetailsCompanion(')
          ..write('villageCode: $villageCode, ')
          ..write('villageName: $villageName, ')
          ..write('ashaName: $ashaName, ')
          ..write('ashaMob: $ashaMob, ')
          ..write('ashaCode: $ashaCode, ')
          ..write('ashaEx1: $ashaEx1, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VillagesTable extends Villages with TableInfo<$VillagesTable, Village> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VillagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _distCdMeta = const VerificationMeta('distCd');
  @override
  late final GeneratedColumn<String> distCd = GeneratedColumn<String>(
    'DIST_CD',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _talCdMeta = const VerificationMeta('talCd');
  @override
  late final GeneratedColumn<String> talCd = GeneratedColumn<String>(
    'TAL_CD',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phcCdMeta = const VerificationMeta('phcCd');
  @override
  late final GeneratedColumn<String> phcCd = GeneratedColumn<String>(
    'PHC_CD',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _subPhcCdMeta = const VerificationMeta(
    'subPhcCd',
  );
  @override
  late final GeneratedColumn<String> subPhcCd = GeneratedColumn<String>(
    'SUBPHC_CD',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _villageCdMeta = const VerificationMeta(
    'villageCd',
  );
  @override
  late final GeneratedColumn<String> villageCd = GeneratedColumn<String>(
    'VILLAGE_CD',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameEMeta = const VerificationMeta('nameE');
  @override
  late final GeneratedColumn<String> nameE = GeneratedColumn<String>(
    'name_e',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _villages1Meta = const VerificationMeta(
    'villages1',
  );
  @override
  late final GeneratedColumn<String> villages1 = GeneratedColumn<String>(
    'villages1',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stateCodeMeta = const VerificationMeta(
    'stateCode',
  );
  @override
  late final GeneratedColumn<String> stateCode = GeneratedColumn<String>(
    'StateCode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _healthFacilityTypeMeta =
      const VerificationMeta('healthFacilityType');
  @override
  late final GeneratedColumn<String> healthFacilityType =
      GeneratedColumn<String>(
        'HealthFacilityType',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [
    distCd,
    talCd,
    phcCd,
    subPhcCd,
    villageCd,
    nameE,
    villages1,
    stateCode,
    healthFacilityType,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'villages';
  @override
  VerificationContext validateIntegrity(
    Insertable<Village> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('DIST_CD')) {
      context.handle(
        _distCdMeta,
        distCd.isAcceptableOrUnknown(data['DIST_CD']!, _distCdMeta),
      );
    } else if (isInserting) {
      context.missing(_distCdMeta);
    }
    if (data.containsKey('TAL_CD')) {
      context.handle(
        _talCdMeta,
        talCd.isAcceptableOrUnknown(data['TAL_CD']!, _talCdMeta),
      );
    } else if (isInserting) {
      context.missing(_talCdMeta);
    }
    if (data.containsKey('PHC_CD')) {
      context.handle(
        _phcCdMeta,
        phcCd.isAcceptableOrUnknown(data['PHC_CD']!, _phcCdMeta),
      );
    } else if (isInserting) {
      context.missing(_phcCdMeta);
    }
    if (data.containsKey('SUBPHC_CD')) {
      context.handle(
        _subPhcCdMeta,
        subPhcCd.isAcceptableOrUnknown(data['SUBPHC_CD']!, _subPhcCdMeta),
      );
    } else if (isInserting) {
      context.missing(_subPhcCdMeta);
    }
    if (data.containsKey('VILLAGE_CD')) {
      context.handle(
        _villageCdMeta,
        villageCd.isAcceptableOrUnknown(data['VILLAGE_CD']!, _villageCdMeta),
      );
    } else if (isInserting) {
      context.missing(_villageCdMeta);
    }
    if (data.containsKey('name_e')) {
      context.handle(
        _nameEMeta,
        nameE.isAcceptableOrUnknown(data['name_e']!, _nameEMeta),
      );
    } else if (isInserting) {
      context.missing(_nameEMeta);
    }
    if (data.containsKey('villages1')) {
      context.handle(
        _villages1Meta,
        villages1.isAcceptableOrUnknown(data['villages1']!, _villages1Meta),
      );
    } else if (isInserting) {
      context.missing(_villages1Meta);
    }
    if (data.containsKey('StateCode')) {
      context.handle(
        _stateCodeMeta,
        stateCode.isAcceptableOrUnknown(data['StateCode']!, _stateCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_stateCodeMeta);
    }
    if (data.containsKey('HealthFacilityType')) {
      context.handle(
        _healthFacilityTypeMeta,
        healthFacilityType.isAcceptableOrUnknown(
          data['HealthFacilityType']!,
          _healthFacilityTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_healthFacilityTypeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {villageCd};
  @override
  Village map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Village(
      distCd: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}DIST_CD'],
      )!,
      talCd: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}TAL_CD'],
      )!,
      phcCd: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}PHC_CD'],
      )!,
      subPhcCd: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}SUBPHC_CD'],
      )!,
      villageCd: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}VILLAGE_CD'],
      )!,
      nameE: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_e'],
      )!,
      villages1: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}villages1'],
      )!,
      stateCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}StateCode'],
      )!,
      healthFacilityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}HealthFacilityType'],
      )!,
    );
  }

  @override
  $VillagesTable createAlias(String alias) {
    return $VillagesTable(attachedDatabase, alias);
  }
}

class Village extends DataClass implements Insertable<Village> {
  final String distCd;
  final String talCd;
  final String phcCd;
  final String subPhcCd;
  final String villageCd;
  final String nameE;
  final String villages1;
  final String stateCode;
  final String healthFacilityType;
  const Village({
    required this.distCd,
    required this.talCd,
    required this.phcCd,
    required this.subPhcCd,
    required this.villageCd,
    required this.nameE,
    required this.villages1,
    required this.stateCode,
    required this.healthFacilityType,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['DIST_CD'] = Variable<String>(distCd);
    map['TAL_CD'] = Variable<String>(talCd);
    map['PHC_CD'] = Variable<String>(phcCd);
    map['SUBPHC_CD'] = Variable<String>(subPhcCd);
    map['VILLAGE_CD'] = Variable<String>(villageCd);
    map['name_e'] = Variable<String>(nameE);
    map['villages1'] = Variable<String>(villages1);
    map['StateCode'] = Variable<String>(stateCode);
    map['HealthFacilityType'] = Variable<String>(healthFacilityType);
    return map;
  }

  VillagesCompanion toCompanion(bool nullToAbsent) {
    return VillagesCompanion(
      distCd: Value(distCd),
      talCd: Value(talCd),
      phcCd: Value(phcCd),
      subPhcCd: Value(subPhcCd),
      villageCd: Value(villageCd),
      nameE: Value(nameE),
      villages1: Value(villages1),
      stateCode: Value(stateCode),
      healthFacilityType: Value(healthFacilityType),
    );
  }

  factory Village.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Village(
      distCd: serializer.fromJson<String>(json['distCd']),
      talCd: serializer.fromJson<String>(json['talCd']),
      phcCd: serializer.fromJson<String>(json['phcCd']),
      subPhcCd: serializer.fromJson<String>(json['subPhcCd']),
      villageCd: serializer.fromJson<String>(json['villageCd']),
      nameE: serializer.fromJson<String>(json['nameE']),
      villages1: serializer.fromJson<String>(json['villages1']),
      stateCode: serializer.fromJson<String>(json['stateCode']),
      healthFacilityType: serializer.fromJson<String>(
        json['healthFacilityType'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'distCd': serializer.toJson<String>(distCd),
      'talCd': serializer.toJson<String>(talCd),
      'phcCd': serializer.toJson<String>(phcCd),
      'subPhcCd': serializer.toJson<String>(subPhcCd),
      'villageCd': serializer.toJson<String>(villageCd),
      'nameE': serializer.toJson<String>(nameE),
      'villages1': serializer.toJson<String>(villages1),
      'stateCode': serializer.toJson<String>(stateCode),
      'healthFacilityType': serializer.toJson<String>(healthFacilityType),
    };
  }

  Village copyWith({
    String? distCd,
    String? talCd,
    String? phcCd,
    String? subPhcCd,
    String? villageCd,
    String? nameE,
    String? villages1,
    String? stateCode,
    String? healthFacilityType,
  }) => Village(
    distCd: distCd ?? this.distCd,
    talCd: talCd ?? this.talCd,
    phcCd: phcCd ?? this.phcCd,
    subPhcCd: subPhcCd ?? this.subPhcCd,
    villageCd: villageCd ?? this.villageCd,
    nameE: nameE ?? this.nameE,
    villages1: villages1 ?? this.villages1,
    stateCode: stateCode ?? this.stateCode,
    healthFacilityType: healthFacilityType ?? this.healthFacilityType,
  );
  Village copyWithCompanion(VillagesCompanion data) {
    return Village(
      distCd: data.distCd.present ? data.distCd.value : this.distCd,
      talCd: data.talCd.present ? data.talCd.value : this.talCd,
      phcCd: data.phcCd.present ? data.phcCd.value : this.phcCd,
      subPhcCd: data.subPhcCd.present ? data.subPhcCd.value : this.subPhcCd,
      villageCd: data.villageCd.present ? data.villageCd.value : this.villageCd,
      nameE: data.nameE.present ? data.nameE.value : this.nameE,
      villages1: data.villages1.present ? data.villages1.value : this.villages1,
      stateCode: data.stateCode.present ? data.stateCode.value : this.stateCode,
      healthFacilityType: data.healthFacilityType.present
          ? data.healthFacilityType.value
          : this.healthFacilityType,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Village(')
          ..write('distCd: $distCd, ')
          ..write('talCd: $talCd, ')
          ..write('phcCd: $phcCd, ')
          ..write('subPhcCd: $subPhcCd, ')
          ..write('villageCd: $villageCd, ')
          ..write('nameE: $nameE, ')
          ..write('villages1: $villages1, ')
          ..write('stateCode: $stateCode, ')
          ..write('healthFacilityType: $healthFacilityType')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    distCd,
    talCd,
    phcCd,
    subPhcCd,
    villageCd,
    nameE,
    villages1,
    stateCode,
    healthFacilityType,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Village &&
          other.distCd == this.distCd &&
          other.talCd == this.talCd &&
          other.phcCd == this.phcCd &&
          other.subPhcCd == this.subPhcCd &&
          other.villageCd == this.villageCd &&
          other.nameE == this.nameE &&
          other.villages1 == this.villages1 &&
          other.stateCode == this.stateCode &&
          other.healthFacilityType == this.healthFacilityType);
}

class VillagesCompanion extends UpdateCompanion<Village> {
  final Value<String> distCd;
  final Value<String> talCd;
  final Value<String> phcCd;
  final Value<String> subPhcCd;
  final Value<String> villageCd;
  final Value<String> nameE;
  final Value<String> villages1;
  final Value<String> stateCode;
  final Value<String> healthFacilityType;
  final Value<int> rowid;
  const VillagesCompanion({
    this.distCd = const Value.absent(),
    this.talCd = const Value.absent(),
    this.phcCd = const Value.absent(),
    this.subPhcCd = const Value.absent(),
    this.villageCd = const Value.absent(),
    this.nameE = const Value.absent(),
    this.villages1 = const Value.absent(),
    this.stateCode = const Value.absent(),
    this.healthFacilityType = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VillagesCompanion.insert({
    required String distCd,
    required String talCd,
    required String phcCd,
    required String subPhcCd,
    required String villageCd,
    required String nameE,
    required String villages1,
    required String stateCode,
    required String healthFacilityType,
    this.rowid = const Value.absent(),
  }) : distCd = Value(distCd),
       talCd = Value(talCd),
       phcCd = Value(phcCd),
       subPhcCd = Value(subPhcCd),
       villageCd = Value(villageCd),
       nameE = Value(nameE),
       villages1 = Value(villages1),
       stateCode = Value(stateCode),
       healthFacilityType = Value(healthFacilityType);
  static Insertable<Village> custom({
    Expression<String>? distCd,
    Expression<String>? talCd,
    Expression<String>? phcCd,
    Expression<String>? subPhcCd,
    Expression<String>? villageCd,
    Expression<String>? nameE,
    Expression<String>? villages1,
    Expression<String>? stateCode,
    Expression<String>? healthFacilityType,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (distCd != null) 'DIST_CD': distCd,
      if (talCd != null) 'TAL_CD': talCd,
      if (phcCd != null) 'PHC_CD': phcCd,
      if (subPhcCd != null) 'SUBPHC_CD': subPhcCd,
      if (villageCd != null) 'VILLAGE_CD': villageCd,
      if (nameE != null) 'name_e': nameE,
      if (villages1 != null) 'villages1': villages1,
      if (stateCode != null) 'StateCode': stateCode,
      if (healthFacilityType != null) 'HealthFacilityType': healthFacilityType,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VillagesCompanion copyWith({
    Value<String>? distCd,
    Value<String>? talCd,
    Value<String>? phcCd,
    Value<String>? subPhcCd,
    Value<String>? villageCd,
    Value<String>? nameE,
    Value<String>? villages1,
    Value<String>? stateCode,
    Value<String>? healthFacilityType,
    Value<int>? rowid,
  }) {
    return VillagesCompanion(
      distCd: distCd ?? this.distCd,
      talCd: talCd ?? this.talCd,
      phcCd: phcCd ?? this.phcCd,
      subPhcCd: subPhcCd ?? this.subPhcCd,
      villageCd: villageCd ?? this.villageCd,
      nameE: nameE ?? this.nameE,
      villages1: villages1 ?? this.villages1,
      stateCode: stateCode ?? this.stateCode,
      healthFacilityType: healthFacilityType ?? this.healthFacilityType,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (distCd.present) {
      map['DIST_CD'] = Variable<String>(distCd.value);
    }
    if (talCd.present) {
      map['TAL_CD'] = Variable<String>(talCd.value);
    }
    if (phcCd.present) {
      map['PHC_CD'] = Variable<String>(phcCd.value);
    }
    if (subPhcCd.present) {
      map['SUBPHC_CD'] = Variable<String>(subPhcCd.value);
    }
    if (villageCd.present) {
      map['VILLAGE_CD'] = Variable<String>(villageCd.value);
    }
    if (nameE.present) {
      map['name_e'] = Variable<String>(nameE.value);
    }
    if (villages1.present) {
      map['villages1'] = Variable<String>(villages1.value);
    }
    if (stateCode.present) {
      map['StateCode'] = Variable<String>(stateCode.value);
    }
    if (healthFacilityType.present) {
      map['HealthFacilityType'] = Variable<String>(healthFacilityType.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VillagesCompanion(')
          ..write('distCd: $distCd, ')
          ..write('talCd: $talCd, ')
          ..write('phcCd: $phcCd, ')
          ..write('subPhcCd: $subPhcCd, ')
          ..write('villageCd: $villageCd, ')
          ..write('nameE: $nameE, ')
          ..write('villages1: $villages1, ')
          ..write('stateCode: $stateCode, ')
          ..write('healthFacilityType: $healthFacilityType, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HealthSubFacilityTable extends HealthSubFacility
    with TableInfo<$HealthSubFacilityTable, HealthSubFacilityData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HealthSubFacilityTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _sidMeta = const VerificationMeta('sid');
  @override
  late final GeneratedColumn<int> sid = GeneratedColumn<int>(
    'sid',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameEMeta = const VerificationMeta('nameE');
  @override
  late final GeneratedColumn<String> nameE = GeneratedColumn<String>(
    'name_e',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameGMeta = const VerificationMeta('nameG');
  @override
  late final GeneratedColumn<String> nameG = GeneratedColumn<String>(
    'name_g',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pidMeta = const VerificationMeta('pid');
  @override
  late final GeneratedColumn<String> pid = GeneratedColumn<String>(
    'pid',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tCodeMeta = const VerificationMeta('tCode');
  @override
  late final GeneratedColumn<String> tCode = GeneratedColumn<String>(
    't_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dCodeMeta = const VerificationMeta('dCode');
  @override
  late final GeneratedColumn<String> dCode = GeneratedColumn<String>(
    'd_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _code16Meta = const VerificationMeta('code16');
  @override
  late final GeneratedColumn<String> code16 = GeneratedColumn<String>(
    'code_16',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _phyVcodeMeta = const VerificationMeta(
    'phyVcode',
  );
  @override
  late final GeneratedColumn<String> phyVcode = GeneratedColumn<String>(
    'phy_vcode',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isTribleMeta = const VerificationMeta(
    'isTrible',
  );
  @override
  late final GeneratedColumn<String> isTrible = GeneratedColumn<String>(
    'is_trible',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isNotionalMeta = const VerificationMeta(
    'isNotional',
  );
  @override
  late final GeneratedColumn<String> isNotional = GeneratedColumn<String>(
    'is_notional',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _subfacilityEx1Meta = const VerificationMeta(
    'subfacilityEx1',
  );
  @override
  late final GeneratedColumn<String> subfacilityEx1 = GeneratedColumn<String>(
    'subfacility_ex1',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _subHfrIdMeta = const VerificationMeta(
    'subHfrId',
  );
  @override
  late final GeneratedColumn<String> subHfrId = GeneratedColumn<String>(
    'SUB_HFR_ID',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    sid,
    nameE,
    nameG,
    pid,
    tCode,
    dCode,
    code16,
    phyVcode,
    isTrible,
    isNotional,
    subfacilityEx1,
    subHfrId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'healthsubfaclility';
  @override
  VerificationContext validateIntegrity(
    Insertable<HealthSubFacilityData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sid')) {
      context.handle(
        _sidMeta,
        sid.isAcceptableOrUnknown(data['sid']!, _sidMeta),
      );
    }
    if (data.containsKey('name_e')) {
      context.handle(
        _nameEMeta,
        nameE.isAcceptableOrUnknown(data['name_e']!, _nameEMeta),
      );
    }
    if (data.containsKey('name_g')) {
      context.handle(
        _nameGMeta,
        nameG.isAcceptableOrUnknown(data['name_g']!, _nameGMeta),
      );
    }
    if (data.containsKey('pid')) {
      context.handle(
        _pidMeta,
        pid.isAcceptableOrUnknown(data['pid']!, _pidMeta),
      );
    }
    if (data.containsKey('t_code')) {
      context.handle(
        _tCodeMeta,
        tCode.isAcceptableOrUnknown(data['t_code']!, _tCodeMeta),
      );
    }
    if (data.containsKey('d_code')) {
      context.handle(
        _dCodeMeta,
        dCode.isAcceptableOrUnknown(data['d_code']!, _dCodeMeta),
      );
    }
    if (data.containsKey('code_16')) {
      context.handle(
        _code16Meta,
        code16.isAcceptableOrUnknown(data['code_16']!, _code16Meta),
      );
    }
    if (data.containsKey('phy_vcode')) {
      context.handle(
        _phyVcodeMeta,
        phyVcode.isAcceptableOrUnknown(data['phy_vcode']!, _phyVcodeMeta),
      );
    }
    if (data.containsKey('is_trible')) {
      context.handle(
        _isTribleMeta,
        isTrible.isAcceptableOrUnknown(data['is_trible']!, _isTribleMeta),
      );
    }
    if (data.containsKey('is_notional')) {
      context.handle(
        _isNotionalMeta,
        isNotional.isAcceptableOrUnknown(data['is_notional']!, _isNotionalMeta),
      );
    }
    if (data.containsKey('subfacility_ex1')) {
      context.handle(
        _subfacilityEx1Meta,
        subfacilityEx1.isAcceptableOrUnknown(
          data['subfacility_ex1']!,
          _subfacilityEx1Meta,
        ),
      );
    }
    if (data.containsKey('SUB_HFR_ID')) {
      context.handle(
        _subHfrIdMeta,
        subHfrId.isAcceptableOrUnknown(data['SUB_HFR_ID']!, _subHfrIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {sid};
  @override
  HealthSubFacilityData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HealthSubFacilityData(
      sid: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sid'],
      )!,
      nameE: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_e'],
      ),
      nameG: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_g'],
      ),
      pid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pid'],
      ),
      tCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}t_code'],
      ),
      dCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}d_code'],
      ),
      code16: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code_16'],
      ),
      phyVcode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phy_vcode'],
      ),
      isTrible: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}is_trible'],
      ),
      isNotional: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}is_notional'],
      ),
      subfacilityEx1: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subfacility_ex1'],
      ),
      subHfrId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}SUB_HFR_ID'],
      ),
    );
  }

  @override
  $HealthSubFacilityTable createAlias(String alias) {
    return $HealthSubFacilityTable(attachedDatabase, alias);
  }
}

class HealthSubFacilityData extends DataClass
    implements Insertable<HealthSubFacilityData> {
  final int sid;
  final String? nameE;
  final String? nameG;
  final String? pid;
  final String? tCode;
  final String? dCode;
  final String? code16;
  final String? phyVcode;
  final String? isTrible;
  final String? isNotional;
  final String? subfacilityEx1;
  final String? subHfrId;
  const HealthSubFacilityData({
    required this.sid,
    this.nameE,
    this.nameG,
    this.pid,
    this.tCode,
    this.dCode,
    this.code16,
    this.phyVcode,
    this.isTrible,
    this.isNotional,
    this.subfacilityEx1,
    this.subHfrId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['sid'] = Variable<int>(sid);
    if (!nullToAbsent || nameE != null) {
      map['name_e'] = Variable<String>(nameE);
    }
    if (!nullToAbsent || nameG != null) {
      map['name_g'] = Variable<String>(nameG);
    }
    if (!nullToAbsent || pid != null) {
      map['pid'] = Variable<String>(pid);
    }
    if (!nullToAbsent || tCode != null) {
      map['t_code'] = Variable<String>(tCode);
    }
    if (!nullToAbsent || dCode != null) {
      map['d_code'] = Variable<String>(dCode);
    }
    if (!nullToAbsent || code16 != null) {
      map['code_16'] = Variable<String>(code16);
    }
    if (!nullToAbsent || phyVcode != null) {
      map['phy_vcode'] = Variable<String>(phyVcode);
    }
    if (!nullToAbsent || isTrible != null) {
      map['is_trible'] = Variable<String>(isTrible);
    }
    if (!nullToAbsent || isNotional != null) {
      map['is_notional'] = Variable<String>(isNotional);
    }
    if (!nullToAbsent || subfacilityEx1 != null) {
      map['subfacility_ex1'] = Variable<String>(subfacilityEx1);
    }
    if (!nullToAbsent || subHfrId != null) {
      map['SUB_HFR_ID'] = Variable<String>(subHfrId);
    }
    return map;
  }

  HealthSubFacilityCompanion toCompanion(bool nullToAbsent) {
    return HealthSubFacilityCompanion(
      sid: Value(sid),
      nameE: nameE == null && nullToAbsent
          ? const Value.absent()
          : Value(nameE),
      nameG: nameG == null && nullToAbsent
          ? const Value.absent()
          : Value(nameG),
      pid: pid == null && nullToAbsent ? const Value.absent() : Value(pid),
      tCode: tCode == null && nullToAbsent
          ? const Value.absent()
          : Value(tCode),
      dCode: dCode == null && nullToAbsent
          ? const Value.absent()
          : Value(dCode),
      code16: code16 == null && nullToAbsent
          ? const Value.absent()
          : Value(code16),
      phyVcode: phyVcode == null && nullToAbsent
          ? const Value.absent()
          : Value(phyVcode),
      isTrible: isTrible == null && nullToAbsent
          ? const Value.absent()
          : Value(isTrible),
      isNotional: isNotional == null && nullToAbsent
          ? const Value.absent()
          : Value(isNotional),
      subfacilityEx1: subfacilityEx1 == null && nullToAbsent
          ? const Value.absent()
          : Value(subfacilityEx1),
      subHfrId: subHfrId == null && nullToAbsent
          ? const Value.absent()
          : Value(subHfrId),
    );
  }

  factory HealthSubFacilityData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HealthSubFacilityData(
      sid: serializer.fromJson<int>(json['sid']),
      nameE: serializer.fromJson<String?>(json['nameE']),
      nameG: serializer.fromJson<String?>(json['nameG']),
      pid: serializer.fromJson<String?>(json['pid']),
      tCode: serializer.fromJson<String?>(json['tCode']),
      dCode: serializer.fromJson<String?>(json['dCode']),
      code16: serializer.fromJson<String?>(json['code16']),
      phyVcode: serializer.fromJson<String?>(json['phyVcode']),
      isTrible: serializer.fromJson<String?>(json['isTrible']),
      isNotional: serializer.fromJson<String?>(json['isNotional']),
      subfacilityEx1: serializer.fromJson<String?>(json['subfacilityEx1']),
      subHfrId: serializer.fromJson<String?>(json['subHfrId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'sid': serializer.toJson<int>(sid),
      'nameE': serializer.toJson<String?>(nameE),
      'nameG': serializer.toJson<String?>(nameG),
      'pid': serializer.toJson<String?>(pid),
      'tCode': serializer.toJson<String?>(tCode),
      'dCode': serializer.toJson<String?>(dCode),
      'code16': serializer.toJson<String?>(code16),
      'phyVcode': serializer.toJson<String?>(phyVcode),
      'isTrible': serializer.toJson<String?>(isTrible),
      'isNotional': serializer.toJson<String?>(isNotional),
      'subfacilityEx1': serializer.toJson<String?>(subfacilityEx1),
      'subHfrId': serializer.toJson<String?>(subHfrId),
    };
  }

  HealthSubFacilityData copyWith({
    int? sid,
    Value<String?> nameE = const Value.absent(),
    Value<String?> nameG = const Value.absent(),
    Value<String?> pid = const Value.absent(),
    Value<String?> tCode = const Value.absent(),
    Value<String?> dCode = const Value.absent(),
    Value<String?> code16 = const Value.absent(),
    Value<String?> phyVcode = const Value.absent(),
    Value<String?> isTrible = const Value.absent(),
    Value<String?> isNotional = const Value.absent(),
    Value<String?> subfacilityEx1 = const Value.absent(),
    Value<String?> subHfrId = const Value.absent(),
  }) => HealthSubFacilityData(
    sid: sid ?? this.sid,
    nameE: nameE.present ? nameE.value : this.nameE,
    nameG: nameG.present ? nameG.value : this.nameG,
    pid: pid.present ? pid.value : this.pid,
    tCode: tCode.present ? tCode.value : this.tCode,
    dCode: dCode.present ? dCode.value : this.dCode,
    code16: code16.present ? code16.value : this.code16,
    phyVcode: phyVcode.present ? phyVcode.value : this.phyVcode,
    isTrible: isTrible.present ? isTrible.value : this.isTrible,
    isNotional: isNotional.present ? isNotional.value : this.isNotional,
    subfacilityEx1: subfacilityEx1.present
        ? subfacilityEx1.value
        : this.subfacilityEx1,
    subHfrId: subHfrId.present ? subHfrId.value : this.subHfrId,
  );
  HealthSubFacilityData copyWithCompanion(HealthSubFacilityCompanion data) {
    return HealthSubFacilityData(
      sid: data.sid.present ? data.sid.value : this.sid,
      nameE: data.nameE.present ? data.nameE.value : this.nameE,
      nameG: data.nameG.present ? data.nameG.value : this.nameG,
      pid: data.pid.present ? data.pid.value : this.pid,
      tCode: data.tCode.present ? data.tCode.value : this.tCode,
      dCode: data.dCode.present ? data.dCode.value : this.dCode,
      code16: data.code16.present ? data.code16.value : this.code16,
      phyVcode: data.phyVcode.present ? data.phyVcode.value : this.phyVcode,
      isTrible: data.isTrible.present ? data.isTrible.value : this.isTrible,
      isNotional: data.isNotional.present
          ? data.isNotional.value
          : this.isNotional,
      subfacilityEx1: data.subfacilityEx1.present
          ? data.subfacilityEx1.value
          : this.subfacilityEx1,
      subHfrId: data.subHfrId.present ? data.subHfrId.value : this.subHfrId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HealthSubFacilityData(')
          ..write('sid: $sid, ')
          ..write('nameE: $nameE, ')
          ..write('nameG: $nameG, ')
          ..write('pid: $pid, ')
          ..write('tCode: $tCode, ')
          ..write('dCode: $dCode, ')
          ..write('code16: $code16, ')
          ..write('phyVcode: $phyVcode, ')
          ..write('isTrible: $isTrible, ')
          ..write('isNotional: $isNotional, ')
          ..write('subfacilityEx1: $subfacilityEx1, ')
          ..write('subHfrId: $subHfrId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    sid,
    nameE,
    nameG,
    pid,
    tCode,
    dCode,
    code16,
    phyVcode,
    isTrible,
    isNotional,
    subfacilityEx1,
    subHfrId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HealthSubFacilityData &&
          other.sid == this.sid &&
          other.nameE == this.nameE &&
          other.nameG == this.nameG &&
          other.pid == this.pid &&
          other.tCode == this.tCode &&
          other.dCode == this.dCode &&
          other.code16 == this.code16 &&
          other.phyVcode == this.phyVcode &&
          other.isTrible == this.isTrible &&
          other.isNotional == this.isNotional &&
          other.subfacilityEx1 == this.subfacilityEx1 &&
          other.subHfrId == this.subHfrId);
}

class HealthSubFacilityCompanion
    extends UpdateCompanion<HealthSubFacilityData> {
  final Value<int> sid;
  final Value<String?> nameE;
  final Value<String?> nameG;
  final Value<String?> pid;
  final Value<String?> tCode;
  final Value<String?> dCode;
  final Value<String?> code16;
  final Value<String?> phyVcode;
  final Value<String?> isTrible;
  final Value<String?> isNotional;
  final Value<String?> subfacilityEx1;
  final Value<String?> subHfrId;
  const HealthSubFacilityCompanion({
    this.sid = const Value.absent(),
    this.nameE = const Value.absent(),
    this.nameG = const Value.absent(),
    this.pid = const Value.absent(),
    this.tCode = const Value.absent(),
    this.dCode = const Value.absent(),
    this.code16 = const Value.absent(),
    this.phyVcode = const Value.absent(),
    this.isTrible = const Value.absent(),
    this.isNotional = const Value.absent(),
    this.subfacilityEx1 = const Value.absent(),
    this.subHfrId = const Value.absent(),
  });
  HealthSubFacilityCompanion.insert({
    this.sid = const Value.absent(),
    this.nameE = const Value.absent(),
    this.nameG = const Value.absent(),
    this.pid = const Value.absent(),
    this.tCode = const Value.absent(),
    this.dCode = const Value.absent(),
    this.code16 = const Value.absent(),
    this.phyVcode = const Value.absent(),
    this.isTrible = const Value.absent(),
    this.isNotional = const Value.absent(),
    this.subfacilityEx1 = const Value.absent(),
    this.subHfrId = const Value.absent(),
  });
  static Insertable<HealthSubFacilityData> custom({
    Expression<int>? sid,
    Expression<String>? nameE,
    Expression<String>? nameG,
    Expression<String>? pid,
    Expression<String>? tCode,
    Expression<String>? dCode,
    Expression<String>? code16,
    Expression<String>? phyVcode,
    Expression<String>? isTrible,
    Expression<String>? isNotional,
    Expression<String>? subfacilityEx1,
    Expression<String>? subHfrId,
  }) {
    return RawValuesInsertable({
      if (sid != null) 'sid': sid,
      if (nameE != null) 'name_e': nameE,
      if (nameG != null) 'name_g': nameG,
      if (pid != null) 'pid': pid,
      if (tCode != null) 't_code': tCode,
      if (dCode != null) 'd_code': dCode,
      if (code16 != null) 'code_16': code16,
      if (phyVcode != null) 'phy_vcode': phyVcode,
      if (isTrible != null) 'is_trible': isTrible,
      if (isNotional != null) 'is_notional': isNotional,
      if (subfacilityEx1 != null) 'subfacility_ex1': subfacilityEx1,
      if (subHfrId != null) 'SUB_HFR_ID': subHfrId,
    });
  }

  HealthSubFacilityCompanion copyWith({
    Value<int>? sid,
    Value<String?>? nameE,
    Value<String?>? nameG,
    Value<String?>? pid,
    Value<String?>? tCode,
    Value<String?>? dCode,
    Value<String?>? code16,
    Value<String?>? phyVcode,
    Value<String?>? isTrible,
    Value<String?>? isNotional,
    Value<String?>? subfacilityEx1,
    Value<String?>? subHfrId,
  }) {
    return HealthSubFacilityCompanion(
      sid: sid ?? this.sid,
      nameE: nameE ?? this.nameE,
      nameG: nameG ?? this.nameG,
      pid: pid ?? this.pid,
      tCode: tCode ?? this.tCode,
      dCode: dCode ?? this.dCode,
      code16: code16 ?? this.code16,
      phyVcode: phyVcode ?? this.phyVcode,
      isTrible: isTrible ?? this.isTrible,
      isNotional: isNotional ?? this.isNotional,
      subfacilityEx1: subfacilityEx1 ?? this.subfacilityEx1,
      subHfrId: subHfrId ?? this.subHfrId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (sid.present) {
      map['sid'] = Variable<int>(sid.value);
    }
    if (nameE.present) {
      map['name_e'] = Variable<String>(nameE.value);
    }
    if (nameG.present) {
      map['name_g'] = Variable<String>(nameG.value);
    }
    if (pid.present) {
      map['pid'] = Variable<String>(pid.value);
    }
    if (tCode.present) {
      map['t_code'] = Variable<String>(tCode.value);
    }
    if (dCode.present) {
      map['d_code'] = Variable<String>(dCode.value);
    }
    if (code16.present) {
      map['code_16'] = Variable<String>(code16.value);
    }
    if (phyVcode.present) {
      map['phy_vcode'] = Variable<String>(phyVcode.value);
    }
    if (isTrible.present) {
      map['is_trible'] = Variable<String>(isTrible.value);
    }
    if (isNotional.present) {
      map['is_notional'] = Variable<String>(isNotional.value);
    }
    if (subfacilityEx1.present) {
      map['subfacility_ex1'] = Variable<String>(subfacilityEx1.value);
    }
    if (subHfrId.present) {
      map['SUB_HFR_ID'] = Variable<String>(subHfrId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HealthSubFacilityCompanion(')
          ..write('sid: $sid, ')
          ..write('nameE: $nameE, ')
          ..write('nameG: $nameG, ')
          ..write('pid: $pid, ')
          ..write('tCode: $tCode, ')
          ..write('dCode: $dCode, ')
          ..write('code16: $code16, ')
          ..write('phyVcode: $phyVcode, ')
          ..write('isTrible: $isTrible, ')
          ..write('isNotional: $isNotional, ')
          ..write('subfacilityEx1: $subfacilityEx1, ')
          ..write('subHfrId: $subHfrId')
          ..write(')'))
        .toString();
  }
}

class $HealthFacilitiesTable extends HealthFacilities
    with TableInfo<$HealthFacilitiesTable, HealthFacility> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HealthFacilitiesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _pidMeta = const VerificationMeta('pid');
  @override
  late final GeneratedColumn<int> pid = GeneratedColumn<int>(
    'pid',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameEMeta = const VerificationMeta('nameE');
  @override
  late final GeneratedColumn<String> nameE = GeneratedColumn<String>(
    'name_e',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameGMeta = const VerificationMeta('nameG');
  @override
  late final GeneratedColumn<String> nameG = GeneratedColumn<String>(
    'name_g',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cidMeta = const VerificationMeta('cid');
  @override
  late final GeneratedColumn<String> cid = GeneratedColumn<String>(
    'cid',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dcodeMeta = const VerificationMeta('dcode');
  @override
  late final GeneratedColumn<String> dcode = GeneratedColumn<String>(
    'dcode',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tcodeMeta = const VerificationMeta('tcode');
  @override
  late final GeneratedColumn<String> tcode = GeneratedColumn<String>(
    'tcode',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bidMeta = const VerificationMeta('bid');
  @override
  late final GeneratedColumn<String> bid = GeneratedColumn<String>(
    'bid',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _code16Meta = const VerificationMeta('code16');
  @override
  late final GeneratedColumn<String> code16 = GeneratedColumn<String>(
    'code16',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _phyVcodeMeta = const VerificationMeta(
    'phyVcode',
  );
  @override
  late final GeneratedColumn<String> phyVcode = GeneratedColumn<String>(
    'phy_vcode',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _facilityTypeMeta = const VerificationMeta(
    'facilityType',
  );
  @override
  late final GeneratedColumn<String> facilityType = GeneratedColumn<String>(
    'facility_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isTribleMeta = const VerificationMeta(
    'isTrible',
  );
  @override
  late final GeneratedColumn<String> isTrible = GeneratedColumn<String>(
    'is_trible',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isNotionalMeta = const VerificationMeta(
    'isNotional',
  );
  @override
  late final GeneratedColumn<String> isNotional = GeneratedColumn<String>(
    'is_notional',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _facilityEx1Meta = const VerificationMeta(
    'facilityEx1',
  );
  @override
  late final GeneratedColumn<String> facilityEx1 = GeneratedColumn<String>(
    'facility_ex1',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hfrIdMeta = const VerificationMeta('hfrId');
  @override
  late final GeneratedColumn<String> hfrId = GeneratedColumn<String>(
    'hfr_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    pid,
    nameE,
    nameG,
    cid,
    dcode,
    tcode,
    bid,
    code16,
    phyVcode,
    facilityType,
    isTrible,
    isNotional,
    facilityEx1,
    hfrId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'health_facllity';
  @override
  VerificationContext validateIntegrity(
    Insertable<HealthFacility> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('pid')) {
      context.handle(
        _pidMeta,
        pid.isAcceptableOrUnknown(data['pid']!, _pidMeta),
      );
    }
    if (data.containsKey('name_e')) {
      context.handle(
        _nameEMeta,
        nameE.isAcceptableOrUnknown(data['name_e']!, _nameEMeta),
      );
    }
    if (data.containsKey('name_g')) {
      context.handle(
        _nameGMeta,
        nameG.isAcceptableOrUnknown(data['name_g']!, _nameGMeta),
      );
    }
    if (data.containsKey('cid')) {
      context.handle(
        _cidMeta,
        cid.isAcceptableOrUnknown(data['cid']!, _cidMeta),
      );
    }
    if (data.containsKey('dcode')) {
      context.handle(
        _dcodeMeta,
        dcode.isAcceptableOrUnknown(data['dcode']!, _dcodeMeta),
      );
    }
    if (data.containsKey('tcode')) {
      context.handle(
        _tcodeMeta,
        tcode.isAcceptableOrUnknown(data['tcode']!, _tcodeMeta),
      );
    }
    if (data.containsKey('bid')) {
      context.handle(
        _bidMeta,
        bid.isAcceptableOrUnknown(data['bid']!, _bidMeta),
      );
    }
    if (data.containsKey('code16')) {
      context.handle(
        _code16Meta,
        code16.isAcceptableOrUnknown(data['code16']!, _code16Meta),
      );
    }
    if (data.containsKey('phy_vcode')) {
      context.handle(
        _phyVcodeMeta,
        phyVcode.isAcceptableOrUnknown(data['phy_vcode']!, _phyVcodeMeta),
      );
    }
    if (data.containsKey('facility_type')) {
      context.handle(
        _facilityTypeMeta,
        facilityType.isAcceptableOrUnknown(
          data['facility_type']!,
          _facilityTypeMeta,
        ),
      );
    }
    if (data.containsKey('is_trible')) {
      context.handle(
        _isTribleMeta,
        isTrible.isAcceptableOrUnknown(data['is_trible']!, _isTribleMeta),
      );
    }
    if (data.containsKey('is_notional')) {
      context.handle(
        _isNotionalMeta,
        isNotional.isAcceptableOrUnknown(data['is_notional']!, _isNotionalMeta),
      );
    }
    if (data.containsKey('facility_ex1')) {
      context.handle(
        _facilityEx1Meta,
        facilityEx1.isAcceptableOrUnknown(
          data['facility_ex1']!,
          _facilityEx1Meta,
        ),
      );
    }
    if (data.containsKey('hfr_id')) {
      context.handle(
        _hfrIdMeta,
        hfrId.isAcceptableOrUnknown(data['hfr_id']!, _hfrIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {pid};
  @override
  HealthFacility map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HealthFacility(
      pid: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pid'],
      )!,
      nameE: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_e'],
      ),
      nameG: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_g'],
      ),
      cid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cid'],
      ),
      dcode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dcode'],
      ),
      tcode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tcode'],
      ),
      bid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bid'],
      ),
      code16: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code16'],
      ),
      phyVcode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phy_vcode'],
      ),
      facilityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}facility_type'],
      ),
      isTrible: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}is_trible'],
      ),
      isNotional: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}is_notional'],
      ),
      facilityEx1: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}facility_ex1'],
      ),
      hfrId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hfr_id'],
      ),
    );
  }

  @override
  $HealthFacilitiesTable createAlias(String alias) {
    return $HealthFacilitiesTable(attachedDatabase, alias);
  }
}

class HealthFacility extends DataClass implements Insertable<HealthFacility> {
  final int pid;
  final String? nameE;
  final String? nameG;
  final String? cid;
  final String? dcode;
  final String? tcode;
  final String? bid;
  final String? code16;
  final String? phyVcode;
  final String? facilityType;
  final String? isTrible;
  final String? isNotional;
  final String? facilityEx1;
  final String? hfrId;
  const HealthFacility({
    required this.pid,
    this.nameE,
    this.nameG,
    this.cid,
    this.dcode,
    this.tcode,
    this.bid,
    this.code16,
    this.phyVcode,
    this.facilityType,
    this.isTrible,
    this.isNotional,
    this.facilityEx1,
    this.hfrId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['pid'] = Variable<int>(pid);
    if (!nullToAbsent || nameE != null) {
      map['name_e'] = Variable<String>(nameE);
    }
    if (!nullToAbsent || nameG != null) {
      map['name_g'] = Variable<String>(nameG);
    }
    if (!nullToAbsent || cid != null) {
      map['cid'] = Variable<String>(cid);
    }
    if (!nullToAbsent || dcode != null) {
      map['dcode'] = Variable<String>(dcode);
    }
    if (!nullToAbsent || tcode != null) {
      map['tcode'] = Variable<String>(tcode);
    }
    if (!nullToAbsent || bid != null) {
      map['bid'] = Variable<String>(bid);
    }
    if (!nullToAbsent || code16 != null) {
      map['code16'] = Variable<String>(code16);
    }
    if (!nullToAbsent || phyVcode != null) {
      map['phy_vcode'] = Variable<String>(phyVcode);
    }
    if (!nullToAbsent || facilityType != null) {
      map['facility_type'] = Variable<String>(facilityType);
    }
    if (!nullToAbsent || isTrible != null) {
      map['is_trible'] = Variable<String>(isTrible);
    }
    if (!nullToAbsent || isNotional != null) {
      map['is_notional'] = Variable<String>(isNotional);
    }
    if (!nullToAbsent || facilityEx1 != null) {
      map['facility_ex1'] = Variable<String>(facilityEx1);
    }
    if (!nullToAbsent || hfrId != null) {
      map['hfr_id'] = Variable<String>(hfrId);
    }
    return map;
  }

  HealthFacilitiesCompanion toCompanion(bool nullToAbsent) {
    return HealthFacilitiesCompanion(
      pid: Value(pid),
      nameE: nameE == null && nullToAbsent
          ? const Value.absent()
          : Value(nameE),
      nameG: nameG == null && nullToAbsent
          ? const Value.absent()
          : Value(nameG),
      cid: cid == null && nullToAbsent ? const Value.absent() : Value(cid),
      dcode: dcode == null && nullToAbsent
          ? const Value.absent()
          : Value(dcode),
      tcode: tcode == null && nullToAbsent
          ? const Value.absent()
          : Value(tcode),
      bid: bid == null && nullToAbsent ? const Value.absent() : Value(bid),
      code16: code16 == null && nullToAbsent
          ? const Value.absent()
          : Value(code16),
      phyVcode: phyVcode == null && nullToAbsent
          ? const Value.absent()
          : Value(phyVcode),
      facilityType: facilityType == null && nullToAbsent
          ? const Value.absent()
          : Value(facilityType),
      isTrible: isTrible == null && nullToAbsent
          ? const Value.absent()
          : Value(isTrible),
      isNotional: isNotional == null && nullToAbsent
          ? const Value.absent()
          : Value(isNotional),
      facilityEx1: facilityEx1 == null && nullToAbsent
          ? const Value.absent()
          : Value(facilityEx1),
      hfrId: hfrId == null && nullToAbsent
          ? const Value.absent()
          : Value(hfrId),
    );
  }

  factory HealthFacility.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HealthFacility(
      pid: serializer.fromJson<int>(json['pid']),
      nameE: serializer.fromJson<String?>(json['nameE']),
      nameG: serializer.fromJson<String?>(json['nameG']),
      cid: serializer.fromJson<String?>(json['cid']),
      dcode: serializer.fromJson<String?>(json['dcode']),
      tcode: serializer.fromJson<String?>(json['tcode']),
      bid: serializer.fromJson<String?>(json['bid']),
      code16: serializer.fromJson<String?>(json['code16']),
      phyVcode: serializer.fromJson<String?>(json['phyVcode']),
      facilityType: serializer.fromJson<String?>(json['facilityType']),
      isTrible: serializer.fromJson<String?>(json['isTrible']),
      isNotional: serializer.fromJson<String?>(json['isNotional']),
      facilityEx1: serializer.fromJson<String?>(json['facilityEx1']),
      hfrId: serializer.fromJson<String?>(json['hfrId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'pid': serializer.toJson<int>(pid),
      'nameE': serializer.toJson<String?>(nameE),
      'nameG': serializer.toJson<String?>(nameG),
      'cid': serializer.toJson<String?>(cid),
      'dcode': serializer.toJson<String?>(dcode),
      'tcode': serializer.toJson<String?>(tcode),
      'bid': serializer.toJson<String?>(bid),
      'code16': serializer.toJson<String?>(code16),
      'phyVcode': serializer.toJson<String?>(phyVcode),
      'facilityType': serializer.toJson<String?>(facilityType),
      'isTrible': serializer.toJson<String?>(isTrible),
      'isNotional': serializer.toJson<String?>(isNotional),
      'facilityEx1': serializer.toJson<String?>(facilityEx1),
      'hfrId': serializer.toJson<String?>(hfrId),
    };
  }

  HealthFacility copyWith({
    int? pid,
    Value<String?> nameE = const Value.absent(),
    Value<String?> nameG = const Value.absent(),
    Value<String?> cid = const Value.absent(),
    Value<String?> dcode = const Value.absent(),
    Value<String?> tcode = const Value.absent(),
    Value<String?> bid = const Value.absent(),
    Value<String?> code16 = const Value.absent(),
    Value<String?> phyVcode = const Value.absent(),
    Value<String?> facilityType = const Value.absent(),
    Value<String?> isTrible = const Value.absent(),
    Value<String?> isNotional = const Value.absent(),
    Value<String?> facilityEx1 = const Value.absent(),
    Value<String?> hfrId = const Value.absent(),
  }) => HealthFacility(
    pid: pid ?? this.pid,
    nameE: nameE.present ? nameE.value : this.nameE,
    nameG: nameG.present ? nameG.value : this.nameG,
    cid: cid.present ? cid.value : this.cid,
    dcode: dcode.present ? dcode.value : this.dcode,
    tcode: tcode.present ? tcode.value : this.tcode,
    bid: bid.present ? bid.value : this.bid,
    code16: code16.present ? code16.value : this.code16,
    phyVcode: phyVcode.present ? phyVcode.value : this.phyVcode,
    facilityType: facilityType.present ? facilityType.value : this.facilityType,
    isTrible: isTrible.present ? isTrible.value : this.isTrible,
    isNotional: isNotional.present ? isNotional.value : this.isNotional,
    facilityEx1: facilityEx1.present ? facilityEx1.value : this.facilityEx1,
    hfrId: hfrId.present ? hfrId.value : this.hfrId,
  );
  HealthFacility copyWithCompanion(HealthFacilitiesCompanion data) {
    return HealthFacility(
      pid: data.pid.present ? data.pid.value : this.pid,
      nameE: data.nameE.present ? data.nameE.value : this.nameE,
      nameG: data.nameG.present ? data.nameG.value : this.nameG,
      cid: data.cid.present ? data.cid.value : this.cid,
      dcode: data.dcode.present ? data.dcode.value : this.dcode,
      tcode: data.tcode.present ? data.tcode.value : this.tcode,
      bid: data.bid.present ? data.bid.value : this.bid,
      code16: data.code16.present ? data.code16.value : this.code16,
      phyVcode: data.phyVcode.present ? data.phyVcode.value : this.phyVcode,
      facilityType: data.facilityType.present
          ? data.facilityType.value
          : this.facilityType,
      isTrible: data.isTrible.present ? data.isTrible.value : this.isTrible,
      isNotional: data.isNotional.present
          ? data.isNotional.value
          : this.isNotional,
      facilityEx1: data.facilityEx1.present
          ? data.facilityEx1.value
          : this.facilityEx1,
      hfrId: data.hfrId.present ? data.hfrId.value : this.hfrId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HealthFacility(')
          ..write('pid: $pid, ')
          ..write('nameE: $nameE, ')
          ..write('nameG: $nameG, ')
          ..write('cid: $cid, ')
          ..write('dcode: $dcode, ')
          ..write('tcode: $tcode, ')
          ..write('bid: $bid, ')
          ..write('code16: $code16, ')
          ..write('phyVcode: $phyVcode, ')
          ..write('facilityType: $facilityType, ')
          ..write('isTrible: $isTrible, ')
          ..write('isNotional: $isNotional, ')
          ..write('facilityEx1: $facilityEx1, ')
          ..write('hfrId: $hfrId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    pid,
    nameE,
    nameG,
    cid,
    dcode,
    tcode,
    bid,
    code16,
    phyVcode,
    facilityType,
    isTrible,
    isNotional,
    facilityEx1,
    hfrId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HealthFacility &&
          other.pid == this.pid &&
          other.nameE == this.nameE &&
          other.nameG == this.nameG &&
          other.cid == this.cid &&
          other.dcode == this.dcode &&
          other.tcode == this.tcode &&
          other.bid == this.bid &&
          other.code16 == this.code16 &&
          other.phyVcode == this.phyVcode &&
          other.facilityType == this.facilityType &&
          other.isTrible == this.isTrible &&
          other.isNotional == this.isNotional &&
          other.facilityEx1 == this.facilityEx1 &&
          other.hfrId == this.hfrId);
}

class HealthFacilitiesCompanion extends UpdateCompanion<HealthFacility> {
  final Value<int> pid;
  final Value<String?> nameE;
  final Value<String?> nameG;
  final Value<String?> cid;
  final Value<String?> dcode;
  final Value<String?> tcode;
  final Value<String?> bid;
  final Value<String?> code16;
  final Value<String?> phyVcode;
  final Value<String?> facilityType;
  final Value<String?> isTrible;
  final Value<String?> isNotional;
  final Value<String?> facilityEx1;
  final Value<String?> hfrId;
  const HealthFacilitiesCompanion({
    this.pid = const Value.absent(),
    this.nameE = const Value.absent(),
    this.nameG = const Value.absent(),
    this.cid = const Value.absent(),
    this.dcode = const Value.absent(),
    this.tcode = const Value.absent(),
    this.bid = const Value.absent(),
    this.code16 = const Value.absent(),
    this.phyVcode = const Value.absent(),
    this.facilityType = const Value.absent(),
    this.isTrible = const Value.absent(),
    this.isNotional = const Value.absent(),
    this.facilityEx1 = const Value.absent(),
    this.hfrId = const Value.absent(),
  });
  HealthFacilitiesCompanion.insert({
    this.pid = const Value.absent(),
    this.nameE = const Value.absent(),
    this.nameG = const Value.absent(),
    this.cid = const Value.absent(),
    this.dcode = const Value.absent(),
    this.tcode = const Value.absent(),
    this.bid = const Value.absent(),
    this.code16 = const Value.absent(),
    this.phyVcode = const Value.absent(),
    this.facilityType = const Value.absent(),
    this.isTrible = const Value.absent(),
    this.isNotional = const Value.absent(),
    this.facilityEx1 = const Value.absent(),
    this.hfrId = const Value.absent(),
  });
  static Insertable<HealthFacility> custom({
    Expression<int>? pid,
    Expression<String>? nameE,
    Expression<String>? nameG,
    Expression<String>? cid,
    Expression<String>? dcode,
    Expression<String>? tcode,
    Expression<String>? bid,
    Expression<String>? code16,
    Expression<String>? phyVcode,
    Expression<String>? facilityType,
    Expression<String>? isTrible,
    Expression<String>? isNotional,
    Expression<String>? facilityEx1,
    Expression<String>? hfrId,
  }) {
    return RawValuesInsertable({
      if (pid != null) 'pid': pid,
      if (nameE != null) 'name_e': nameE,
      if (nameG != null) 'name_g': nameG,
      if (cid != null) 'cid': cid,
      if (dcode != null) 'dcode': dcode,
      if (tcode != null) 'tcode': tcode,
      if (bid != null) 'bid': bid,
      if (code16 != null) 'code16': code16,
      if (phyVcode != null) 'phy_vcode': phyVcode,
      if (facilityType != null) 'facility_type': facilityType,
      if (isTrible != null) 'is_trible': isTrible,
      if (isNotional != null) 'is_notional': isNotional,
      if (facilityEx1 != null) 'facility_ex1': facilityEx1,
      if (hfrId != null) 'hfr_id': hfrId,
    });
  }

  HealthFacilitiesCompanion copyWith({
    Value<int>? pid,
    Value<String?>? nameE,
    Value<String?>? nameG,
    Value<String?>? cid,
    Value<String?>? dcode,
    Value<String?>? tcode,
    Value<String?>? bid,
    Value<String?>? code16,
    Value<String?>? phyVcode,
    Value<String?>? facilityType,
    Value<String?>? isTrible,
    Value<String?>? isNotional,
    Value<String?>? facilityEx1,
    Value<String?>? hfrId,
  }) {
    return HealthFacilitiesCompanion(
      pid: pid ?? this.pid,
      nameE: nameE ?? this.nameE,
      nameG: nameG ?? this.nameG,
      cid: cid ?? this.cid,
      dcode: dcode ?? this.dcode,
      tcode: tcode ?? this.tcode,
      bid: bid ?? this.bid,
      code16: code16 ?? this.code16,
      phyVcode: phyVcode ?? this.phyVcode,
      facilityType: facilityType ?? this.facilityType,
      isTrible: isTrible ?? this.isTrible,
      isNotional: isNotional ?? this.isNotional,
      facilityEx1: facilityEx1 ?? this.facilityEx1,
      hfrId: hfrId ?? this.hfrId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (pid.present) {
      map['pid'] = Variable<int>(pid.value);
    }
    if (nameE.present) {
      map['name_e'] = Variable<String>(nameE.value);
    }
    if (nameG.present) {
      map['name_g'] = Variable<String>(nameG.value);
    }
    if (cid.present) {
      map['cid'] = Variable<String>(cid.value);
    }
    if (dcode.present) {
      map['dcode'] = Variable<String>(dcode.value);
    }
    if (tcode.present) {
      map['tcode'] = Variable<String>(tcode.value);
    }
    if (bid.present) {
      map['bid'] = Variable<String>(bid.value);
    }
    if (code16.present) {
      map['code16'] = Variable<String>(code16.value);
    }
    if (phyVcode.present) {
      map['phy_vcode'] = Variable<String>(phyVcode.value);
    }
    if (facilityType.present) {
      map['facility_type'] = Variable<String>(facilityType.value);
    }
    if (isTrible.present) {
      map['is_trible'] = Variable<String>(isTrible.value);
    }
    if (isNotional.present) {
      map['is_notional'] = Variable<String>(isNotional.value);
    }
    if (facilityEx1.present) {
      map['facility_ex1'] = Variable<String>(facilityEx1.value);
    }
    if (hfrId.present) {
      map['hfr_id'] = Variable<String>(hfrId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HealthFacilitiesCompanion(')
          ..write('pid: $pid, ')
          ..write('nameE: $nameE, ')
          ..write('nameG: $nameG, ')
          ..write('cid: $cid, ')
          ..write('dcode: $dcode, ')
          ..write('tcode: $tcode, ')
          ..write('bid: $bid, ')
          ..write('code16: $code16, ')
          ..write('phyVcode: $phyVcode, ')
          ..write('facilityType: $facilityType, ')
          ..write('isTrible: $isTrible, ')
          ..write('isNotional: $isNotional, ')
          ..write('facilityEx1: $facilityEx1, ')
          ..write('hfrId: $hfrId')
          ..write(')'))
        .toString();
  }
}

class $HealthblocksTable extends Healthblocks
    with TableInfo<$HealthblocksTable, Healthblock> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HealthblocksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _pidMeta = const VerificationMeta('pid');
  @override
  late final GeneratedColumn<int> pid = GeneratedColumn<int>(
    'pid',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameEMeta = const VerificationMeta('nameE');
  @override
  late final GeneratedColumn<String> nameE = GeneratedColumn<String>(
    'name_e',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameGMeta = const VerificationMeta('nameG');
  @override
  late final GeneratedColumn<String> nameG = GeneratedColumn<String>(
    'name_g',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hqMeta = const VerificationMeta('hq');
  @override
  late final GeneratedColumn<String> hq = GeneratedColumn<String>(
    'hq',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dCodeMeta = const VerificationMeta('dCode');
  @override
  late final GeneratedColumn<String> dCode = GeneratedColumn<String>(
    'd_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tCodeMeta = const VerificationMeta('tCode');
  @override
  late final GeneratedColumn<String> tCode = GeneratedColumn<String>(
    't_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _mddsCodeMeta = const VerificationMeta(
    'mddsCode',
  );
  @override
  late final GeneratedColumn<String> mddsCode = GeneratedColumn<String>(
    'mdds_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _healthblockEx1Meta = const VerificationMeta(
    'healthblockEx1',
  );
  @override
  late final GeneratedColumn<String> healthblockEx1 = GeneratedColumn<String>(
    'healthblock_ex1',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    pid,
    nameE,
    nameG,
    hq,
    dCode,
    tCode,
    mddsCode,
    healthblockEx1,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'healthblock';
  @override
  VerificationContext validateIntegrity(
    Insertable<Healthblock> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('pid')) {
      context.handle(
        _pidMeta,
        pid.isAcceptableOrUnknown(data['pid']!, _pidMeta),
      );
    }
    if (data.containsKey('name_e')) {
      context.handle(
        _nameEMeta,
        nameE.isAcceptableOrUnknown(data['name_e']!, _nameEMeta),
      );
    }
    if (data.containsKey('name_g')) {
      context.handle(
        _nameGMeta,
        nameG.isAcceptableOrUnknown(data['name_g']!, _nameGMeta),
      );
    }
    if (data.containsKey('hq')) {
      context.handle(_hqMeta, hq.isAcceptableOrUnknown(data['hq']!, _hqMeta));
    }
    if (data.containsKey('d_code')) {
      context.handle(
        _dCodeMeta,
        dCode.isAcceptableOrUnknown(data['d_code']!, _dCodeMeta),
      );
    }
    if (data.containsKey('t_code')) {
      context.handle(
        _tCodeMeta,
        tCode.isAcceptableOrUnknown(data['t_code']!, _tCodeMeta),
      );
    }
    if (data.containsKey('mdds_code')) {
      context.handle(
        _mddsCodeMeta,
        mddsCode.isAcceptableOrUnknown(data['mdds_code']!, _mddsCodeMeta),
      );
    }
    if (data.containsKey('healthblock_ex1')) {
      context.handle(
        _healthblockEx1Meta,
        healthblockEx1.isAcceptableOrUnknown(
          data['healthblock_ex1']!,
          _healthblockEx1Meta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  Healthblock map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Healthblock(
      pid: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pid'],
      ),
      nameE: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_e'],
      ),
      nameG: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_g'],
      ),
      hq: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hq'],
      ),
      dCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}d_code'],
      ),
      tCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}t_code'],
      ),
      mddsCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mdds_code'],
      ),
      healthblockEx1: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}healthblock_ex1'],
      ),
    );
  }

  @override
  $HealthblocksTable createAlias(String alias) {
    return $HealthblocksTable(attachedDatabase, alias);
  }
}

class Healthblock extends DataClass implements Insertable<Healthblock> {
  final int? pid;
  final String? nameE;
  final String? nameG;
  final String? hq;
  final String? dCode;
  final String? tCode;
  final String? mddsCode;
  final String? healthblockEx1;
  const Healthblock({
    this.pid,
    this.nameE,
    this.nameG,
    this.hq,
    this.dCode,
    this.tCode,
    this.mddsCode,
    this.healthblockEx1,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || pid != null) {
      map['pid'] = Variable<int>(pid);
    }
    if (!nullToAbsent || nameE != null) {
      map['name_e'] = Variable<String>(nameE);
    }
    if (!nullToAbsent || nameG != null) {
      map['name_g'] = Variable<String>(nameG);
    }
    if (!nullToAbsent || hq != null) {
      map['hq'] = Variable<String>(hq);
    }
    if (!nullToAbsent || dCode != null) {
      map['d_code'] = Variable<String>(dCode);
    }
    if (!nullToAbsent || tCode != null) {
      map['t_code'] = Variable<String>(tCode);
    }
    if (!nullToAbsent || mddsCode != null) {
      map['mdds_code'] = Variable<String>(mddsCode);
    }
    if (!nullToAbsent || healthblockEx1 != null) {
      map['healthblock_ex1'] = Variable<String>(healthblockEx1);
    }
    return map;
  }

  HealthblocksCompanion toCompanion(bool nullToAbsent) {
    return HealthblocksCompanion(
      pid: pid == null && nullToAbsent ? const Value.absent() : Value(pid),
      nameE: nameE == null && nullToAbsent
          ? const Value.absent()
          : Value(nameE),
      nameG: nameG == null && nullToAbsent
          ? const Value.absent()
          : Value(nameG),
      hq: hq == null && nullToAbsent ? const Value.absent() : Value(hq),
      dCode: dCode == null && nullToAbsent
          ? const Value.absent()
          : Value(dCode),
      tCode: tCode == null && nullToAbsent
          ? const Value.absent()
          : Value(tCode),
      mddsCode: mddsCode == null && nullToAbsent
          ? const Value.absent()
          : Value(mddsCode),
      healthblockEx1: healthblockEx1 == null && nullToAbsent
          ? const Value.absent()
          : Value(healthblockEx1),
    );
  }

  factory Healthblock.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Healthblock(
      pid: serializer.fromJson<int?>(json['pid']),
      nameE: serializer.fromJson<String?>(json['nameE']),
      nameG: serializer.fromJson<String?>(json['nameG']),
      hq: serializer.fromJson<String?>(json['hq']),
      dCode: serializer.fromJson<String?>(json['dCode']),
      tCode: serializer.fromJson<String?>(json['tCode']),
      mddsCode: serializer.fromJson<String?>(json['mddsCode']),
      healthblockEx1: serializer.fromJson<String?>(json['healthblockEx1']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'pid': serializer.toJson<int?>(pid),
      'nameE': serializer.toJson<String?>(nameE),
      'nameG': serializer.toJson<String?>(nameG),
      'hq': serializer.toJson<String?>(hq),
      'dCode': serializer.toJson<String?>(dCode),
      'tCode': serializer.toJson<String?>(tCode),
      'mddsCode': serializer.toJson<String?>(mddsCode),
      'healthblockEx1': serializer.toJson<String?>(healthblockEx1),
    };
  }

  Healthblock copyWith({
    Value<int?> pid = const Value.absent(),
    Value<String?> nameE = const Value.absent(),
    Value<String?> nameG = const Value.absent(),
    Value<String?> hq = const Value.absent(),
    Value<String?> dCode = const Value.absent(),
    Value<String?> tCode = const Value.absent(),
    Value<String?> mddsCode = const Value.absent(),
    Value<String?> healthblockEx1 = const Value.absent(),
  }) => Healthblock(
    pid: pid.present ? pid.value : this.pid,
    nameE: nameE.present ? nameE.value : this.nameE,
    nameG: nameG.present ? nameG.value : this.nameG,
    hq: hq.present ? hq.value : this.hq,
    dCode: dCode.present ? dCode.value : this.dCode,
    tCode: tCode.present ? tCode.value : this.tCode,
    mddsCode: mddsCode.present ? mddsCode.value : this.mddsCode,
    healthblockEx1: healthblockEx1.present
        ? healthblockEx1.value
        : this.healthblockEx1,
  );
  Healthblock copyWithCompanion(HealthblocksCompanion data) {
    return Healthblock(
      pid: data.pid.present ? data.pid.value : this.pid,
      nameE: data.nameE.present ? data.nameE.value : this.nameE,
      nameG: data.nameG.present ? data.nameG.value : this.nameG,
      hq: data.hq.present ? data.hq.value : this.hq,
      dCode: data.dCode.present ? data.dCode.value : this.dCode,
      tCode: data.tCode.present ? data.tCode.value : this.tCode,
      mddsCode: data.mddsCode.present ? data.mddsCode.value : this.mddsCode,
      healthblockEx1: data.healthblockEx1.present
          ? data.healthblockEx1.value
          : this.healthblockEx1,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Healthblock(')
          ..write('pid: $pid, ')
          ..write('nameE: $nameE, ')
          ..write('nameG: $nameG, ')
          ..write('hq: $hq, ')
          ..write('dCode: $dCode, ')
          ..write('tCode: $tCode, ')
          ..write('mddsCode: $mddsCode, ')
          ..write('healthblockEx1: $healthblockEx1')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    pid,
    nameE,
    nameG,
    hq,
    dCode,
    tCode,
    mddsCode,
    healthblockEx1,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Healthblock &&
          other.pid == this.pid &&
          other.nameE == this.nameE &&
          other.nameG == this.nameG &&
          other.hq == this.hq &&
          other.dCode == this.dCode &&
          other.tCode == this.tCode &&
          other.mddsCode == this.mddsCode &&
          other.healthblockEx1 == this.healthblockEx1);
}

class HealthblocksCompanion extends UpdateCompanion<Healthblock> {
  final Value<int?> pid;
  final Value<String?> nameE;
  final Value<String?> nameG;
  final Value<String?> hq;
  final Value<String?> dCode;
  final Value<String?> tCode;
  final Value<String?> mddsCode;
  final Value<String?> healthblockEx1;
  final Value<int> rowid;
  const HealthblocksCompanion({
    this.pid = const Value.absent(),
    this.nameE = const Value.absent(),
    this.nameG = const Value.absent(),
    this.hq = const Value.absent(),
    this.dCode = const Value.absent(),
    this.tCode = const Value.absent(),
    this.mddsCode = const Value.absent(),
    this.healthblockEx1 = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HealthblocksCompanion.insert({
    this.pid = const Value.absent(),
    this.nameE = const Value.absent(),
    this.nameG = const Value.absent(),
    this.hq = const Value.absent(),
    this.dCode = const Value.absent(),
    this.tCode = const Value.absent(),
    this.mddsCode = const Value.absent(),
    this.healthblockEx1 = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  static Insertable<Healthblock> custom({
    Expression<int>? pid,
    Expression<String>? nameE,
    Expression<String>? nameG,
    Expression<String>? hq,
    Expression<String>? dCode,
    Expression<String>? tCode,
    Expression<String>? mddsCode,
    Expression<String>? healthblockEx1,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (pid != null) 'pid': pid,
      if (nameE != null) 'name_e': nameE,
      if (nameG != null) 'name_g': nameG,
      if (hq != null) 'hq': hq,
      if (dCode != null) 'd_code': dCode,
      if (tCode != null) 't_code': tCode,
      if (mddsCode != null) 'mdds_code': mddsCode,
      if (healthblockEx1 != null) 'healthblock_ex1': healthblockEx1,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HealthblocksCompanion copyWith({
    Value<int?>? pid,
    Value<String?>? nameE,
    Value<String?>? nameG,
    Value<String?>? hq,
    Value<String?>? dCode,
    Value<String?>? tCode,
    Value<String?>? mddsCode,
    Value<String?>? healthblockEx1,
    Value<int>? rowid,
  }) {
    return HealthblocksCompanion(
      pid: pid ?? this.pid,
      nameE: nameE ?? this.nameE,
      nameG: nameG ?? this.nameG,
      hq: hq ?? this.hq,
      dCode: dCode ?? this.dCode,
      tCode: tCode ?? this.tCode,
      mddsCode: mddsCode ?? this.mddsCode,
      healthblockEx1: healthblockEx1 ?? this.healthblockEx1,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (pid.present) {
      map['pid'] = Variable<int>(pid.value);
    }
    if (nameE.present) {
      map['name_e'] = Variable<String>(nameE.value);
    }
    if (nameG.present) {
      map['name_g'] = Variable<String>(nameG.value);
    }
    if (hq.present) {
      map['hq'] = Variable<String>(hq.value);
    }
    if (dCode.present) {
      map['d_code'] = Variable<String>(dCode.value);
    }
    if (tCode.present) {
      map['t_code'] = Variable<String>(tCode.value);
    }
    if (mddsCode.present) {
      map['mdds_code'] = Variable<String>(mddsCode.value);
    }
    if (healthblockEx1.present) {
      map['healthblock_ex1'] = Variable<String>(healthblockEx1.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HealthblocksCompanion(')
          ..write('pid: $pid, ')
          ..write('nameE: $nameE, ')
          ..write('nameG: $nameG, ')
          ..write('hq: $hq, ')
          ..write('dCode: $dCode, ')
          ..write('tCode: $tCode, ')
          ..write('mddsCode: $mddsCode, ')
          ..write('healthblockEx1: $healthblockEx1, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $SyncProgressTableTable syncProgressTable =
      $SyncProgressTableTable(this);
  late final $StateTable state = $StateTable(this);
  late final $ResponseDataTable responseData = $ResponseDataTable(this);
  late final $ApiLogsTable apiLogs = $ApiLogsTable(this);
  late final $AshaDetsNicTable ashaDetsNic = $AshaDetsNicTable(this);
  late final $VillageDetsTable villageDets = $VillageDetsTable(this);
  late final $AshaDetailsTable ashaDetails = $AshaDetailsTable(this);
  late final $VillagesTable villages = $VillagesTable(this);
  late final $HealthSubFacilityTable healthSubFacility =
      $HealthSubFacilityTable(this);
  late final $HealthFacilitiesTable healthFacilities = $HealthFacilitiesTable(
    this,
  );
  late final $HealthblocksTable healthblocks = $HealthblocksTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    syncProgressTable,
    state,
    responseData,
    apiLogs,
    ashaDetsNic,
    villageDets,
    ashaDetails,
    villages,
    healthSubFacility,
    healthFacilities,
    healthblocks,
  ];
}

typedef $$SyncProgressTableTableCreateCompanionBuilder =
    SyncProgressTableCompanion Function({
      Value<int> id,
      required String apiName,
      required int stepIndex,
      Value<int> innerIndex,
      Value<bool> isCompleted,
      Value<DateTime> updatedAt,
    });
typedef $$SyncProgressTableTableUpdateCompanionBuilder =
    SyncProgressTableCompanion Function({
      Value<int> id,
      Value<String> apiName,
      Value<int> stepIndex,
      Value<int> innerIndex,
      Value<bool> isCompleted,
      Value<DateTime> updatedAt,
    });

class $$SyncProgressTableTableFilterComposer
    extends Composer<_$AppDatabase, $SyncProgressTableTable> {
  $$SyncProgressTableTableFilterComposer({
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

  ColumnFilters<String> get apiName => $composableBuilder(
    column: $table.apiName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get stepIndex => $composableBuilder(
    column: $table.stepIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get innerIndex => $composableBuilder(
    column: $table.innerIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncProgressTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncProgressTableTable> {
  $$SyncProgressTableTableOrderingComposer({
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

  ColumnOrderings<String> get apiName => $composableBuilder(
    column: $table.apiName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get stepIndex => $composableBuilder(
    column: $table.stepIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get innerIndex => $composableBuilder(
    column: $table.innerIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncProgressTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncProgressTableTable> {
  $$SyncProgressTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get apiName =>
      $composableBuilder(column: $table.apiName, builder: (column) => column);

  GeneratedColumn<int> get stepIndex =>
      $composableBuilder(column: $table.stepIndex, builder: (column) => column);

  GeneratedColumn<int> get innerIndex => $composableBuilder(
    column: $table.innerIndex,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$SyncProgressTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncProgressTableTable,
          SyncProgress,
          $$SyncProgressTableTableFilterComposer,
          $$SyncProgressTableTableOrderingComposer,
          $$SyncProgressTableTableAnnotationComposer,
          $$SyncProgressTableTableCreateCompanionBuilder,
          $$SyncProgressTableTableUpdateCompanionBuilder,
          (
            SyncProgress,
            BaseReferences<
              _$AppDatabase,
              $SyncProgressTableTable,
              SyncProgress
            >,
          ),
          SyncProgress,
          PrefetchHooks Function()
        > {
  $$SyncProgressTableTableTableManager(
    _$AppDatabase db,
    $SyncProgressTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncProgressTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncProgressTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncProgressTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> apiName = const Value.absent(),
                Value<int> stepIndex = const Value.absent(),
                Value<int> innerIndex = const Value.absent(),
                Value<bool> isCompleted = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => SyncProgressTableCompanion(
                id: id,
                apiName: apiName,
                stepIndex: stepIndex,
                innerIndex: innerIndex,
                isCompleted: isCompleted,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String apiName,
                required int stepIndex,
                Value<int> innerIndex = const Value.absent(),
                Value<bool> isCompleted = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => SyncProgressTableCompanion.insert(
                id: id,
                apiName: apiName,
                stepIndex: stepIndex,
                innerIndex: innerIndex,
                isCompleted: isCompleted,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncProgressTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncProgressTableTable,
      SyncProgress,
      $$SyncProgressTableTableFilterComposer,
      $$SyncProgressTableTableOrderingComposer,
      $$SyncProgressTableTableAnnotationComposer,
      $$SyncProgressTableTableCreateCompanionBuilder,
      $$SyncProgressTableTableUpdateCompanionBuilder,
      (
        SyncProgress,
        BaseReferences<_$AppDatabase, $SyncProgressTableTable, SyncProgress>,
      ),
      SyncProgress,
      PrefetchHooks Function()
    >;
typedef $$StateTableCreateCompanionBuilder =
    StateCompanion Function({
      required String stateNameEn,
      Value<int> code,
      required String stateNameHi,
      required String userId,
      required String pwd,
      Value<int> status,
      Value<int> status2,
    });
typedef $$StateTableUpdateCompanionBuilder =
    StateCompanion Function({
      Value<String> stateNameEn,
      Value<int> code,
      Value<String> stateNameHi,
      Value<String> userId,
      Value<String> pwd,
      Value<int> status,
      Value<int> status2,
    });

class $$StateTableFilterComposer extends Composer<_$AppDatabase, $StateTable> {
  $$StateTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get stateNameEn => $composableBuilder(
    column: $table.stateNameEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get stateNameHi => $composableBuilder(
    column: $table.stateNameHi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pwd => $composableBuilder(
    column: $table.pwd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get status2 => $composableBuilder(
    column: $table.status2,
    builder: (column) => ColumnFilters(column),
  );
}

class $$StateTableOrderingComposer
    extends Composer<_$AppDatabase, $StateTable> {
  $$StateTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get stateNameEn => $composableBuilder(
    column: $table.stateNameEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stateNameHi => $composableBuilder(
    column: $table.stateNameHi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pwd => $composableBuilder(
    column: $table.pwd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get status2 => $composableBuilder(
    column: $table.status2,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StateTableAnnotationComposer
    extends Composer<_$AppDatabase, $StateTable> {
  $$StateTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get stateNameEn => $composableBuilder(
    column: $table.stateNameEn,
    builder: (column) => column,
  );

  GeneratedColumn<int> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get stateNameHi => $composableBuilder(
    column: $table.stateNameHi,
    builder: (column) => column,
  );

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get pwd =>
      $composableBuilder(column: $table.pwd, builder: (column) => column);

  GeneratedColumn<int> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get status2 =>
      $composableBuilder(column: $table.status2, builder: (column) => column);
}

class $$StateTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StateTable,
          StateData,
          $$StateTableFilterComposer,
          $$StateTableOrderingComposer,
          $$StateTableAnnotationComposer,
          $$StateTableCreateCompanionBuilder,
          $$StateTableUpdateCompanionBuilder,
          (StateData, BaseReferences<_$AppDatabase, $StateTable, StateData>),
          StateData,
          PrefetchHooks Function()
        > {
  $$StateTableTableManager(_$AppDatabase db, $StateTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StateTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StateTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StateTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> stateNameEn = const Value.absent(),
                Value<int> code = const Value.absent(),
                Value<String> stateNameHi = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> pwd = const Value.absent(),
                Value<int> status = const Value.absent(),
                Value<int> status2 = const Value.absent(),
              }) => StateCompanion(
                stateNameEn: stateNameEn,
                code: code,
                stateNameHi: stateNameHi,
                userId: userId,
                pwd: pwd,
                status: status,
                status2: status2,
              ),
          createCompanionCallback:
              ({
                required String stateNameEn,
                Value<int> code = const Value.absent(),
                required String stateNameHi,
                required String userId,
                required String pwd,
                Value<int> status = const Value.absent(),
                Value<int> status2 = const Value.absent(),
              }) => StateCompanion.insert(
                stateNameEn: stateNameEn,
                code: code,
                stateNameHi: stateNameHi,
                userId: userId,
                pwd: pwd,
                status: status,
                status2: status2,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$StateTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StateTable,
      StateData,
      $$StateTableFilterComposer,
      $$StateTableOrderingComposer,
      $$StateTableAnnotationComposer,
      $$StateTableCreateCompanionBuilder,
      $$StateTableUpdateCompanionBuilder,
      (StateData, BaseReferences<_$AppDatabase, $StateTable, StateData>),
      StateData,
      PrefetchHooks Function()
    >;
typedef $$ResponseDataTableCreateCompanionBuilder =
    ResponseDataCompanion Function({
      Value<int> sno,
      required String url,
      required String soapaction,
      required String id,
      required String pwd,
      required String xmlData,
      required String response,
      required String syncTime,
    });
typedef $$ResponseDataTableUpdateCompanionBuilder =
    ResponseDataCompanion Function({
      Value<int> sno,
      Value<String> url,
      Value<String> soapaction,
      Value<String> id,
      Value<String> pwd,
      Value<String> xmlData,
      Value<String> response,
      Value<String> syncTime,
    });

class $$ResponseDataTableFilterComposer
    extends Composer<_$AppDatabase, $ResponseDataTable> {
  $$ResponseDataTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get sno => $composableBuilder(
    column: $table.sno,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get soapaction => $composableBuilder(
    column: $table.soapaction,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pwd => $composableBuilder(
    column: $table.pwd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get xmlData => $composableBuilder(
    column: $table.xmlData,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get response => $composableBuilder(
    column: $table.response,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncTime => $composableBuilder(
    column: $table.syncTime,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ResponseDataTableOrderingComposer
    extends Composer<_$AppDatabase, $ResponseDataTable> {
  $$ResponseDataTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get sno => $composableBuilder(
    column: $table.sno,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get soapaction => $composableBuilder(
    column: $table.soapaction,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pwd => $composableBuilder(
    column: $table.pwd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get xmlData => $composableBuilder(
    column: $table.xmlData,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get response => $composableBuilder(
    column: $table.response,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncTime => $composableBuilder(
    column: $table.syncTime,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ResponseDataTableAnnotationComposer
    extends Composer<_$AppDatabase, $ResponseDataTable> {
  $$ResponseDataTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get sno =>
      $composableBuilder(column: $table.sno, builder: (column) => column);

  GeneratedColumn<String> get url =>
      $composableBuilder(column: $table.url, builder: (column) => column);

  GeneratedColumn<String> get soapaction => $composableBuilder(
    column: $table.soapaction,
    builder: (column) => column,
  );

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get pwd =>
      $composableBuilder(column: $table.pwd, builder: (column) => column);

  GeneratedColumn<String> get xmlData =>
      $composableBuilder(column: $table.xmlData, builder: (column) => column);

  GeneratedColumn<String> get response =>
      $composableBuilder(column: $table.response, builder: (column) => column);

  GeneratedColumn<String> get syncTime =>
      $composableBuilder(column: $table.syncTime, builder: (column) => column);
}

class $$ResponseDataTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ResponseDataTable,
          ResponseDataData,
          $$ResponseDataTableFilterComposer,
          $$ResponseDataTableOrderingComposer,
          $$ResponseDataTableAnnotationComposer,
          $$ResponseDataTableCreateCompanionBuilder,
          $$ResponseDataTableUpdateCompanionBuilder,
          (
            ResponseDataData,
            BaseReferences<_$AppDatabase, $ResponseDataTable, ResponseDataData>,
          ),
          ResponseDataData,
          PrefetchHooks Function()
        > {
  $$ResponseDataTableTableManager(_$AppDatabase db, $ResponseDataTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ResponseDataTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ResponseDataTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ResponseDataTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> sno = const Value.absent(),
                Value<String> url = const Value.absent(),
                Value<String> soapaction = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> pwd = const Value.absent(),
                Value<String> xmlData = const Value.absent(),
                Value<String> response = const Value.absent(),
                Value<String> syncTime = const Value.absent(),
              }) => ResponseDataCompanion(
                sno: sno,
                url: url,
                soapaction: soapaction,
                id: id,
                pwd: pwd,
                xmlData: xmlData,
                response: response,
                syncTime: syncTime,
              ),
          createCompanionCallback:
              ({
                Value<int> sno = const Value.absent(),
                required String url,
                required String soapaction,
                required String id,
                required String pwd,
                required String xmlData,
                required String response,
                required String syncTime,
              }) => ResponseDataCompanion.insert(
                sno: sno,
                url: url,
                soapaction: soapaction,
                id: id,
                pwd: pwd,
                xmlData: xmlData,
                response: response,
                syncTime: syncTime,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ResponseDataTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ResponseDataTable,
      ResponseDataData,
      $$ResponseDataTableFilterComposer,
      $$ResponseDataTableOrderingComposer,
      $$ResponseDataTableAnnotationComposer,
      $$ResponseDataTableCreateCompanionBuilder,
      $$ResponseDataTableUpdateCompanionBuilder,
      (
        ResponseDataData,
        BaseReferences<_$AppDatabase, $ResponseDataTable, ResponseDataData>,
      ),
      ResponseDataData,
      PrefetchHooks Function()
    >;
typedef $$ApiLogsTableCreateCompanionBuilder =
    ApiLogsCompanion Function({
      Value<int> id,
      required String requestType,
      required String requestBody,
      Value<String?> responseBody,
      Value<String> status,
      required int step,
      Value<DateTime> createdAt,
    });
typedef $$ApiLogsTableUpdateCompanionBuilder =
    ApiLogsCompanion Function({
      Value<int> id,
      Value<String> requestType,
      Value<String> requestBody,
      Value<String?> responseBody,
      Value<String> status,
      Value<int> step,
      Value<DateTime> createdAt,
    });

class $$ApiLogsTableFilterComposer
    extends Composer<_$AppDatabase, $ApiLogsTable> {
  $$ApiLogsTableFilterComposer({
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

  ColumnFilters<String> get requestType => $composableBuilder(
    column: $table.requestType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get requestBody => $composableBuilder(
    column: $table.requestBody,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get responseBody => $composableBuilder(
    column: $table.responseBody,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get step => $composableBuilder(
    column: $table.step,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ApiLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $ApiLogsTable> {
  $$ApiLogsTableOrderingComposer({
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

  ColumnOrderings<String> get requestType => $composableBuilder(
    column: $table.requestType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get requestBody => $composableBuilder(
    column: $table.requestBody,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get responseBody => $composableBuilder(
    column: $table.responseBody,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get step => $composableBuilder(
    column: $table.step,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ApiLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ApiLogsTable> {
  $$ApiLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get requestType => $composableBuilder(
    column: $table.requestType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get requestBody => $composableBuilder(
    column: $table.requestBody,
    builder: (column) => column,
  );

  GeneratedColumn<String> get responseBody => $composableBuilder(
    column: $table.responseBody,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get step =>
      $composableBuilder(column: $table.step, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$ApiLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ApiLogsTable,
          ApiLog,
          $$ApiLogsTableFilterComposer,
          $$ApiLogsTableOrderingComposer,
          $$ApiLogsTableAnnotationComposer,
          $$ApiLogsTableCreateCompanionBuilder,
          $$ApiLogsTableUpdateCompanionBuilder,
          (ApiLog, BaseReferences<_$AppDatabase, $ApiLogsTable, ApiLog>),
          ApiLog,
          PrefetchHooks Function()
        > {
  $$ApiLogsTableTableManager(_$AppDatabase db, $ApiLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ApiLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ApiLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ApiLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> requestType = const Value.absent(),
                Value<String> requestBody = const Value.absent(),
                Value<String?> responseBody = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> step = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ApiLogsCompanion(
                id: id,
                requestType: requestType,
                requestBody: requestBody,
                responseBody: responseBody,
                status: status,
                step: step,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String requestType,
                required String requestBody,
                Value<String?> responseBody = const Value.absent(),
                Value<String> status = const Value.absent(),
                required int step,
                Value<DateTime> createdAt = const Value.absent(),
              }) => ApiLogsCompanion.insert(
                id: id,
                requestType: requestType,
                requestBody: requestBody,
                responseBody: responseBody,
                status: status,
                step: step,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ApiLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ApiLogsTable,
      ApiLog,
      $$ApiLogsTableFilterComposer,
      $$ApiLogsTableOrderingComposer,
      $$ApiLogsTableAnnotationComposer,
      $$ApiLogsTableCreateCompanionBuilder,
      $$ApiLogsTableUpdateCompanionBuilder,
      (ApiLog, BaseReferences<_$AppDatabase, $ApiLogsTable, ApiLog>),
      ApiLog,
      PrefetchHooks Function()
    >;
typedef $$AshaDetsNicTableCreateCompanionBuilder =
    AshaDetsNicCompanion Function({
      required String stateCode,
      required String stateName,
      required String districtCode,
      required String districtName,
      required String healthBlockCode,
      required String blockName,
      required String healthFacilityType,
      required String healthFacilityCode,
      required String phcName,
      required String healthSubFacilityCode,
      required String subPhcName,
      required String villageCode,
      required String villageName,
      required String name,
      Value<String?> talukaCode,
      required String talukaName,
      required String contactNo,
      required String aadharNo,
      required String ashaName,
      required String ashaId,
      required String ruralUrban,
      required String userName,
      required String pwd,
      required String asha_dets_nic_ex1,
      required String asha_dets_nic_ex2,
      required String districtMddsCode,
      required String ANM_ID,
      required String hprId,
      required String gender,
      required String healthSubFacilityMapped,
      required String totalVillageMapped,
      Value<int> rowid,
    });
typedef $$AshaDetsNicTableUpdateCompanionBuilder =
    AshaDetsNicCompanion Function({
      Value<String> stateCode,
      Value<String> stateName,
      Value<String> districtCode,
      Value<String> districtName,
      Value<String> healthBlockCode,
      Value<String> blockName,
      Value<String> healthFacilityType,
      Value<String> healthFacilityCode,
      Value<String> phcName,
      Value<String> healthSubFacilityCode,
      Value<String> subPhcName,
      Value<String> villageCode,
      Value<String> villageName,
      Value<String> name,
      Value<String?> talukaCode,
      Value<String> talukaName,
      Value<String> contactNo,
      Value<String> aadharNo,
      Value<String> ashaName,
      Value<String> ashaId,
      Value<String> ruralUrban,
      Value<String> userName,
      Value<String> pwd,
      Value<String> asha_dets_nic_ex1,
      Value<String> asha_dets_nic_ex2,
      Value<String> districtMddsCode,
      Value<String> ANM_ID,
      Value<String> hprId,
      Value<String> gender,
      Value<String> healthSubFacilityMapped,
      Value<String> totalVillageMapped,
      Value<int> rowid,
    });

class $$AshaDetsNicTableFilterComposer
    extends Composer<_$AppDatabase, $AshaDetsNicTable> {
  $$AshaDetsNicTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get stateCode => $composableBuilder(
    column: $table.stateCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get stateName => $composableBuilder(
    column: $table.stateName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get districtCode => $composableBuilder(
    column: $table.districtCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get districtName => $composableBuilder(
    column: $table.districtName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get healthBlockCode => $composableBuilder(
    column: $table.healthBlockCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get blockName => $composableBuilder(
    column: $table.blockName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get healthFacilityType => $composableBuilder(
    column: $table.healthFacilityType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get healthFacilityCode => $composableBuilder(
    column: $table.healthFacilityCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phcName => $composableBuilder(
    column: $table.phcName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get healthSubFacilityCode => $composableBuilder(
    column: $table.healthSubFacilityCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subPhcName => $composableBuilder(
    column: $table.subPhcName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get villageCode => $composableBuilder(
    column: $table.villageCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get villageName => $composableBuilder(
    column: $table.villageName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get talukaCode => $composableBuilder(
    column: $table.talukaCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get talukaName => $composableBuilder(
    column: $table.talukaName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contactNo => $composableBuilder(
    column: $table.contactNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get aadharNo => $composableBuilder(
    column: $table.aadharNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ashaName => $composableBuilder(
    column: $table.ashaName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ashaId => $composableBuilder(
    column: $table.ashaId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ruralUrban => $composableBuilder(
    column: $table.ruralUrban,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userName => $composableBuilder(
    column: $table.userName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pwd => $composableBuilder(
    column: $table.pwd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get asha_dets_nic_ex1 => $composableBuilder(
    column: $table.asha_dets_nic_ex1,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get asha_dets_nic_ex2 => $composableBuilder(
    column: $table.asha_dets_nic_ex2,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get districtMddsCode => $composableBuilder(
    column: $table.districtMddsCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ANM_ID => $composableBuilder(
    column: $table.ANM_ID,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hprId => $composableBuilder(
    column: $table.hprId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get healthSubFacilityMapped => $composableBuilder(
    column: $table.healthSubFacilityMapped,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get totalVillageMapped => $composableBuilder(
    column: $table.totalVillageMapped,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AshaDetsNicTableOrderingComposer
    extends Composer<_$AppDatabase, $AshaDetsNicTable> {
  $$AshaDetsNicTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get stateCode => $composableBuilder(
    column: $table.stateCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stateName => $composableBuilder(
    column: $table.stateName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get districtCode => $composableBuilder(
    column: $table.districtCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get districtName => $composableBuilder(
    column: $table.districtName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get healthBlockCode => $composableBuilder(
    column: $table.healthBlockCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get blockName => $composableBuilder(
    column: $table.blockName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get healthFacilityType => $composableBuilder(
    column: $table.healthFacilityType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get healthFacilityCode => $composableBuilder(
    column: $table.healthFacilityCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phcName => $composableBuilder(
    column: $table.phcName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get healthSubFacilityCode => $composableBuilder(
    column: $table.healthSubFacilityCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subPhcName => $composableBuilder(
    column: $table.subPhcName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get villageCode => $composableBuilder(
    column: $table.villageCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get villageName => $composableBuilder(
    column: $table.villageName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get talukaCode => $composableBuilder(
    column: $table.talukaCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get talukaName => $composableBuilder(
    column: $table.talukaName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contactNo => $composableBuilder(
    column: $table.contactNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get aadharNo => $composableBuilder(
    column: $table.aadharNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ashaName => $composableBuilder(
    column: $table.ashaName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ashaId => $composableBuilder(
    column: $table.ashaId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ruralUrban => $composableBuilder(
    column: $table.ruralUrban,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userName => $composableBuilder(
    column: $table.userName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pwd => $composableBuilder(
    column: $table.pwd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get asha_dets_nic_ex1 => $composableBuilder(
    column: $table.asha_dets_nic_ex1,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get asha_dets_nic_ex2 => $composableBuilder(
    column: $table.asha_dets_nic_ex2,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get districtMddsCode => $composableBuilder(
    column: $table.districtMddsCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ANM_ID => $composableBuilder(
    column: $table.ANM_ID,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hprId => $composableBuilder(
    column: $table.hprId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get healthSubFacilityMapped => $composableBuilder(
    column: $table.healthSubFacilityMapped,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get totalVillageMapped => $composableBuilder(
    column: $table.totalVillageMapped,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AshaDetsNicTableAnnotationComposer
    extends Composer<_$AppDatabase, $AshaDetsNicTable> {
  $$AshaDetsNicTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get stateCode =>
      $composableBuilder(column: $table.stateCode, builder: (column) => column);

  GeneratedColumn<String> get stateName =>
      $composableBuilder(column: $table.stateName, builder: (column) => column);

  GeneratedColumn<String> get districtCode => $composableBuilder(
    column: $table.districtCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get districtName => $composableBuilder(
    column: $table.districtName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get healthBlockCode => $composableBuilder(
    column: $table.healthBlockCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get blockName =>
      $composableBuilder(column: $table.blockName, builder: (column) => column);

  GeneratedColumn<String> get healthFacilityType => $composableBuilder(
    column: $table.healthFacilityType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get healthFacilityCode => $composableBuilder(
    column: $table.healthFacilityCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get phcName =>
      $composableBuilder(column: $table.phcName, builder: (column) => column);

  GeneratedColumn<String> get healthSubFacilityCode => $composableBuilder(
    column: $table.healthSubFacilityCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get subPhcName => $composableBuilder(
    column: $table.subPhcName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get villageCode => $composableBuilder(
    column: $table.villageCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get villageName => $composableBuilder(
    column: $table.villageName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get talukaCode => $composableBuilder(
    column: $table.talukaCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get talukaName => $composableBuilder(
    column: $table.talukaName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get contactNo =>
      $composableBuilder(column: $table.contactNo, builder: (column) => column);

  GeneratedColumn<String> get aadharNo =>
      $composableBuilder(column: $table.aadharNo, builder: (column) => column);

  GeneratedColumn<String> get ashaName =>
      $composableBuilder(column: $table.ashaName, builder: (column) => column);

  GeneratedColumn<String> get ashaId =>
      $composableBuilder(column: $table.ashaId, builder: (column) => column);

  GeneratedColumn<String> get ruralUrban => $composableBuilder(
    column: $table.ruralUrban,
    builder: (column) => column,
  );

  GeneratedColumn<String> get userName =>
      $composableBuilder(column: $table.userName, builder: (column) => column);

  GeneratedColumn<String> get pwd =>
      $composableBuilder(column: $table.pwd, builder: (column) => column);

  GeneratedColumn<String> get asha_dets_nic_ex1 => $composableBuilder(
    column: $table.asha_dets_nic_ex1,
    builder: (column) => column,
  );

  GeneratedColumn<String> get asha_dets_nic_ex2 => $composableBuilder(
    column: $table.asha_dets_nic_ex2,
    builder: (column) => column,
  );

  GeneratedColumn<String> get districtMddsCode => $composableBuilder(
    column: $table.districtMddsCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ANM_ID =>
      $composableBuilder(column: $table.ANM_ID, builder: (column) => column);

  GeneratedColumn<String> get hprId =>
      $composableBuilder(column: $table.hprId, builder: (column) => column);

  GeneratedColumn<String> get gender =>
      $composableBuilder(column: $table.gender, builder: (column) => column);

  GeneratedColumn<String> get healthSubFacilityMapped => $composableBuilder(
    column: $table.healthSubFacilityMapped,
    builder: (column) => column,
  );

  GeneratedColumn<String> get totalVillageMapped => $composableBuilder(
    column: $table.totalVillageMapped,
    builder: (column) => column,
  );
}

class $$AshaDetsNicTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AshaDetsNicTable,
          AshaDetsNicData,
          $$AshaDetsNicTableFilterComposer,
          $$AshaDetsNicTableOrderingComposer,
          $$AshaDetsNicTableAnnotationComposer,
          $$AshaDetsNicTableCreateCompanionBuilder,
          $$AshaDetsNicTableUpdateCompanionBuilder,
          (
            AshaDetsNicData,
            BaseReferences<_$AppDatabase, $AshaDetsNicTable, AshaDetsNicData>,
          ),
          AshaDetsNicData,
          PrefetchHooks Function()
        > {
  $$AshaDetsNicTableTableManager(_$AppDatabase db, $AshaDetsNicTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AshaDetsNicTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AshaDetsNicTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AshaDetsNicTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> stateCode = const Value.absent(),
                Value<String> stateName = const Value.absent(),
                Value<String> districtCode = const Value.absent(),
                Value<String> districtName = const Value.absent(),
                Value<String> healthBlockCode = const Value.absent(),
                Value<String> blockName = const Value.absent(),
                Value<String> healthFacilityType = const Value.absent(),
                Value<String> healthFacilityCode = const Value.absent(),
                Value<String> phcName = const Value.absent(),
                Value<String> healthSubFacilityCode = const Value.absent(),
                Value<String> subPhcName = const Value.absent(),
                Value<String> villageCode = const Value.absent(),
                Value<String> villageName = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> talukaCode = const Value.absent(),
                Value<String> talukaName = const Value.absent(),
                Value<String> contactNo = const Value.absent(),
                Value<String> aadharNo = const Value.absent(),
                Value<String> ashaName = const Value.absent(),
                Value<String> ashaId = const Value.absent(),
                Value<String> ruralUrban = const Value.absent(),
                Value<String> userName = const Value.absent(),
                Value<String> pwd = const Value.absent(),
                Value<String> asha_dets_nic_ex1 = const Value.absent(),
                Value<String> asha_dets_nic_ex2 = const Value.absent(),
                Value<String> districtMddsCode = const Value.absent(),
                Value<String> ANM_ID = const Value.absent(),
                Value<String> hprId = const Value.absent(),
                Value<String> gender = const Value.absent(),
                Value<String> healthSubFacilityMapped = const Value.absent(),
                Value<String> totalVillageMapped = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AshaDetsNicCompanion(
                stateCode: stateCode,
                stateName: stateName,
                districtCode: districtCode,
                districtName: districtName,
                healthBlockCode: healthBlockCode,
                blockName: blockName,
                healthFacilityType: healthFacilityType,
                healthFacilityCode: healthFacilityCode,
                phcName: phcName,
                healthSubFacilityCode: healthSubFacilityCode,
                subPhcName: subPhcName,
                villageCode: villageCode,
                villageName: villageName,
                name: name,
                talukaCode: talukaCode,
                talukaName: talukaName,
                contactNo: contactNo,
                aadharNo: aadharNo,
                ashaName: ashaName,
                ashaId: ashaId,
                ruralUrban: ruralUrban,
                userName: userName,
                pwd: pwd,
                asha_dets_nic_ex1: asha_dets_nic_ex1,
                asha_dets_nic_ex2: asha_dets_nic_ex2,
                districtMddsCode: districtMddsCode,
                ANM_ID: ANM_ID,
                hprId: hprId,
                gender: gender,
                healthSubFacilityMapped: healthSubFacilityMapped,
                totalVillageMapped: totalVillageMapped,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String stateCode,
                required String stateName,
                required String districtCode,
                required String districtName,
                required String healthBlockCode,
                required String blockName,
                required String healthFacilityType,
                required String healthFacilityCode,
                required String phcName,
                required String healthSubFacilityCode,
                required String subPhcName,
                required String villageCode,
                required String villageName,
                required String name,
                Value<String?> talukaCode = const Value.absent(),
                required String talukaName,
                required String contactNo,
                required String aadharNo,
                required String ashaName,
                required String ashaId,
                required String ruralUrban,
                required String userName,
                required String pwd,
                required String asha_dets_nic_ex1,
                required String asha_dets_nic_ex2,
                required String districtMddsCode,
                required String ANM_ID,
                required String hprId,
                required String gender,
                required String healthSubFacilityMapped,
                required String totalVillageMapped,
                Value<int> rowid = const Value.absent(),
              }) => AshaDetsNicCompanion.insert(
                stateCode: stateCode,
                stateName: stateName,
                districtCode: districtCode,
                districtName: districtName,
                healthBlockCode: healthBlockCode,
                blockName: blockName,
                healthFacilityType: healthFacilityType,
                healthFacilityCode: healthFacilityCode,
                phcName: phcName,
                healthSubFacilityCode: healthSubFacilityCode,
                subPhcName: subPhcName,
                villageCode: villageCode,
                villageName: villageName,
                name: name,
                talukaCode: talukaCode,
                talukaName: talukaName,
                contactNo: contactNo,
                aadharNo: aadharNo,
                ashaName: ashaName,
                ashaId: ashaId,
                ruralUrban: ruralUrban,
                userName: userName,
                pwd: pwd,
                asha_dets_nic_ex1: asha_dets_nic_ex1,
                asha_dets_nic_ex2: asha_dets_nic_ex2,
                districtMddsCode: districtMddsCode,
                ANM_ID: ANM_ID,
                hprId: hprId,
                gender: gender,
                healthSubFacilityMapped: healthSubFacilityMapped,
                totalVillageMapped: totalVillageMapped,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AshaDetsNicTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AshaDetsNicTable,
      AshaDetsNicData,
      $$AshaDetsNicTableFilterComposer,
      $$AshaDetsNicTableOrderingComposer,
      $$AshaDetsNicTableAnnotationComposer,
      $$AshaDetsNicTableCreateCompanionBuilder,
      $$AshaDetsNicTableUpdateCompanionBuilder,
      (
        AshaDetsNicData,
        BaseReferences<_$AppDatabase, $AshaDetsNicTable, AshaDetsNicData>,
      ),
      AshaDetsNicData,
      PrefetchHooks Function()
    >;
typedef $$VillageDetsTableCreateCompanionBuilder =
    VillageDetsCompanion Function({
      Value<int> id,
      Value<String?> villageCode,
      Value<String?> villageName,
      Value<String?> subCenterCode,
      Value<String?> vilagePopulation,
      Value<int?> eligibleCouple,
      Value<int?> estimatedPw,
      Value<int?> estimatedInfant,
      Value<String?> pchLandline,
      Value<String?> phcMob,
      Value<String?> fruName,
      Value<String?> fruLandline,
      Value<String?> fruMob,
      Value<String?> transportMob,
      Value<String?> transportLandline,
      Value<String?> createdBy,
      Value<String?> createdOn,
      Value<String?> updatedBy,
      Value<String?> updatedOn,
      Value<String?> phcName,
      Value<String?> phcAddress,
      Value<String?> fruAddress,
      Value<int?> anmcount,
      Value<int?> ashacount,
      Value<int?> awwcount,
      Value<int?> mpwcount,
      Value<String?> add1,
      Value<String?> add2,
      Value<String?> villageEx1,
      Value<int> ecCount,
      Value<int> ecTrackingCount,
      Value<int> pwCount,
      Value<int> pwMedicalCount,
      Value<int> ancCount,
      Value<int> deliveryCount,
      Value<int> pncCount,
      Value<int> infantCount,
      Value<int> infantPncCount,
      Value<int> childRegistrationCount,
      Value<int> vaccinationCount,
      Value<int> childMedicalCount,
      Value<int> ecCountDownloadStatus,
      Value<int> ecTrackingCountDownloadStatus,
      Value<int> pwCountDownloadStatus,
      Value<int> pwMedicalCountDownloadStatus,
      Value<int> ancCountDownloadStatus,
      Value<int> deliveryCountDownloadStatus,
      Value<int> pncCountDownloadStatus,
      Value<int> infantCountDownloadStatus,
      Value<int> infantPncCountDownloadStatus,
      Value<int> childRegCountDownloadStatus,
      Value<int> vaccinationCountDownloadStatus,
      Value<int> childMedicalCountDownloadStatus,
      Value<int> fullDownloadStatus,
      Value<String?> subCenterName,
      Value<String?> facilityName,
      Value<String?> healthFacilityCode,
      Value<String?> talukaCode,
      Value<String?> talukaName,
      Value<String?> blockCode,
      Value<String?> blockName,
      Value<String?> districtCode,
      Value<String?> districtName,
      Value<int> abhaCountDownloadStatus,
      Value<String?> stateCode,
      Value<String?> healthFacilityType,
    });
typedef $$VillageDetsTableUpdateCompanionBuilder =
    VillageDetsCompanion Function({
      Value<int> id,
      Value<String?> villageCode,
      Value<String?> villageName,
      Value<String?> subCenterCode,
      Value<String?> vilagePopulation,
      Value<int?> eligibleCouple,
      Value<int?> estimatedPw,
      Value<int?> estimatedInfant,
      Value<String?> pchLandline,
      Value<String?> phcMob,
      Value<String?> fruName,
      Value<String?> fruLandline,
      Value<String?> fruMob,
      Value<String?> transportMob,
      Value<String?> transportLandline,
      Value<String?> createdBy,
      Value<String?> createdOn,
      Value<String?> updatedBy,
      Value<String?> updatedOn,
      Value<String?> phcName,
      Value<String?> phcAddress,
      Value<String?> fruAddress,
      Value<int?> anmcount,
      Value<int?> ashacount,
      Value<int?> awwcount,
      Value<int?> mpwcount,
      Value<String?> add1,
      Value<String?> add2,
      Value<String?> villageEx1,
      Value<int> ecCount,
      Value<int> ecTrackingCount,
      Value<int> pwCount,
      Value<int> pwMedicalCount,
      Value<int> ancCount,
      Value<int> deliveryCount,
      Value<int> pncCount,
      Value<int> infantCount,
      Value<int> infantPncCount,
      Value<int> childRegistrationCount,
      Value<int> vaccinationCount,
      Value<int> childMedicalCount,
      Value<int> ecCountDownloadStatus,
      Value<int> ecTrackingCountDownloadStatus,
      Value<int> pwCountDownloadStatus,
      Value<int> pwMedicalCountDownloadStatus,
      Value<int> ancCountDownloadStatus,
      Value<int> deliveryCountDownloadStatus,
      Value<int> pncCountDownloadStatus,
      Value<int> infantCountDownloadStatus,
      Value<int> infantPncCountDownloadStatus,
      Value<int> childRegCountDownloadStatus,
      Value<int> vaccinationCountDownloadStatus,
      Value<int> childMedicalCountDownloadStatus,
      Value<int> fullDownloadStatus,
      Value<String?> subCenterName,
      Value<String?> facilityName,
      Value<String?> healthFacilityCode,
      Value<String?> talukaCode,
      Value<String?> talukaName,
      Value<String?> blockCode,
      Value<String?> blockName,
      Value<String?> districtCode,
      Value<String?> districtName,
      Value<int> abhaCountDownloadStatus,
      Value<String?> stateCode,
      Value<String?> healthFacilityType,
    });

class $$VillageDetsTableFilterComposer
    extends Composer<_$AppDatabase, $VillageDetsTable> {
  $$VillageDetsTableFilterComposer({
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

  ColumnFilters<String> get villageCode => $composableBuilder(
    column: $table.villageCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get villageName => $composableBuilder(
    column: $table.villageName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subCenterCode => $composableBuilder(
    column: $table.subCenterCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get vilagePopulation => $composableBuilder(
    column: $table.vilagePopulation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get eligibleCouple => $composableBuilder(
    column: $table.eligibleCouple,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get estimatedPw => $composableBuilder(
    column: $table.estimatedPw,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get estimatedInfant => $composableBuilder(
    column: $table.estimatedInfant,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pchLandline => $composableBuilder(
    column: $table.pchLandline,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phcMob => $composableBuilder(
    column: $table.phcMob,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fruName => $composableBuilder(
    column: $table.fruName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fruLandline => $composableBuilder(
    column: $table.fruLandline,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fruMob => $composableBuilder(
    column: $table.fruMob,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transportMob => $composableBuilder(
    column: $table.transportMob,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transportLandline => $composableBuilder(
    column: $table.transportLandline,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdOn => $composableBuilder(
    column: $table.createdOn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedOn => $composableBuilder(
    column: $table.updatedOn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phcName => $composableBuilder(
    column: $table.phcName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phcAddress => $composableBuilder(
    column: $table.phcAddress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fruAddress => $composableBuilder(
    column: $table.fruAddress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get anmcount => $composableBuilder(
    column: $table.anmcount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ashacount => $composableBuilder(
    column: $table.ashacount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get awwcount => $composableBuilder(
    column: $table.awwcount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get mpwcount => $composableBuilder(
    column: $table.mpwcount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get add1 => $composableBuilder(
    column: $table.add1,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get add2 => $composableBuilder(
    column: $table.add2,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get villageEx1 => $composableBuilder(
    column: $table.villageEx1,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ecCount => $composableBuilder(
    column: $table.ecCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ecTrackingCount => $composableBuilder(
    column: $table.ecTrackingCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pwCount => $composableBuilder(
    column: $table.pwCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pwMedicalCount => $composableBuilder(
    column: $table.pwMedicalCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ancCount => $composableBuilder(
    column: $table.ancCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deliveryCount => $composableBuilder(
    column: $table.deliveryCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pncCount => $composableBuilder(
    column: $table.pncCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get infantCount => $composableBuilder(
    column: $table.infantCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get infantPncCount => $composableBuilder(
    column: $table.infantPncCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get childRegistrationCount => $composableBuilder(
    column: $table.childRegistrationCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get vaccinationCount => $composableBuilder(
    column: $table.vaccinationCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get childMedicalCount => $composableBuilder(
    column: $table.childMedicalCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ecCountDownloadStatus => $composableBuilder(
    column: $table.ecCountDownloadStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ecTrackingCountDownloadStatus => $composableBuilder(
    column: $table.ecTrackingCountDownloadStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pwCountDownloadStatus => $composableBuilder(
    column: $table.pwCountDownloadStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pwMedicalCountDownloadStatus => $composableBuilder(
    column: $table.pwMedicalCountDownloadStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ancCountDownloadStatus => $composableBuilder(
    column: $table.ancCountDownloadStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deliveryCountDownloadStatus => $composableBuilder(
    column: $table.deliveryCountDownloadStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pncCountDownloadStatus => $composableBuilder(
    column: $table.pncCountDownloadStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get infantCountDownloadStatus => $composableBuilder(
    column: $table.infantCountDownloadStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get infantPncCountDownloadStatus => $composableBuilder(
    column: $table.infantPncCountDownloadStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get childRegCountDownloadStatus => $composableBuilder(
    column: $table.childRegCountDownloadStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get vaccinationCountDownloadStatus => $composableBuilder(
    column: $table.vaccinationCountDownloadStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get childMedicalCountDownloadStatus => $composableBuilder(
    column: $table.childMedicalCountDownloadStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fullDownloadStatus => $composableBuilder(
    column: $table.fullDownloadStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subCenterName => $composableBuilder(
    column: $table.subCenterName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get facilityName => $composableBuilder(
    column: $table.facilityName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get healthFacilityCode => $composableBuilder(
    column: $table.healthFacilityCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get talukaCode => $composableBuilder(
    column: $table.talukaCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get talukaName => $composableBuilder(
    column: $table.talukaName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get blockCode => $composableBuilder(
    column: $table.blockCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get blockName => $composableBuilder(
    column: $table.blockName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get districtCode => $composableBuilder(
    column: $table.districtCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get districtName => $composableBuilder(
    column: $table.districtName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get abhaCountDownloadStatus => $composableBuilder(
    column: $table.abhaCountDownloadStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get stateCode => $composableBuilder(
    column: $table.stateCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get healthFacilityType => $composableBuilder(
    column: $table.healthFacilityType,
    builder: (column) => ColumnFilters(column),
  );
}

class $$VillageDetsTableOrderingComposer
    extends Composer<_$AppDatabase, $VillageDetsTable> {
  $$VillageDetsTableOrderingComposer({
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

  ColumnOrderings<String> get villageCode => $composableBuilder(
    column: $table.villageCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get villageName => $composableBuilder(
    column: $table.villageName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subCenterCode => $composableBuilder(
    column: $table.subCenterCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get vilagePopulation => $composableBuilder(
    column: $table.vilagePopulation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get eligibleCouple => $composableBuilder(
    column: $table.eligibleCouple,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get estimatedPw => $composableBuilder(
    column: $table.estimatedPw,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get estimatedInfant => $composableBuilder(
    column: $table.estimatedInfant,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pchLandline => $composableBuilder(
    column: $table.pchLandline,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phcMob => $composableBuilder(
    column: $table.phcMob,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fruName => $composableBuilder(
    column: $table.fruName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fruLandline => $composableBuilder(
    column: $table.fruLandline,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fruMob => $composableBuilder(
    column: $table.fruMob,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transportMob => $composableBuilder(
    column: $table.transportMob,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transportLandline => $composableBuilder(
    column: $table.transportLandline,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdOn => $composableBuilder(
    column: $table.createdOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedOn => $composableBuilder(
    column: $table.updatedOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phcName => $composableBuilder(
    column: $table.phcName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phcAddress => $composableBuilder(
    column: $table.phcAddress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fruAddress => $composableBuilder(
    column: $table.fruAddress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get anmcount => $composableBuilder(
    column: $table.anmcount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ashacount => $composableBuilder(
    column: $table.ashacount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get awwcount => $composableBuilder(
    column: $table.awwcount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get mpwcount => $composableBuilder(
    column: $table.mpwcount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get add1 => $composableBuilder(
    column: $table.add1,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get add2 => $composableBuilder(
    column: $table.add2,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get villageEx1 => $composableBuilder(
    column: $table.villageEx1,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ecCount => $composableBuilder(
    column: $table.ecCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ecTrackingCount => $composableBuilder(
    column: $table.ecTrackingCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pwCount => $composableBuilder(
    column: $table.pwCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pwMedicalCount => $composableBuilder(
    column: $table.pwMedicalCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ancCount => $composableBuilder(
    column: $table.ancCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deliveryCount => $composableBuilder(
    column: $table.deliveryCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pncCount => $composableBuilder(
    column: $table.pncCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get infantCount => $composableBuilder(
    column: $table.infantCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get infantPncCount => $composableBuilder(
    column: $table.infantPncCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get childRegistrationCount => $composableBuilder(
    column: $table.childRegistrationCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get vaccinationCount => $composableBuilder(
    column: $table.vaccinationCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get childMedicalCount => $composableBuilder(
    column: $table.childMedicalCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ecCountDownloadStatus => $composableBuilder(
    column: $table.ecCountDownloadStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ecTrackingCountDownloadStatus => $composableBuilder(
    column: $table.ecTrackingCountDownloadStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pwCountDownloadStatus => $composableBuilder(
    column: $table.pwCountDownloadStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pwMedicalCountDownloadStatus => $composableBuilder(
    column: $table.pwMedicalCountDownloadStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ancCountDownloadStatus => $composableBuilder(
    column: $table.ancCountDownloadStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deliveryCountDownloadStatus => $composableBuilder(
    column: $table.deliveryCountDownloadStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pncCountDownloadStatus => $composableBuilder(
    column: $table.pncCountDownloadStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get infantCountDownloadStatus => $composableBuilder(
    column: $table.infantCountDownloadStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get infantPncCountDownloadStatus => $composableBuilder(
    column: $table.infantPncCountDownloadStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get childRegCountDownloadStatus => $composableBuilder(
    column: $table.childRegCountDownloadStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get vaccinationCountDownloadStatus => $composableBuilder(
    column: $table.vaccinationCountDownloadStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get childMedicalCountDownloadStatus =>
      $composableBuilder(
        column: $table.childMedicalCountDownloadStatus,
        builder: (column) => ColumnOrderings(column),
      );

  ColumnOrderings<int> get fullDownloadStatus => $composableBuilder(
    column: $table.fullDownloadStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subCenterName => $composableBuilder(
    column: $table.subCenterName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get facilityName => $composableBuilder(
    column: $table.facilityName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get healthFacilityCode => $composableBuilder(
    column: $table.healthFacilityCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get talukaCode => $composableBuilder(
    column: $table.talukaCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get talukaName => $composableBuilder(
    column: $table.talukaName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get blockCode => $composableBuilder(
    column: $table.blockCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get blockName => $composableBuilder(
    column: $table.blockName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get districtCode => $composableBuilder(
    column: $table.districtCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get districtName => $composableBuilder(
    column: $table.districtName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get abhaCountDownloadStatus => $composableBuilder(
    column: $table.abhaCountDownloadStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stateCode => $composableBuilder(
    column: $table.stateCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get healthFacilityType => $composableBuilder(
    column: $table.healthFacilityType,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VillageDetsTableAnnotationComposer
    extends Composer<_$AppDatabase, $VillageDetsTable> {
  $$VillageDetsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get villageCode => $composableBuilder(
    column: $table.villageCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get villageName => $composableBuilder(
    column: $table.villageName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get subCenterCode => $composableBuilder(
    column: $table.subCenterCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get vilagePopulation => $composableBuilder(
    column: $table.vilagePopulation,
    builder: (column) => column,
  );

  GeneratedColumn<int> get eligibleCouple => $composableBuilder(
    column: $table.eligibleCouple,
    builder: (column) => column,
  );

  GeneratedColumn<int> get estimatedPw => $composableBuilder(
    column: $table.estimatedPw,
    builder: (column) => column,
  );

  GeneratedColumn<int> get estimatedInfant => $composableBuilder(
    column: $table.estimatedInfant,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pchLandline => $composableBuilder(
    column: $table.pchLandline,
    builder: (column) => column,
  );

  GeneratedColumn<String> get phcMob =>
      $composableBuilder(column: $table.phcMob, builder: (column) => column);

  GeneratedColumn<String> get fruName =>
      $composableBuilder(column: $table.fruName, builder: (column) => column);

  GeneratedColumn<String> get fruLandline => $composableBuilder(
    column: $table.fruLandline,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fruMob =>
      $composableBuilder(column: $table.fruMob, builder: (column) => column);

  GeneratedColumn<String> get transportMob => $composableBuilder(
    column: $table.transportMob,
    builder: (column) => column,
  );

  GeneratedColumn<String> get transportLandline => $composableBuilder(
    column: $table.transportLandline,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<String> get createdOn =>
      $composableBuilder(column: $table.createdOn, builder: (column) => column);

  GeneratedColumn<String> get updatedBy =>
      $composableBuilder(column: $table.updatedBy, builder: (column) => column);

  GeneratedColumn<String> get updatedOn =>
      $composableBuilder(column: $table.updatedOn, builder: (column) => column);

  GeneratedColumn<String> get phcName =>
      $composableBuilder(column: $table.phcName, builder: (column) => column);

  GeneratedColumn<String> get phcAddress => $composableBuilder(
    column: $table.phcAddress,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fruAddress => $composableBuilder(
    column: $table.fruAddress,
    builder: (column) => column,
  );

  GeneratedColumn<int> get anmcount =>
      $composableBuilder(column: $table.anmcount, builder: (column) => column);

  GeneratedColumn<int> get ashacount =>
      $composableBuilder(column: $table.ashacount, builder: (column) => column);

  GeneratedColumn<int> get awwcount =>
      $composableBuilder(column: $table.awwcount, builder: (column) => column);

  GeneratedColumn<int> get mpwcount =>
      $composableBuilder(column: $table.mpwcount, builder: (column) => column);

  GeneratedColumn<String> get add1 =>
      $composableBuilder(column: $table.add1, builder: (column) => column);

  GeneratedColumn<String> get add2 =>
      $composableBuilder(column: $table.add2, builder: (column) => column);

  GeneratedColumn<String> get villageEx1 => $composableBuilder(
    column: $table.villageEx1,
    builder: (column) => column,
  );

  GeneratedColumn<int> get ecCount =>
      $composableBuilder(column: $table.ecCount, builder: (column) => column);

  GeneratedColumn<int> get ecTrackingCount => $composableBuilder(
    column: $table.ecTrackingCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get pwCount =>
      $composableBuilder(column: $table.pwCount, builder: (column) => column);

  GeneratedColumn<int> get pwMedicalCount => $composableBuilder(
    column: $table.pwMedicalCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get ancCount =>
      $composableBuilder(column: $table.ancCount, builder: (column) => column);

  GeneratedColumn<int> get deliveryCount => $composableBuilder(
    column: $table.deliveryCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get pncCount =>
      $composableBuilder(column: $table.pncCount, builder: (column) => column);

  GeneratedColumn<int> get infantCount => $composableBuilder(
    column: $table.infantCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get infantPncCount => $composableBuilder(
    column: $table.infantPncCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get childRegistrationCount => $composableBuilder(
    column: $table.childRegistrationCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get vaccinationCount => $composableBuilder(
    column: $table.vaccinationCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get childMedicalCount => $composableBuilder(
    column: $table.childMedicalCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get ecCountDownloadStatus => $composableBuilder(
    column: $table.ecCountDownloadStatus,
    builder: (column) => column,
  );

  GeneratedColumn<int> get ecTrackingCountDownloadStatus => $composableBuilder(
    column: $table.ecTrackingCountDownloadStatus,
    builder: (column) => column,
  );

  GeneratedColumn<int> get pwCountDownloadStatus => $composableBuilder(
    column: $table.pwCountDownloadStatus,
    builder: (column) => column,
  );

  GeneratedColumn<int> get pwMedicalCountDownloadStatus => $composableBuilder(
    column: $table.pwMedicalCountDownloadStatus,
    builder: (column) => column,
  );

  GeneratedColumn<int> get ancCountDownloadStatus => $composableBuilder(
    column: $table.ancCountDownloadStatus,
    builder: (column) => column,
  );

  GeneratedColumn<int> get deliveryCountDownloadStatus => $composableBuilder(
    column: $table.deliveryCountDownloadStatus,
    builder: (column) => column,
  );

  GeneratedColumn<int> get pncCountDownloadStatus => $composableBuilder(
    column: $table.pncCountDownloadStatus,
    builder: (column) => column,
  );

  GeneratedColumn<int> get infantCountDownloadStatus => $composableBuilder(
    column: $table.infantCountDownloadStatus,
    builder: (column) => column,
  );

  GeneratedColumn<int> get infantPncCountDownloadStatus => $composableBuilder(
    column: $table.infantPncCountDownloadStatus,
    builder: (column) => column,
  );

  GeneratedColumn<int> get childRegCountDownloadStatus => $composableBuilder(
    column: $table.childRegCountDownloadStatus,
    builder: (column) => column,
  );

  GeneratedColumn<int> get vaccinationCountDownloadStatus => $composableBuilder(
    column: $table.vaccinationCountDownloadStatus,
    builder: (column) => column,
  );

  GeneratedColumn<int> get childMedicalCountDownloadStatus =>
      $composableBuilder(
        column: $table.childMedicalCountDownloadStatus,
        builder: (column) => column,
      );

  GeneratedColumn<int> get fullDownloadStatus => $composableBuilder(
    column: $table.fullDownloadStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get subCenterName => $composableBuilder(
    column: $table.subCenterName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get facilityName => $composableBuilder(
    column: $table.facilityName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get healthFacilityCode => $composableBuilder(
    column: $table.healthFacilityCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get talukaCode => $composableBuilder(
    column: $table.talukaCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get talukaName => $composableBuilder(
    column: $table.talukaName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get blockCode =>
      $composableBuilder(column: $table.blockCode, builder: (column) => column);

  GeneratedColumn<String> get blockName =>
      $composableBuilder(column: $table.blockName, builder: (column) => column);

  GeneratedColumn<String> get districtCode => $composableBuilder(
    column: $table.districtCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get districtName => $composableBuilder(
    column: $table.districtName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get abhaCountDownloadStatus => $composableBuilder(
    column: $table.abhaCountDownloadStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get stateCode =>
      $composableBuilder(column: $table.stateCode, builder: (column) => column);

  GeneratedColumn<String> get healthFacilityType => $composableBuilder(
    column: $table.healthFacilityType,
    builder: (column) => column,
  );
}

class $$VillageDetsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VillageDetsTable,
          VillageDet,
          $$VillageDetsTableFilterComposer,
          $$VillageDetsTableOrderingComposer,
          $$VillageDetsTableAnnotationComposer,
          $$VillageDetsTableCreateCompanionBuilder,
          $$VillageDetsTableUpdateCompanionBuilder,
          (
            VillageDet,
            BaseReferences<_$AppDatabase, $VillageDetsTable, VillageDet>,
          ),
          VillageDet,
          PrefetchHooks Function()
        > {
  $$VillageDetsTableTableManager(_$AppDatabase db, $VillageDetsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VillageDetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VillageDetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VillageDetsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> villageCode = const Value.absent(),
                Value<String?> villageName = const Value.absent(),
                Value<String?> subCenterCode = const Value.absent(),
                Value<String?> vilagePopulation = const Value.absent(),
                Value<int?> eligibleCouple = const Value.absent(),
                Value<int?> estimatedPw = const Value.absent(),
                Value<int?> estimatedInfant = const Value.absent(),
                Value<String?> pchLandline = const Value.absent(),
                Value<String?> phcMob = const Value.absent(),
                Value<String?> fruName = const Value.absent(),
                Value<String?> fruLandline = const Value.absent(),
                Value<String?> fruMob = const Value.absent(),
                Value<String?> transportMob = const Value.absent(),
                Value<String?> transportLandline = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<String?> createdOn = const Value.absent(),
                Value<String?> updatedBy = const Value.absent(),
                Value<String?> updatedOn = const Value.absent(),
                Value<String?> phcName = const Value.absent(),
                Value<String?> phcAddress = const Value.absent(),
                Value<String?> fruAddress = const Value.absent(),
                Value<int?> anmcount = const Value.absent(),
                Value<int?> ashacount = const Value.absent(),
                Value<int?> awwcount = const Value.absent(),
                Value<int?> mpwcount = const Value.absent(),
                Value<String?> add1 = const Value.absent(),
                Value<String?> add2 = const Value.absent(),
                Value<String?> villageEx1 = const Value.absent(),
                Value<int> ecCount = const Value.absent(),
                Value<int> ecTrackingCount = const Value.absent(),
                Value<int> pwCount = const Value.absent(),
                Value<int> pwMedicalCount = const Value.absent(),
                Value<int> ancCount = const Value.absent(),
                Value<int> deliveryCount = const Value.absent(),
                Value<int> pncCount = const Value.absent(),
                Value<int> infantCount = const Value.absent(),
                Value<int> infantPncCount = const Value.absent(),
                Value<int> childRegistrationCount = const Value.absent(),
                Value<int> vaccinationCount = const Value.absent(),
                Value<int> childMedicalCount = const Value.absent(),
                Value<int> ecCountDownloadStatus = const Value.absent(),
                Value<int> ecTrackingCountDownloadStatus = const Value.absent(),
                Value<int> pwCountDownloadStatus = const Value.absent(),
                Value<int> pwMedicalCountDownloadStatus = const Value.absent(),
                Value<int> ancCountDownloadStatus = const Value.absent(),
                Value<int> deliveryCountDownloadStatus = const Value.absent(),
                Value<int> pncCountDownloadStatus = const Value.absent(),
                Value<int> infantCountDownloadStatus = const Value.absent(),
                Value<int> infantPncCountDownloadStatus = const Value.absent(),
                Value<int> childRegCountDownloadStatus = const Value.absent(),
                Value<int> vaccinationCountDownloadStatus =
                    const Value.absent(),
                Value<int> childMedicalCountDownloadStatus =
                    const Value.absent(),
                Value<int> fullDownloadStatus = const Value.absent(),
                Value<String?> subCenterName = const Value.absent(),
                Value<String?> facilityName = const Value.absent(),
                Value<String?> healthFacilityCode = const Value.absent(),
                Value<String?> talukaCode = const Value.absent(),
                Value<String?> talukaName = const Value.absent(),
                Value<String?> blockCode = const Value.absent(),
                Value<String?> blockName = const Value.absent(),
                Value<String?> districtCode = const Value.absent(),
                Value<String?> districtName = const Value.absent(),
                Value<int> abhaCountDownloadStatus = const Value.absent(),
                Value<String?> stateCode = const Value.absent(),
                Value<String?> healthFacilityType = const Value.absent(),
              }) => VillageDetsCompanion(
                id: id,
                villageCode: villageCode,
                villageName: villageName,
                subCenterCode: subCenterCode,
                vilagePopulation: vilagePopulation,
                eligibleCouple: eligibleCouple,
                estimatedPw: estimatedPw,
                estimatedInfant: estimatedInfant,
                pchLandline: pchLandline,
                phcMob: phcMob,
                fruName: fruName,
                fruLandline: fruLandline,
                fruMob: fruMob,
                transportMob: transportMob,
                transportLandline: transportLandline,
                createdBy: createdBy,
                createdOn: createdOn,
                updatedBy: updatedBy,
                updatedOn: updatedOn,
                phcName: phcName,
                phcAddress: phcAddress,
                fruAddress: fruAddress,
                anmcount: anmcount,
                ashacount: ashacount,
                awwcount: awwcount,
                mpwcount: mpwcount,
                add1: add1,
                add2: add2,
                villageEx1: villageEx1,
                ecCount: ecCount,
                ecTrackingCount: ecTrackingCount,
                pwCount: pwCount,
                pwMedicalCount: pwMedicalCount,
                ancCount: ancCount,
                deliveryCount: deliveryCount,
                pncCount: pncCount,
                infantCount: infantCount,
                infantPncCount: infantPncCount,
                childRegistrationCount: childRegistrationCount,
                vaccinationCount: vaccinationCount,
                childMedicalCount: childMedicalCount,
                ecCountDownloadStatus: ecCountDownloadStatus,
                ecTrackingCountDownloadStatus: ecTrackingCountDownloadStatus,
                pwCountDownloadStatus: pwCountDownloadStatus,
                pwMedicalCountDownloadStatus: pwMedicalCountDownloadStatus,
                ancCountDownloadStatus: ancCountDownloadStatus,
                deliveryCountDownloadStatus: deliveryCountDownloadStatus,
                pncCountDownloadStatus: pncCountDownloadStatus,
                infantCountDownloadStatus: infantCountDownloadStatus,
                infantPncCountDownloadStatus: infantPncCountDownloadStatus,
                childRegCountDownloadStatus: childRegCountDownloadStatus,
                vaccinationCountDownloadStatus: vaccinationCountDownloadStatus,
                childMedicalCountDownloadStatus:
                    childMedicalCountDownloadStatus,
                fullDownloadStatus: fullDownloadStatus,
                subCenterName: subCenterName,
                facilityName: facilityName,
                healthFacilityCode: healthFacilityCode,
                talukaCode: talukaCode,
                talukaName: talukaName,
                blockCode: blockCode,
                blockName: blockName,
                districtCode: districtCode,
                districtName: districtName,
                abhaCountDownloadStatus: abhaCountDownloadStatus,
                stateCode: stateCode,
                healthFacilityType: healthFacilityType,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> villageCode = const Value.absent(),
                Value<String?> villageName = const Value.absent(),
                Value<String?> subCenterCode = const Value.absent(),
                Value<String?> vilagePopulation = const Value.absent(),
                Value<int?> eligibleCouple = const Value.absent(),
                Value<int?> estimatedPw = const Value.absent(),
                Value<int?> estimatedInfant = const Value.absent(),
                Value<String?> pchLandline = const Value.absent(),
                Value<String?> phcMob = const Value.absent(),
                Value<String?> fruName = const Value.absent(),
                Value<String?> fruLandline = const Value.absent(),
                Value<String?> fruMob = const Value.absent(),
                Value<String?> transportMob = const Value.absent(),
                Value<String?> transportLandline = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<String?> createdOn = const Value.absent(),
                Value<String?> updatedBy = const Value.absent(),
                Value<String?> updatedOn = const Value.absent(),
                Value<String?> phcName = const Value.absent(),
                Value<String?> phcAddress = const Value.absent(),
                Value<String?> fruAddress = const Value.absent(),
                Value<int?> anmcount = const Value.absent(),
                Value<int?> ashacount = const Value.absent(),
                Value<int?> awwcount = const Value.absent(),
                Value<int?> mpwcount = const Value.absent(),
                Value<String?> add1 = const Value.absent(),
                Value<String?> add2 = const Value.absent(),
                Value<String?> villageEx1 = const Value.absent(),
                Value<int> ecCount = const Value.absent(),
                Value<int> ecTrackingCount = const Value.absent(),
                Value<int> pwCount = const Value.absent(),
                Value<int> pwMedicalCount = const Value.absent(),
                Value<int> ancCount = const Value.absent(),
                Value<int> deliveryCount = const Value.absent(),
                Value<int> pncCount = const Value.absent(),
                Value<int> infantCount = const Value.absent(),
                Value<int> infantPncCount = const Value.absent(),
                Value<int> childRegistrationCount = const Value.absent(),
                Value<int> vaccinationCount = const Value.absent(),
                Value<int> childMedicalCount = const Value.absent(),
                Value<int> ecCountDownloadStatus = const Value.absent(),
                Value<int> ecTrackingCountDownloadStatus = const Value.absent(),
                Value<int> pwCountDownloadStatus = const Value.absent(),
                Value<int> pwMedicalCountDownloadStatus = const Value.absent(),
                Value<int> ancCountDownloadStatus = const Value.absent(),
                Value<int> deliveryCountDownloadStatus = const Value.absent(),
                Value<int> pncCountDownloadStatus = const Value.absent(),
                Value<int> infantCountDownloadStatus = const Value.absent(),
                Value<int> infantPncCountDownloadStatus = const Value.absent(),
                Value<int> childRegCountDownloadStatus = const Value.absent(),
                Value<int> vaccinationCountDownloadStatus =
                    const Value.absent(),
                Value<int> childMedicalCountDownloadStatus =
                    const Value.absent(),
                Value<int> fullDownloadStatus = const Value.absent(),
                Value<String?> subCenterName = const Value.absent(),
                Value<String?> facilityName = const Value.absent(),
                Value<String?> healthFacilityCode = const Value.absent(),
                Value<String?> talukaCode = const Value.absent(),
                Value<String?> talukaName = const Value.absent(),
                Value<String?> blockCode = const Value.absent(),
                Value<String?> blockName = const Value.absent(),
                Value<String?> districtCode = const Value.absent(),
                Value<String?> districtName = const Value.absent(),
                Value<int> abhaCountDownloadStatus = const Value.absent(),
                Value<String?> stateCode = const Value.absent(),
                Value<String?> healthFacilityType = const Value.absent(),
              }) => VillageDetsCompanion.insert(
                id: id,
                villageCode: villageCode,
                villageName: villageName,
                subCenterCode: subCenterCode,
                vilagePopulation: vilagePopulation,
                eligibleCouple: eligibleCouple,
                estimatedPw: estimatedPw,
                estimatedInfant: estimatedInfant,
                pchLandline: pchLandline,
                phcMob: phcMob,
                fruName: fruName,
                fruLandline: fruLandline,
                fruMob: fruMob,
                transportMob: transportMob,
                transportLandline: transportLandline,
                createdBy: createdBy,
                createdOn: createdOn,
                updatedBy: updatedBy,
                updatedOn: updatedOn,
                phcName: phcName,
                phcAddress: phcAddress,
                fruAddress: fruAddress,
                anmcount: anmcount,
                ashacount: ashacount,
                awwcount: awwcount,
                mpwcount: mpwcount,
                add1: add1,
                add2: add2,
                villageEx1: villageEx1,
                ecCount: ecCount,
                ecTrackingCount: ecTrackingCount,
                pwCount: pwCount,
                pwMedicalCount: pwMedicalCount,
                ancCount: ancCount,
                deliveryCount: deliveryCount,
                pncCount: pncCount,
                infantCount: infantCount,
                infantPncCount: infantPncCount,
                childRegistrationCount: childRegistrationCount,
                vaccinationCount: vaccinationCount,
                childMedicalCount: childMedicalCount,
                ecCountDownloadStatus: ecCountDownloadStatus,
                ecTrackingCountDownloadStatus: ecTrackingCountDownloadStatus,
                pwCountDownloadStatus: pwCountDownloadStatus,
                pwMedicalCountDownloadStatus: pwMedicalCountDownloadStatus,
                ancCountDownloadStatus: ancCountDownloadStatus,
                deliveryCountDownloadStatus: deliveryCountDownloadStatus,
                pncCountDownloadStatus: pncCountDownloadStatus,
                infantCountDownloadStatus: infantCountDownloadStatus,
                infantPncCountDownloadStatus: infantPncCountDownloadStatus,
                childRegCountDownloadStatus: childRegCountDownloadStatus,
                vaccinationCountDownloadStatus: vaccinationCountDownloadStatus,
                childMedicalCountDownloadStatus:
                    childMedicalCountDownloadStatus,
                fullDownloadStatus: fullDownloadStatus,
                subCenterName: subCenterName,
                facilityName: facilityName,
                healthFacilityCode: healthFacilityCode,
                talukaCode: talukaCode,
                talukaName: talukaName,
                blockCode: blockCode,
                blockName: blockName,
                districtCode: districtCode,
                districtName: districtName,
                abhaCountDownloadStatus: abhaCountDownloadStatus,
                stateCode: stateCode,
                healthFacilityType: healthFacilityType,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$VillageDetsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VillageDetsTable,
      VillageDet,
      $$VillageDetsTableFilterComposer,
      $$VillageDetsTableOrderingComposer,
      $$VillageDetsTableAnnotationComposer,
      $$VillageDetsTableCreateCompanionBuilder,
      $$VillageDetsTableUpdateCompanionBuilder,
      (
        VillageDet,
        BaseReferences<_$AppDatabase, $VillageDetsTable, VillageDet>,
      ),
      VillageDet,
      PrefetchHooks Function()
    >;
typedef $$AshaDetailsTableCreateCompanionBuilder =
    AshaDetailsCompanion Function({
      Value<int?> villageCode,
      Value<String?> villageName,
      Value<String?> ashaName,
      Value<int?> ashaMob,
      Value<int?> ashaCode,
      Value<String?> ashaEx1,
      Value<int> rowid,
    });
typedef $$AshaDetailsTableUpdateCompanionBuilder =
    AshaDetailsCompanion Function({
      Value<int?> villageCode,
      Value<String?> villageName,
      Value<String?> ashaName,
      Value<int?> ashaMob,
      Value<int?> ashaCode,
      Value<String?> ashaEx1,
      Value<int> rowid,
    });

class $$AshaDetailsTableFilterComposer
    extends Composer<_$AppDatabase, $AshaDetailsTable> {
  $$AshaDetailsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get villageCode => $composableBuilder(
    column: $table.villageCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get villageName => $composableBuilder(
    column: $table.villageName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ashaName => $composableBuilder(
    column: $table.ashaName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ashaMob => $composableBuilder(
    column: $table.ashaMob,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ashaCode => $composableBuilder(
    column: $table.ashaCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ashaEx1 => $composableBuilder(
    column: $table.ashaEx1,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AshaDetailsTableOrderingComposer
    extends Composer<_$AppDatabase, $AshaDetailsTable> {
  $$AshaDetailsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get villageCode => $composableBuilder(
    column: $table.villageCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get villageName => $composableBuilder(
    column: $table.villageName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ashaName => $composableBuilder(
    column: $table.ashaName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ashaMob => $composableBuilder(
    column: $table.ashaMob,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ashaCode => $composableBuilder(
    column: $table.ashaCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ashaEx1 => $composableBuilder(
    column: $table.ashaEx1,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AshaDetailsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AshaDetailsTable> {
  $$AshaDetailsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get villageCode => $composableBuilder(
    column: $table.villageCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get villageName => $composableBuilder(
    column: $table.villageName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ashaName =>
      $composableBuilder(column: $table.ashaName, builder: (column) => column);

  GeneratedColumn<int> get ashaMob =>
      $composableBuilder(column: $table.ashaMob, builder: (column) => column);

  GeneratedColumn<int> get ashaCode =>
      $composableBuilder(column: $table.ashaCode, builder: (column) => column);

  GeneratedColumn<String> get ashaEx1 =>
      $composableBuilder(column: $table.ashaEx1, builder: (column) => column);
}

class $$AshaDetailsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AshaDetailsTable,
          AshaDetail,
          $$AshaDetailsTableFilterComposer,
          $$AshaDetailsTableOrderingComposer,
          $$AshaDetailsTableAnnotationComposer,
          $$AshaDetailsTableCreateCompanionBuilder,
          $$AshaDetailsTableUpdateCompanionBuilder,
          (
            AshaDetail,
            BaseReferences<_$AppDatabase, $AshaDetailsTable, AshaDetail>,
          ),
          AshaDetail,
          PrefetchHooks Function()
        > {
  $$AshaDetailsTableTableManager(_$AppDatabase db, $AshaDetailsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AshaDetailsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AshaDetailsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AshaDetailsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int?> villageCode = const Value.absent(),
                Value<String?> villageName = const Value.absent(),
                Value<String?> ashaName = const Value.absent(),
                Value<int?> ashaMob = const Value.absent(),
                Value<int?> ashaCode = const Value.absent(),
                Value<String?> ashaEx1 = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AshaDetailsCompanion(
                villageCode: villageCode,
                villageName: villageName,
                ashaName: ashaName,
                ashaMob: ashaMob,
                ashaCode: ashaCode,
                ashaEx1: ashaEx1,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<int?> villageCode = const Value.absent(),
                Value<String?> villageName = const Value.absent(),
                Value<String?> ashaName = const Value.absent(),
                Value<int?> ashaMob = const Value.absent(),
                Value<int?> ashaCode = const Value.absent(),
                Value<String?> ashaEx1 = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AshaDetailsCompanion.insert(
                villageCode: villageCode,
                villageName: villageName,
                ashaName: ashaName,
                ashaMob: ashaMob,
                ashaCode: ashaCode,
                ashaEx1: ashaEx1,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AshaDetailsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AshaDetailsTable,
      AshaDetail,
      $$AshaDetailsTableFilterComposer,
      $$AshaDetailsTableOrderingComposer,
      $$AshaDetailsTableAnnotationComposer,
      $$AshaDetailsTableCreateCompanionBuilder,
      $$AshaDetailsTableUpdateCompanionBuilder,
      (
        AshaDetail,
        BaseReferences<_$AppDatabase, $AshaDetailsTable, AshaDetail>,
      ),
      AshaDetail,
      PrefetchHooks Function()
    >;
typedef $$VillagesTableCreateCompanionBuilder =
    VillagesCompanion Function({
      required String distCd,
      required String talCd,
      required String phcCd,
      required String subPhcCd,
      required String villageCd,
      required String nameE,
      required String villages1,
      required String stateCode,
      required String healthFacilityType,
      Value<int> rowid,
    });
typedef $$VillagesTableUpdateCompanionBuilder =
    VillagesCompanion Function({
      Value<String> distCd,
      Value<String> talCd,
      Value<String> phcCd,
      Value<String> subPhcCd,
      Value<String> villageCd,
      Value<String> nameE,
      Value<String> villages1,
      Value<String> stateCode,
      Value<String> healthFacilityType,
      Value<int> rowid,
    });

class $$VillagesTableFilterComposer
    extends Composer<_$AppDatabase, $VillagesTable> {
  $$VillagesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get distCd => $composableBuilder(
    column: $table.distCd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get talCd => $composableBuilder(
    column: $table.talCd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phcCd => $composableBuilder(
    column: $table.phcCd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subPhcCd => $composableBuilder(
    column: $table.subPhcCd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get villageCd => $composableBuilder(
    column: $table.villageCd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameE => $composableBuilder(
    column: $table.nameE,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get villages1 => $composableBuilder(
    column: $table.villages1,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get stateCode => $composableBuilder(
    column: $table.stateCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get healthFacilityType => $composableBuilder(
    column: $table.healthFacilityType,
    builder: (column) => ColumnFilters(column),
  );
}

class $$VillagesTableOrderingComposer
    extends Composer<_$AppDatabase, $VillagesTable> {
  $$VillagesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get distCd => $composableBuilder(
    column: $table.distCd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get talCd => $composableBuilder(
    column: $table.talCd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phcCd => $composableBuilder(
    column: $table.phcCd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subPhcCd => $composableBuilder(
    column: $table.subPhcCd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get villageCd => $composableBuilder(
    column: $table.villageCd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameE => $composableBuilder(
    column: $table.nameE,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get villages1 => $composableBuilder(
    column: $table.villages1,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stateCode => $composableBuilder(
    column: $table.stateCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get healthFacilityType => $composableBuilder(
    column: $table.healthFacilityType,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VillagesTableAnnotationComposer
    extends Composer<_$AppDatabase, $VillagesTable> {
  $$VillagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get distCd =>
      $composableBuilder(column: $table.distCd, builder: (column) => column);

  GeneratedColumn<String> get talCd =>
      $composableBuilder(column: $table.talCd, builder: (column) => column);

  GeneratedColumn<String> get phcCd =>
      $composableBuilder(column: $table.phcCd, builder: (column) => column);

  GeneratedColumn<String> get subPhcCd =>
      $composableBuilder(column: $table.subPhcCd, builder: (column) => column);

  GeneratedColumn<String> get villageCd =>
      $composableBuilder(column: $table.villageCd, builder: (column) => column);

  GeneratedColumn<String> get nameE =>
      $composableBuilder(column: $table.nameE, builder: (column) => column);

  GeneratedColumn<String> get villages1 =>
      $composableBuilder(column: $table.villages1, builder: (column) => column);

  GeneratedColumn<String> get stateCode =>
      $composableBuilder(column: $table.stateCode, builder: (column) => column);

  GeneratedColumn<String> get healthFacilityType => $composableBuilder(
    column: $table.healthFacilityType,
    builder: (column) => column,
  );
}

class $$VillagesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VillagesTable,
          Village,
          $$VillagesTableFilterComposer,
          $$VillagesTableOrderingComposer,
          $$VillagesTableAnnotationComposer,
          $$VillagesTableCreateCompanionBuilder,
          $$VillagesTableUpdateCompanionBuilder,
          (Village, BaseReferences<_$AppDatabase, $VillagesTable, Village>),
          Village,
          PrefetchHooks Function()
        > {
  $$VillagesTableTableManager(_$AppDatabase db, $VillagesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VillagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VillagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VillagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> distCd = const Value.absent(),
                Value<String> talCd = const Value.absent(),
                Value<String> phcCd = const Value.absent(),
                Value<String> subPhcCd = const Value.absent(),
                Value<String> villageCd = const Value.absent(),
                Value<String> nameE = const Value.absent(),
                Value<String> villages1 = const Value.absent(),
                Value<String> stateCode = const Value.absent(),
                Value<String> healthFacilityType = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VillagesCompanion(
                distCd: distCd,
                talCd: talCd,
                phcCd: phcCd,
                subPhcCd: subPhcCd,
                villageCd: villageCd,
                nameE: nameE,
                villages1: villages1,
                stateCode: stateCode,
                healthFacilityType: healthFacilityType,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String distCd,
                required String talCd,
                required String phcCd,
                required String subPhcCd,
                required String villageCd,
                required String nameE,
                required String villages1,
                required String stateCode,
                required String healthFacilityType,
                Value<int> rowid = const Value.absent(),
              }) => VillagesCompanion.insert(
                distCd: distCd,
                talCd: talCd,
                phcCd: phcCd,
                subPhcCd: subPhcCd,
                villageCd: villageCd,
                nameE: nameE,
                villages1: villages1,
                stateCode: stateCode,
                healthFacilityType: healthFacilityType,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$VillagesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VillagesTable,
      Village,
      $$VillagesTableFilterComposer,
      $$VillagesTableOrderingComposer,
      $$VillagesTableAnnotationComposer,
      $$VillagesTableCreateCompanionBuilder,
      $$VillagesTableUpdateCompanionBuilder,
      (Village, BaseReferences<_$AppDatabase, $VillagesTable, Village>),
      Village,
      PrefetchHooks Function()
    >;
typedef $$HealthSubFacilityTableCreateCompanionBuilder =
    HealthSubFacilityCompanion Function({
      Value<int> sid,
      Value<String?> nameE,
      Value<String?> nameG,
      Value<String?> pid,
      Value<String?> tCode,
      Value<String?> dCode,
      Value<String?> code16,
      Value<String?> phyVcode,
      Value<String?> isTrible,
      Value<String?> isNotional,
      Value<String?> subfacilityEx1,
      Value<String?> subHfrId,
    });
typedef $$HealthSubFacilityTableUpdateCompanionBuilder =
    HealthSubFacilityCompanion Function({
      Value<int> sid,
      Value<String?> nameE,
      Value<String?> nameG,
      Value<String?> pid,
      Value<String?> tCode,
      Value<String?> dCode,
      Value<String?> code16,
      Value<String?> phyVcode,
      Value<String?> isTrible,
      Value<String?> isNotional,
      Value<String?> subfacilityEx1,
      Value<String?> subHfrId,
    });

class $$HealthSubFacilityTableFilterComposer
    extends Composer<_$AppDatabase, $HealthSubFacilityTable> {
  $$HealthSubFacilityTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get sid => $composableBuilder(
    column: $table.sid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameE => $composableBuilder(
    column: $table.nameE,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameG => $composableBuilder(
    column: $table.nameG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pid => $composableBuilder(
    column: $table.pid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tCode => $composableBuilder(
    column: $table.tCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dCode => $composableBuilder(
    column: $table.dCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code16 => $composableBuilder(
    column: $table.code16,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phyVcode => $composableBuilder(
    column: $table.phyVcode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get isTrible => $composableBuilder(
    column: $table.isTrible,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get isNotional => $composableBuilder(
    column: $table.isNotional,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subfacilityEx1 => $composableBuilder(
    column: $table.subfacilityEx1,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subHfrId => $composableBuilder(
    column: $table.subHfrId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HealthSubFacilityTableOrderingComposer
    extends Composer<_$AppDatabase, $HealthSubFacilityTable> {
  $$HealthSubFacilityTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get sid => $composableBuilder(
    column: $table.sid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameE => $composableBuilder(
    column: $table.nameE,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameG => $composableBuilder(
    column: $table.nameG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pid => $composableBuilder(
    column: $table.pid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tCode => $composableBuilder(
    column: $table.tCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dCode => $composableBuilder(
    column: $table.dCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code16 => $composableBuilder(
    column: $table.code16,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phyVcode => $composableBuilder(
    column: $table.phyVcode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get isTrible => $composableBuilder(
    column: $table.isTrible,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get isNotional => $composableBuilder(
    column: $table.isNotional,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subfacilityEx1 => $composableBuilder(
    column: $table.subfacilityEx1,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subHfrId => $composableBuilder(
    column: $table.subHfrId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HealthSubFacilityTableAnnotationComposer
    extends Composer<_$AppDatabase, $HealthSubFacilityTable> {
  $$HealthSubFacilityTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get sid =>
      $composableBuilder(column: $table.sid, builder: (column) => column);

  GeneratedColumn<String> get nameE =>
      $composableBuilder(column: $table.nameE, builder: (column) => column);

  GeneratedColumn<String> get nameG =>
      $composableBuilder(column: $table.nameG, builder: (column) => column);

  GeneratedColumn<String> get pid =>
      $composableBuilder(column: $table.pid, builder: (column) => column);

  GeneratedColumn<String> get tCode =>
      $composableBuilder(column: $table.tCode, builder: (column) => column);

  GeneratedColumn<String> get dCode =>
      $composableBuilder(column: $table.dCode, builder: (column) => column);

  GeneratedColumn<String> get code16 =>
      $composableBuilder(column: $table.code16, builder: (column) => column);

  GeneratedColumn<String> get phyVcode =>
      $composableBuilder(column: $table.phyVcode, builder: (column) => column);

  GeneratedColumn<String> get isTrible =>
      $composableBuilder(column: $table.isTrible, builder: (column) => column);

  GeneratedColumn<String> get isNotional => $composableBuilder(
    column: $table.isNotional,
    builder: (column) => column,
  );

  GeneratedColumn<String> get subfacilityEx1 => $composableBuilder(
    column: $table.subfacilityEx1,
    builder: (column) => column,
  );

  GeneratedColumn<String> get subHfrId =>
      $composableBuilder(column: $table.subHfrId, builder: (column) => column);
}

class $$HealthSubFacilityTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HealthSubFacilityTable,
          HealthSubFacilityData,
          $$HealthSubFacilityTableFilterComposer,
          $$HealthSubFacilityTableOrderingComposer,
          $$HealthSubFacilityTableAnnotationComposer,
          $$HealthSubFacilityTableCreateCompanionBuilder,
          $$HealthSubFacilityTableUpdateCompanionBuilder,
          (
            HealthSubFacilityData,
            BaseReferences<
              _$AppDatabase,
              $HealthSubFacilityTable,
              HealthSubFacilityData
            >,
          ),
          HealthSubFacilityData,
          PrefetchHooks Function()
        > {
  $$HealthSubFacilityTableTableManager(
    _$AppDatabase db,
    $HealthSubFacilityTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HealthSubFacilityTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HealthSubFacilityTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HealthSubFacilityTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> sid = const Value.absent(),
                Value<String?> nameE = const Value.absent(),
                Value<String?> nameG = const Value.absent(),
                Value<String?> pid = const Value.absent(),
                Value<String?> tCode = const Value.absent(),
                Value<String?> dCode = const Value.absent(),
                Value<String?> code16 = const Value.absent(),
                Value<String?> phyVcode = const Value.absent(),
                Value<String?> isTrible = const Value.absent(),
                Value<String?> isNotional = const Value.absent(),
                Value<String?> subfacilityEx1 = const Value.absent(),
                Value<String?> subHfrId = const Value.absent(),
              }) => HealthSubFacilityCompanion(
                sid: sid,
                nameE: nameE,
                nameG: nameG,
                pid: pid,
                tCode: tCode,
                dCode: dCode,
                code16: code16,
                phyVcode: phyVcode,
                isTrible: isTrible,
                isNotional: isNotional,
                subfacilityEx1: subfacilityEx1,
                subHfrId: subHfrId,
              ),
          createCompanionCallback:
              ({
                Value<int> sid = const Value.absent(),
                Value<String?> nameE = const Value.absent(),
                Value<String?> nameG = const Value.absent(),
                Value<String?> pid = const Value.absent(),
                Value<String?> tCode = const Value.absent(),
                Value<String?> dCode = const Value.absent(),
                Value<String?> code16 = const Value.absent(),
                Value<String?> phyVcode = const Value.absent(),
                Value<String?> isTrible = const Value.absent(),
                Value<String?> isNotional = const Value.absent(),
                Value<String?> subfacilityEx1 = const Value.absent(),
                Value<String?> subHfrId = const Value.absent(),
              }) => HealthSubFacilityCompanion.insert(
                sid: sid,
                nameE: nameE,
                nameG: nameG,
                pid: pid,
                tCode: tCode,
                dCode: dCode,
                code16: code16,
                phyVcode: phyVcode,
                isTrible: isTrible,
                isNotional: isNotional,
                subfacilityEx1: subfacilityEx1,
                subHfrId: subHfrId,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$HealthSubFacilityTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HealthSubFacilityTable,
      HealthSubFacilityData,
      $$HealthSubFacilityTableFilterComposer,
      $$HealthSubFacilityTableOrderingComposer,
      $$HealthSubFacilityTableAnnotationComposer,
      $$HealthSubFacilityTableCreateCompanionBuilder,
      $$HealthSubFacilityTableUpdateCompanionBuilder,
      (
        HealthSubFacilityData,
        BaseReferences<
          _$AppDatabase,
          $HealthSubFacilityTable,
          HealthSubFacilityData
        >,
      ),
      HealthSubFacilityData,
      PrefetchHooks Function()
    >;
typedef $$HealthFacilitiesTableCreateCompanionBuilder =
    HealthFacilitiesCompanion Function({
      Value<int> pid,
      Value<String?> nameE,
      Value<String?> nameG,
      Value<String?> cid,
      Value<String?> dcode,
      Value<String?> tcode,
      Value<String?> bid,
      Value<String?> code16,
      Value<String?> phyVcode,
      Value<String?> facilityType,
      Value<String?> isTrible,
      Value<String?> isNotional,
      Value<String?> facilityEx1,
      Value<String?> hfrId,
    });
typedef $$HealthFacilitiesTableUpdateCompanionBuilder =
    HealthFacilitiesCompanion Function({
      Value<int> pid,
      Value<String?> nameE,
      Value<String?> nameG,
      Value<String?> cid,
      Value<String?> dcode,
      Value<String?> tcode,
      Value<String?> bid,
      Value<String?> code16,
      Value<String?> phyVcode,
      Value<String?> facilityType,
      Value<String?> isTrible,
      Value<String?> isNotional,
      Value<String?> facilityEx1,
      Value<String?> hfrId,
    });

class $$HealthFacilitiesTableFilterComposer
    extends Composer<_$AppDatabase, $HealthFacilitiesTable> {
  $$HealthFacilitiesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get pid => $composableBuilder(
    column: $table.pid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameE => $composableBuilder(
    column: $table.nameE,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameG => $composableBuilder(
    column: $table.nameG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cid => $composableBuilder(
    column: $table.cid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dcode => $composableBuilder(
    column: $table.dcode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tcode => $composableBuilder(
    column: $table.tcode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bid => $composableBuilder(
    column: $table.bid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code16 => $composableBuilder(
    column: $table.code16,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phyVcode => $composableBuilder(
    column: $table.phyVcode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get facilityType => $composableBuilder(
    column: $table.facilityType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get isTrible => $composableBuilder(
    column: $table.isTrible,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get isNotional => $composableBuilder(
    column: $table.isNotional,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get facilityEx1 => $composableBuilder(
    column: $table.facilityEx1,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hfrId => $composableBuilder(
    column: $table.hfrId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HealthFacilitiesTableOrderingComposer
    extends Composer<_$AppDatabase, $HealthFacilitiesTable> {
  $$HealthFacilitiesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get pid => $composableBuilder(
    column: $table.pid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameE => $composableBuilder(
    column: $table.nameE,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameG => $composableBuilder(
    column: $table.nameG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cid => $composableBuilder(
    column: $table.cid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dcode => $composableBuilder(
    column: $table.dcode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tcode => $composableBuilder(
    column: $table.tcode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bid => $composableBuilder(
    column: $table.bid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code16 => $composableBuilder(
    column: $table.code16,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phyVcode => $composableBuilder(
    column: $table.phyVcode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get facilityType => $composableBuilder(
    column: $table.facilityType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get isTrible => $composableBuilder(
    column: $table.isTrible,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get isNotional => $composableBuilder(
    column: $table.isNotional,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get facilityEx1 => $composableBuilder(
    column: $table.facilityEx1,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hfrId => $composableBuilder(
    column: $table.hfrId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HealthFacilitiesTableAnnotationComposer
    extends Composer<_$AppDatabase, $HealthFacilitiesTable> {
  $$HealthFacilitiesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get pid =>
      $composableBuilder(column: $table.pid, builder: (column) => column);

  GeneratedColumn<String> get nameE =>
      $composableBuilder(column: $table.nameE, builder: (column) => column);

  GeneratedColumn<String> get nameG =>
      $composableBuilder(column: $table.nameG, builder: (column) => column);

  GeneratedColumn<String> get cid =>
      $composableBuilder(column: $table.cid, builder: (column) => column);

  GeneratedColumn<String> get dcode =>
      $composableBuilder(column: $table.dcode, builder: (column) => column);

  GeneratedColumn<String> get tcode =>
      $composableBuilder(column: $table.tcode, builder: (column) => column);

  GeneratedColumn<String> get bid =>
      $composableBuilder(column: $table.bid, builder: (column) => column);

  GeneratedColumn<String> get code16 =>
      $composableBuilder(column: $table.code16, builder: (column) => column);

  GeneratedColumn<String> get phyVcode =>
      $composableBuilder(column: $table.phyVcode, builder: (column) => column);

  GeneratedColumn<String> get facilityType => $composableBuilder(
    column: $table.facilityType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get isTrible =>
      $composableBuilder(column: $table.isTrible, builder: (column) => column);

  GeneratedColumn<String> get isNotional => $composableBuilder(
    column: $table.isNotional,
    builder: (column) => column,
  );

  GeneratedColumn<String> get facilityEx1 => $composableBuilder(
    column: $table.facilityEx1,
    builder: (column) => column,
  );

  GeneratedColumn<String> get hfrId =>
      $composableBuilder(column: $table.hfrId, builder: (column) => column);
}

class $$HealthFacilitiesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HealthFacilitiesTable,
          HealthFacility,
          $$HealthFacilitiesTableFilterComposer,
          $$HealthFacilitiesTableOrderingComposer,
          $$HealthFacilitiesTableAnnotationComposer,
          $$HealthFacilitiesTableCreateCompanionBuilder,
          $$HealthFacilitiesTableUpdateCompanionBuilder,
          (
            HealthFacility,
            BaseReferences<
              _$AppDatabase,
              $HealthFacilitiesTable,
              HealthFacility
            >,
          ),
          HealthFacility,
          PrefetchHooks Function()
        > {
  $$HealthFacilitiesTableTableManager(
    _$AppDatabase db,
    $HealthFacilitiesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HealthFacilitiesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HealthFacilitiesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HealthFacilitiesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> pid = const Value.absent(),
                Value<String?> nameE = const Value.absent(),
                Value<String?> nameG = const Value.absent(),
                Value<String?> cid = const Value.absent(),
                Value<String?> dcode = const Value.absent(),
                Value<String?> tcode = const Value.absent(),
                Value<String?> bid = const Value.absent(),
                Value<String?> code16 = const Value.absent(),
                Value<String?> phyVcode = const Value.absent(),
                Value<String?> facilityType = const Value.absent(),
                Value<String?> isTrible = const Value.absent(),
                Value<String?> isNotional = const Value.absent(),
                Value<String?> facilityEx1 = const Value.absent(),
                Value<String?> hfrId = const Value.absent(),
              }) => HealthFacilitiesCompanion(
                pid: pid,
                nameE: nameE,
                nameG: nameG,
                cid: cid,
                dcode: dcode,
                tcode: tcode,
                bid: bid,
                code16: code16,
                phyVcode: phyVcode,
                facilityType: facilityType,
                isTrible: isTrible,
                isNotional: isNotional,
                facilityEx1: facilityEx1,
                hfrId: hfrId,
              ),
          createCompanionCallback:
              ({
                Value<int> pid = const Value.absent(),
                Value<String?> nameE = const Value.absent(),
                Value<String?> nameG = const Value.absent(),
                Value<String?> cid = const Value.absent(),
                Value<String?> dcode = const Value.absent(),
                Value<String?> tcode = const Value.absent(),
                Value<String?> bid = const Value.absent(),
                Value<String?> code16 = const Value.absent(),
                Value<String?> phyVcode = const Value.absent(),
                Value<String?> facilityType = const Value.absent(),
                Value<String?> isTrible = const Value.absent(),
                Value<String?> isNotional = const Value.absent(),
                Value<String?> facilityEx1 = const Value.absent(),
                Value<String?> hfrId = const Value.absent(),
              }) => HealthFacilitiesCompanion.insert(
                pid: pid,
                nameE: nameE,
                nameG: nameG,
                cid: cid,
                dcode: dcode,
                tcode: tcode,
                bid: bid,
                code16: code16,
                phyVcode: phyVcode,
                facilityType: facilityType,
                isTrible: isTrible,
                isNotional: isNotional,
                facilityEx1: facilityEx1,
                hfrId: hfrId,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$HealthFacilitiesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HealthFacilitiesTable,
      HealthFacility,
      $$HealthFacilitiesTableFilterComposer,
      $$HealthFacilitiesTableOrderingComposer,
      $$HealthFacilitiesTableAnnotationComposer,
      $$HealthFacilitiesTableCreateCompanionBuilder,
      $$HealthFacilitiesTableUpdateCompanionBuilder,
      (
        HealthFacility,
        BaseReferences<_$AppDatabase, $HealthFacilitiesTable, HealthFacility>,
      ),
      HealthFacility,
      PrefetchHooks Function()
    >;
typedef $$HealthblocksTableCreateCompanionBuilder =
    HealthblocksCompanion Function({
      Value<int?> pid,
      Value<String?> nameE,
      Value<String?> nameG,
      Value<String?> hq,
      Value<String?> dCode,
      Value<String?> tCode,
      Value<String?> mddsCode,
      Value<String?> healthblockEx1,
      Value<int> rowid,
    });
typedef $$HealthblocksTableUpdateCompanionBuilder =
    HealthblocksCompanion Function({
      Value<int?> pid,
      Value<String?> nameE,
      Value<String?> nameG,
      Value<String?> hq,
      Value<String?> dCode,
      Value<String?> tCode,
      Value<String?> mddsCode,
      Value<String?> healthblockEx1,
      Value<int> rowid,
    });

class $$HealthblocksTableFilterComposer
    extends Composer<_$AppDatabase, $HealthblocksTable> {
  $$HealthblocksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get pid => $composableBuilder(
    column: $table.pid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameE => $composableBuilder(
    column: $table.nameE,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameG => $composableBuilder(
    column: $table.nameG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hq => $composableBuilder(
    column: $table.hq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dCode => $composableBuilder(
    column: $table.dCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tCode => $composableBuilder(
    column: $table.tCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mddsCode => $composableBuilder(
    column: $table.mddsCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get healthblockEx1 => $composableBuilder(
    column: $table.healthblockEx1,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HealthblocksTableOrderingComposer
    extends Composer<_$AppDatabase, $HealthblocksTable> {
  $$HealthblocksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get pid => $composableBuilder(
    column: $table.pid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameE => $composableBuilder(
    column: $table.nameE,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameG => $composableBuilder(
    column: $table.nameG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hq => $composableBuilder(
    column: $table.hq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dCode => $composableBuilder(
    column: $table.dCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tCode => $composableBuilder(
    column: $table.tCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mddsCode => $composableBuilder(
    column: $table.mddsCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get healthblockEx1 => $composableBuilder(
    column: $table.healthblockEx1,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HealthblocksTableAnnotationComposer
    extends Composer<_$AppDatabase, $HealthblocksTable> {
  $$HealthblocksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get pid =>
      $composableBuilder(column: $table.pid, builder: (column) => column);

  GeneratedColumn<String> get nameE =>
      $composableBuilder(column: $table.nameE, builder: (column) => column);

  GeneratedColumn<String> get nameG =>
      $composableBuilder(column: $table.nameG, builder: (column) => column);

  GeneratedColumn<String> get hq =>
      $composableBuilder(column: $table.hq, builder: (column) => column);

  GeneratedColumn<String> get dCode =>
      $composableBuilder(column: $table.dCode, builder: (column) => column);

  GeneratedColumn<String> get tCode =>
      $composableBuilder(column: $table.tCode, builder: (column) => column);

  GeneratedColumn<String> get mddsCode =>
      $composableBuilder(column: $table.mddsCode, builder: (column) => column);

  GeneratedColumn<String> get healthblockEx1 => $composableBuilder(
    column: $table.healthblockEx1,
    builder: (column) => column,
  );
}

class $$HealthblocksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HealthblocksTable,
          Healthblock,
          $$HealthblocksTableFilterComposer,
          $$HealthblocksTableOrderingComposer,
          $$HealthblocksTableAnnotationComposer,
          $$HealthblocksTableCreateCompanionBuilder,
          $$HealthblocksTableUpdateCompanionBuilder,
          (
            Healthblock,
            BaseReferences<_$AppDatabase, $HealthblocksTable, Healthblock>,
          ),
          Healthblock,
          PrefetchHooks Function()
        > {
  $$HealthblocksTableTableManager(_$AppDatabase db, $HealthblocksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HealthblocksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HealthblocksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HealthblocksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int?> pid = const Value.absent(),
                Value<String?> nameE = const Value.absent(),
                Value<String?> nameG = const Value.absent(),
                Value<String?> hq = const Value.absent(),
                Value<String?> dCode = const Value.absent(),
                Value<String?> tCode = const Value.absent(),
                Value<String?> mddsCode = const Value.absent(),
                Value<String?> healthblockEx1 = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HealthblocksCompanion(
                pid: pid,
                nameE: nameE,
                nameG: nameG,
                hq: hq,
                dCode: dCode,
                tCode: tCode,
                mddsCode: mddsCode,
                healthblockEx1: healthblockEx1,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<int?> pid = const Value.absent(),
                Value<String?> nameE = const Value.absent(),
                Value<String?> nameG = const Value.absent(),
                Value<String?> hq = const Value.absent(),
                Value<String?> dCode = const Value.absent(),
                Value<String?> tCode = const Value.absent(),
                Value<String?> mddsCode = const Value.absent(),
                Value<String?> healthblockEx1 = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HealthblocksCompanion.insert(
                pid: pid,
                nameE: nameE,
                nameG: nameG,
                hq: hq,
                dCode: dCode,
                tCode: tCode,
                mddsCode: mddsCode,
                healthblockEx1: healthblockEx1,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$HealthblocksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HealthblocksTable,
      Healthblock,
      $$HealthblocksTableFilterComposer,
      $$HealthblocksTableOrderingComposer,
      $$HealthblocksTableAnnotationComposer,
      $$HealthblocksTableCreateCompanionBuilder,
      $$HealthblocksTableUpdateCompanionBuilder,
      (
        Healthblock,
        BaseReferences<_$AppDatabase, $HealthblocksTable, Healthblock>,
      ),
      Healthblock,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$SyncProgressTableTableTableManager get syncProgressTable =>
      $$SyncProgressTableTableTableManager(_db, _db.syncProgressTable);
  $$StateTableTableManager get state =>
      $$StateTableTableManager(_db, _db.state);
  $$ResponseDataTableTableManager get responseData =>
      $$ResponseDataTableTableManager(_db, _db.responseData);
  $$ApiLogsTableTableManager get apiLogs =>
      $$ApiLogsTableTableManager(_db, _db.apiLogs);
  $$AshaDetsNicTableTableManager get ashaDetsNic =>
      $$AshaDetsNicTableTableManager(_db, _db.ashaDetsNic);
  $$VillageDetsTableTableManager get villageDets =>
      $$VillageDetsTableTableManager(_db, _db.villageDets);
  $$AshaDetailsTableTableManager get ashaDetails =>
      $$AshaDetailsTableTableManager(_db, _db.ashaDetails);
  $$VillagesTableTableManager get villages =>
      $$VillagesTableTableManager(_db, _db.villages);
  $$HealthSubFacilityTableTableManager get healthSubFacility =>
      $$HealthSubFacilityTableTableManager(_db, _db.healthSubFacility);
  $$HealthFacilitiesTableTableManager get healthFacilities =>
      $$HealthFacilitiesTableTableManager(_db, _db.healthFacilities);
  $$HealthblocksTableTableManager get healthblocks =>
      $$HealthblocksTableTableManager(_db, _db.healthblocks);
}
