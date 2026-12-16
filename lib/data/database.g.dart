// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $BreathingSessionsTable extends BreathingSessions
    with TableInfo<$BreathingSessionsTable, BreathingSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BreathingSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _protocolMeta = const VerificationMeta(
    'protocol',
  );
  @override
  late final GeneratedColumn<String> protocol = GeneratedColumn<String>(
    'protocol',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _secondsMeta = const VerificationMeta(
    'seconds',
  );
  @override
  late final GeneratedColumn<int> seconds = GeneratedColumn<int>(
    'seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stressBeforeMeta = const VerificationMeta(
    'stressBefore',
  );
  @override
  late final GeneratedColumn<int> stressBefore = GeneratedColumn<int>(
    'stress_before',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _stressAfterMeta = const VerificationMeta(
    'stressAfter',
  );
  @override
  late final GeneratedColumn<int> stressAfter = GeneratedColumn<int>(
    'stress_after',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    at,
    protocol,
    seconds,
    stressBefore,
    stressAfter,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'breathing_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<BreathingSession> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    if (data.containsKey('protocol')) {
      context.handle(
        _protocolMeta,
        protocol.isAcceptableOrUnknown(data['protocol']!, _protocolMeta),
      );
    } else if (isInserting) {
      context.missing(_protocolMeta);
    }
    if (data.containsKey('seconds')) {
      context.handle(
        _secondsMeta,
        seconds.isAcceptableOrUnknown(data['seconds']!, _secondsMeta),
      );
    } else if (isInserting) {
      context.missing(_secondsMeta);
    }
    if (data.containsKey('stress_before')) {
      context.handle(
        _stressBeforeMeta,
        stressBefore.isAcceptableOrUnknown(
          data['stress_before']!,
          _stressBeforeMeta,
        ),
      );
    }
    if (data.containsKey('stress_after')) {
      context.handle(
        _stressAfterMeta,
        stressAfter.isAcceptableOrUnknown(
          data['stress_after']!,
          _stressAfterMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BreathingSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BreathingSession(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      at: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}at'],
      )!,
      protocol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}protocol'],
      )!,
      seconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seconds'],
      )!,
      stressBefore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}stress_before'],
      ),
      stressAfter: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}stress_after'],
      ),
    );
  }

  @override
  $BreathingSessionsTable createAlias(String alias) {
    return $BreathingSessionsTable(attachedDatabase, alias);
  }
}

class BreathingSessionsCompanion extends UpdateCompanion<BreathingSession> {
  final Value<String> id;
  final Value<DateTime> at;
  final Value<String> protocol;
  final Value<int> seconds;
  final Value<int?> stressBefore;
  final Value<int?> stressAfter;
  final Value<int> rowid;
  const BreathingSessionsCompanion({
    this.id = const Value.absent(),
    this.at = const Value.absent(),
    this.protocol = const Value.absent(),
    this.seconds = const Value.absent(),
    this.stressBefore = const Value.absent(),
    this.stressAfter = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BreathingSessionsCompanion.insert({
    required String id,
    required DateTime at,
    required String protocol,
    required int seconds,
    this.stressBefore = const Value.absent(),
    this.stressAfter = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       at = Value(at),
       protocol = Value(protocol),
       seconds = Value(seconds);
  static Insertable<BreathingSession> custom({
    Expression<String>? id,
    Expression<DateTime>? at,
    Expression<String>? protocol,
    Expression<int>? seconds,
    Expression<int>? stressBefore,
    Expression<int>? stressAfter,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (at != null) 'at': at,
      if (protocol != null) 'protocol': protocol,
      if (seconds != null) 'seconds': seconds,
      if (stressBefore != null) 'stress_before': stressBefore,
      if (stressAfter != null) 'stress_after': stressAfter,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BreathingSessionsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? at,
    Value<String>? protocol,
    Value<int>? seconds,
    Value<int?>? stressBefore,
    Value<int?>? stressAfter,
    Value<int>? rowid,
  }) {
    return BreathingSessionsCompanion(
      id: id ?? this.id,
      at: at ?? this.at,
      protocol: protocol ?? this.protocol,
      seconds: seconds ?? this.seconds,
      stressBefore: stressBefore ?? this.stressBefore,
      stressAfter: stressAfter ?? this.stressAfter,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (protocol.present) {
      map['protocol'] = Variable<String>(protocol.value);
    }
    if (seconds.present) {
      map['seconds'] = Variable<int>(seconds.value);
    }
    if (stressBefore.present) {
      map['stress_before'] = Variable<int>(stressBefore.value);
    }
    if (stressAfter.present) {
      map['stress_after'] = Variable<int>(stressAfter.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BreathingSessionsCompanion(')
          ..write('id: $id, ')
          ..write('at: $at, ')
          ..write('protocol: $protocol, ')
          ..write('seconds: $seconds, ')
          ..write('stressBefore: $stressBefore, ')
          ..write('stressAfter: $stressAfter, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class _$BreathingSessionInsertable implements Insertable<BreathingSession> {
  BreathingSession _object;
  _$BreathingSessionInsertable(this._object);
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return BreathingSessionsCompanion(
      id: Value(_object.id),
      at: Value(_object.at),
      protocol: Value(_object.protocol),
      seconds: Value(_object.seconds),
      stressBefore: Value(_object.stressBefore),
      stressAfter: Value(_object.stressAfter),
    ).toColumns(false);
  }
}

extension BreathingSessionToInsertable on BreathingSession {
  _$BreathingSessionInsertable toInsertable() {
    return _$BreathingSessionInsertable(this);
  }
}

class $QuestionnaireResultsTable extends QuestionnaireResults
    with TableInfo<$QuestionnaireResultsTable, QuestionnaireResult> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $QuestionnaireResultsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _questionnaireMeta = const VerificationMeta(
    'questionnaire',
  );
  @override
  late final GeneratedColumn<String> questionnaire = GeneratedColumn<String>(
    'questionnaire',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<int>, String> answers =
      GeneratedColumn<String>(
        'answers',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<List<int>>($QuestionnaireResultsTable.$converteranswers);
  @override
  List<GeneratedColumn> get $columns => [id, at, questionnaire, answers];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'questionnaire_results';
  @override
  VerificationContext validateIntegrity(
    Insertable<QuestionnaireResult> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    if (data.containsKey('questionnaire')) {
      context.handle(
        _questionnaireMeta,
        questionnaire.isAcceptableOrUnknown(
          data['questionnaire']!,
          _questionnaireMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_questionnaireMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  QuestionnaireResult map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return QuestionnaireResult(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      at: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}at'],
      )!,
      questionnaire: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}questionnaire'],
      )!,
      answers: $QuestionnaireResultsTable.$converteranswers.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}answers'],
        )!,
      ),
    );
  }

  @override
  $QuestionnaireResultsTable createAlias(String alias) {
    return $QuestionnaireResultsTable(attachedDatabase, alias);
  }

  static TypeConverter<List<int>, String> $converteranswers = intList;
}

class QuestionnaireResultsCompanion
    extends UpdateCompanion<QuestionnaireResult> {
  final Value<String> id;
  final Value<DateTime> at;
  final Value<String> questionnaire;
  final Value<List<int>> answers;
  final Value<int> rowid;
  const QuestionnaireResultsCompanion({
    this.id = const Value.absent(),
    this.at = const Value.absent(),
    this.questionnaire = const Value.absent(),
    this.answers = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  QuestionnaireResultsCompanion.insert({
    required String id,
    required DateTime at,
    required String questionnaire,
    required List<int> answers,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       at = Value(at),
       questionnaire = Value(questionnaire),
       answers = Value(answers);
  static Insertable<QuestionnaireResult> custom({
    Expression<String>? id,
    Expression<DateTime>? at,
    Expression<String>? questionnaire,
    Expression<String>? answers,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (at != null) 'at': at,
      if (questionnaire != null) 'questionnaire': questionnaire,
      if (answers != null) 'answers': answers,
      if (rowid != null) 'rowid': rowid,
    });
  }

  QuestionnaireResultsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? at,
    Value<String>? questionnaire,
    Value<List<int>>? answers,
    Value<int>? rowid,
  }) {
    return QuestionnaireResultsCompanion(
      id: id ?? this.id,
      at: at ?? this.at,
      questionnaire: questionnaire ?? this.questionnaire,
      answers: answers ?? this.answers,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (questionnaire.present) {
      map['questionnaire'] = Variable<String>(questionnaire.value);
    }
    if (answers.present) {
      map['answers'] = Variable<String>(
        $QuestionnaireResultsTable.$converteranswers.toSql(answers.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('QuestionnaireResultsCompanion(')
          ..write('id: $id, ')
          ..write('at: $at, ')
          ..write('questionnaire: $questionnaire, ')
          ..write('answers: $answers, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class _$QuestionnaireResultInsertable
    implements Insertable<QuestionnaireResult> {
  QuestionnaireResult _object;
  _$QuestionnaireResultInsertable(this._object);
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return QuestionnaireResultsCompanion(
      id: Value(_object.id),
      at: Value(_object.at),
      questionnaire: Value(_object.questionnaire),
      answers: Value(_object.answers),
    ).toColumns(false);
  }
}

extension QuestionnaireResultToInsertable on QuestionnaireResult {
  _$QuestionnaireResultInsertable toInsertable() {
    return _$QuestionnaireResultInsertable(this);
  }
}

class $ActivitiesTable extends Activities
    with TableInfo<$ActivitiesTable, Activity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ActivitiesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _plannedForMeta = const VerificationMeta(
    'plannedFor',
  );
  @override
  late final GeneratedColumn<DateTime> plannedFor = GeneratedColumn<DateTime>(
    'planned_for',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _doneAtMeta = const VerificationMeta('doneAt');
  @override
  late final GeneratedColumn<DateTime> doneAt = GeneratedColumn<DateTime>(
    'done_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pleasureMeta = const VerificationMeta(
    'pleasure',
  );
  @override
  late final GeneratedColumn<int> pleasure = GeneratedColumn<int>(
    'pleasure',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _masteryMeta = const VerificationMeta(
    'mastery',
  );
  @override
  late final GeneratedColumn<int> mastery = GeneratedColumn<int>(
    'mastery',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    plannedFor,
    doneAt,
    pleasure,
    mastery,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'activities';
  @override
  VerificationContext validateIntegrity(
    Insertable<Activity> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('planned_for')) {
      context.handle(
        _plannedForMeta,
        plannedFor.isAcceptableOrUnknown(data['planned_for']!, _plannedForMeta),
      );
    } else if (isInserting) {
      context.missing(_plannedForMeta);
    }
    if (data.containsKey('done_at')) {
      context.handle(
        _doneAtMeta,
        doneAt.isAcceptableOrUnknown(data['done_at']!, _doneAtMeta),
      );
    }
    if (data.containsKey('pleasure')) {
      context.handle(
        _pleasureMeta,
        pleasure.isAcceptableOrUnknown(data['pleasure']!, _pleasureMeta),
      );
    }
    if (data.containsKey('mastery')) {
      context.handle(
        _masteryMeta,
        mastery.isAcceptableOrUnknown(data['mastery']!, _masteryMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Activity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Activity(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      plannedFor: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}planned_for'],
      )!,
      doneAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}done_at'],
      ),
      pleasure: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pleasure'],
      ),
      mastery: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mastery'],
      ),
    );
  }

  @override
  $ActivitiesTable createAlias(String alias) {
    return $ActivitiesTable(attachedDatabase, alias);
  }
}

class ActivitiesCompanion extends UpdateCompanion<Activity> {
  final Value<String> id;
  final Value<String> title;
  final Value<DateTime> plannedFor;
  final Value<DateTime?> doneAt;
  final Value<int?> pleasure;
  final Value<int?> mastery;
  final Value<int> rowid;
  const ActivitiesCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.plannedFor = const Value.absent(),
    this.doneAt = const Value.absent(),
    this.pleasure = const Value.absent(),
    this.mastery = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ActivitiesCompanion.insert({
    required String id,
    required String title,
    required DateTime plannedFor,
    this.doneAt = const Value.absent(),
    this.pleasure = const Value.absent(),
    this.mastery = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       plannedFor = Value(plannedFor);
  static Insertable<Activity> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<DateTime>? plannedFor,
    Expression<DateTime>? doneAt,
    Expression<int>? pleasure,
    Expression<int>? mastery,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (plannedFor != null) 'planned_for': plannedFor,
      if (doneAt != null) 'done_at': doneAt,
      if (pleasure != null) 'pleasure': pleasure,
      if (mastery != null) 'mastery': mastery,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ActivitiesCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<DateTime>? plannedFor,
    Value<DateTime?>? doneAt,
    Value<int?>? pleasure,
    Value<int?>? mastery,
    Value<int>? rowid,
  }) {
    return ActivitiesCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      plannedFor: plannedFor ?? this.plannedFor,
      doneAt: doneAt ?? this.doneAt,
      pleasure: pleasure ?? this.pleasure,
      mastery: mastery ?? this.mastery,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (plannedFor.present) {
      map['planned_for'] = Variable<DateTime>(plannedFor.value);
    }
    if (doneAt.present) {
      map['done_at'] = Variable<DateTime>(doneAt.value);
    }
    if (pleasure.present) {
      map['pleasure'] = Variable<int>(pleasure.value);
    }
    if (mastery.present) {
      map['mastery'] = Variable<int>(mastery.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ActivitiesCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('plannedFor: $plannedFor, ')
          ..write('doneAt: $doneAt, ')
          ..write('pleasure: $pleasure, ')
          ..write('mastery: $mastery, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class _$ActivityInsertable implements Insertable<Activity> {
  Activity _object;
  _$ActivityInsertable(this._object);
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return ActivitiesCompanion(
      id: Value(_object.id),
      title: Value(_object.title),
      plannedFor: Value(_object.plannedFor),
      doneAt: Value(_object.doneAt),
      pleasure: Value(_object.pleasure),
      mastery: Value(_object.mastery),
    ).toColumns(false);
  }
}

extension ActivityToInsertable on Activity {
  _$ActivityInsertable toInsertable() {
    return _$ActivityInsertable(this);
  }
}

class $ThoughtRecordsTable extends ThoughtRecords
    with TableInfo<$ThoughtRecordsTable, ThoughtRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ThoughtRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _situationMeta = const VerificationMeta(
    'situation',
  );
  @override
  late final GeneratedColumn<String> situation = GeneratedColumn<String>(
    'situation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _emotionMeta = const VerificationMeta(
    'emotion',
  );
  @override
  late final GeneratedColumn<String> emotion = GeneratedColumn<String>(
    'emotion',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _intensityBeforeMeta = const VerificationMeta(
    'intensityBefore',
  );
  @override
  late final GeneratedColumn<int> intensityBefore = GeneratedColumn<int>(
    'intensity_before',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _automaticThoughtMeta = const VerificationMeta(
    'automaticThought',
  );
  @override
  late final GeneratedColumn<String> automaticThought = GeneratedColumn<String>(
    'automatic_thought',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _evidenceForMeta = const VerificationMeta(
    'evidenceFor',
  );
  @override
  late final GeneratedColumn<String> evidenceFor = GeneratedColumn<String>(
    'evidence_for',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _evidenceAgainstMeta = const VerificationMeta(
    'evidenceAgainst',
  );
  @override
  late final GeneratedColumn<String> evidenceAgainst = GeneratedColumn<String>(
    'evidence_against',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _balancedThoughtMeta = const VerificationMeta(
    'balancedThought',
  );
  @override
  late final GeneratedColumn<String> balancedThought = GeneratedColumn<String>(
    'balanced_thought',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _intensityAfterMeta = const VerificationMeta(
    'intensityAfter',
  );
  @override
  late final GeneratedColumn<int> intensityAfter = GeneratedColumn<int>(
    'intensity_after',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    at,
    situation,
    emotion,
    intensityBefore,
    automaticThought,
    evidenceFor,
    evidenceAgainst,
    balancedThought,
    intensityAfter,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'thought_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<ThoughtRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    if (data.containsKey('situation')) {
      context.handle(
        _situationMeta,
        situation.isAcceptableOrUnknown(data['situation']!, _situationMeta),
      );
    } else if (isInserting) {
      context.missing(_situationMeta);
    }
    if (data.containsKey('emotion')) {
      context.handle(
        _emotionMeta,
        emotion.isAcceptableOrUnknown(data['emotion']!, _emotionMeta),
      );
    } else if (isInserting) {
      context.missing(_emotionMeta);
    }
    if (data.containsKey('intensity_before')) {
      context.handle(
        _intensityBeforeMeta,
        intensityBefore.isAcceptableOrUnknown(
          data['intensity_before']!,
          _intensityBeforeMeta,
        ),
      );
    }
    if (data.containsKey('automatic_thought')) {
      context.handle(
        _automaticThoughtMeta,
        automaticThought.isAcceptableOrUnknown(
          data['automatic_thought']!,
          _automaticThoughtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_automaticThoughtMeta);
    }
    if (data.containsKey('evidence_for')) {
      context.handle(
        _evidenceForMeta,
        evidenceFor.isAcceptableOrUnknown(
          data['evidence_for']!,
          _evidenceForMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_evidenceForMeta);
    }
    if (data.containsKey('evidence_against')) {
      context.handle(
        _evidenceAgainstMeta,
        evidenceAgainst.isAcceptableOrUnknown(
          data['evidence_against']!,
          _evidenceAgainstMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_evidenceAgainstMeta);
    }
    if (data.containsKey('balanced_thought')) {
      context.handle(
        _balancedThoughtMeta,
        balancedThought.isAcceptableOrUnknown(
          data['balanced_thought']!,
          _balancedThoughtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_balancedThoughtMeta);
    }
    if (data.containsKey('intensity_after')) {
      context.handle(
        _intensityAfterMeta,
        intensityAfter.isAcceptableOrUnknown(
          data['intensity_after']!,
          _intensityAfterMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ThoughtRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ThoughtRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      at: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}at'],
      )!,
      situation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}situation'],
      )!,
      emotion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}emotion'],
      )!,
      intensityBefore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}intensity_before'],
      ),
      automaticThought: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}automatic_thought'],
      )!,
      evidenceFor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}evidence_for'],
      )!,
      evidenceAgainst: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}evidence_against'],
      )!,
      balancedThought: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}balanced_thought'],
      )!,
      intensityAfter: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}intensity_after'],
      ),
    );
  }

  @override
  $ThoughtRecordsTable createAlias(String alias) {
    return $ThoughtRecordsTable(attachedDatabase, alias);
  }
}

class ThoughtRecordsCompanion extends UpdateCompanion<ThoughtRecord> {
  final Value<String> id;
  final Value<DateTime> at;
  final Value<String> situation;
  final Value<String> emotion;
  final Value<int?> intensityBefore;
  final Value<String> automaticThought;
  final Value<String> evidenceFor;
  final Value<String> evidenceAgainst;
  final Value<String> balancedThought;
  final Value<int?> intensityAfter;
  final Value<int> rowid;
  const ThoughtRecordsCompanion({
    this.id = const Value.absent(),
    this.at = const Value.absent(),
    this.situation = const Value.absent(),
    this.emotion = const Value.absent(),
    this.intensityBefore = const Value.absent(),
    this.automaticThought = const Value.absent(),
    this.evidenceFor = const Value.absent(),
    this.evidenceAgainst = const Value.absent(),
    this.balancedThought = const Value.absent(),
    this.intensityAfter = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ThoughtRecordsCompanion.insert({
    required String id,
    required DateTime at,
    required String situation,
    required String emotion,
    this.intensityBefore = const Value.absent(),
    required String automaticThought,
    required String evidenceFor,
    required String evidenceAgainst,
    required String balancedThought,
    this.intensityAfter = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       at = Value(at),
       situation = Value(situation),
       emotion = Value(emotion),
       automaticThought = Value(automaticThought),
       evidenceFor = Value(evidenceFor),
       evidenceAgainst = Value(evidenceAgainst),
       balancedThought = Value(balancedThought);
  static Insertable<ThoughtRecord> custom({
    Expression<String>? id,
    Expression<DateTime>? at,
    Expression<String>? situation,
    Expression<String>? emotion,
    Expression<int>? intensityBefore,
    Expression<String>? automaticThought,
    Expression<String>? evidenceFor,
    Expression<String>? evidenceAgainst,
    Expression<String>? balancedThought,
    Expression<int>? intensityAfter,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (at != null) 'at': at,
      if (situation != null) 'situation': situation,
      if (emotion != null) 'emotion': emotion,
      if (intensityBefore != null) 'intensity_before': intensityBefore,
      if (automaticThought != null) 'automatic_thought': automaticThought,
      if (evidenceFor != null) 'evidence_for': evidenceFor,
      if (evidenceAgainst != null) 'evidence_against': evidenceAgainst,
      if (balancedThought != null) 'balanced_thought': balancedThought,
      if (intensityAfter != null) 'intensity_after': intensityAfter,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ThoughtRecordsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? at,
    Value<String>? situation,
    Value<String>? emotion,
    Value<int?>? intensityBefore,
    Value<String>? automaticThought,
    Value<String>? evidenceFor,
    Value<String>? evidenceAgainst,
    Value<String>? balancedThought,
    Value<int?>? intensityAfter,
    Value<int>? rowid,
  }) {
    return ThoughtRecordsCompanion(
      id: id ?? this.id,
      at: at ?? this.at,
      situation: situation ?? this.situation,
      emotion: emotion ?? this.emotion,
      intensityBefore: intensityBefore ?? this.intensityBefore,
      automaticThought: automaticThought ?? this.automaticThought,
      evidenceFor: evidenceFor ?? this.evidenceFor,
      evidenceAgainst: evidenceAgainst ?? this.evidenceAgainst,
      balancedThought: balancedThought ?? this.balancedThought,
      intensityAfter: intensityAfter ?? this.intensityAfter,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (situation.present) {
      map['situation'] = Variable<String>(situation.value);
    }
    if (emotion.present) {
      map['emotion'] = Variable<String>(emotion.value);
    }
    if (intensityBefore.present) {
      map['intensity_before'] = Variable<int>(intensityBefore.value);
    }
    if (automaticThought.present) {
      map['automatic_thought'] = Variable<String>(automaticThought.value);
    }
    if (evidenceFor.present) {
      map['evidence_for'] = Variable<String>(evidenceFor.value);
    }
    if (evidenceAgainst.present) {
      map['evidence_against'] = Variable<String>(evidenceAgainst.value);
    }
    if (balancedThought.present) {
      map['balanced_thought'] = Variable<String>(balancedThought.value);
    }
    if (intensityAfter.present) {
      map['intensity_after'] = Variable<int>(intensityAfter.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ThoughtRecordsCompanion(')
          ..write('id: $id, ')
          ..write('at: $at, ')
          ..write('situation: $situation, ')
          ..write('emotion: $emotion, ')
          ..write('intensityBefore: $intensityBefore, ')
          ..write('automaticThought: $automaticThought, ')
          ..write('evidenceFor: $evidenceFor, ')
          ..write('evidenceAgainst: $evidenceAgainst, ')
          ..write('balancedThought: $balancedThought, ')
          ..write('intensityAfter: $intensityAfter, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class _$ThoughtRecordInsertable implements Insertable<ThoughtRecord> {
  ThoughtRecord _object;
  _$ThoughtRecordInsertable(this._object);
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return ThoughtRecordsCompanion(
      id: Value(_object.id),
      at: Value(_object.at),
      situation: Value(_object.situation),
      emotion: Value(_object.emotion),
      intensityBefore: Value(_object.intensityBefore),
      automaticThought: Value(_object.automaticThought),
      evidenceFor: Value(_object.evidenceFor),
      evidenceAgainst: Value(_object.evidenceAgainst),
      balancedThought: Value(_object.balancedThought),
      intensityAfter: Value(_object.intensityAfter),
    ).toColumns(false);
  }
}

extension ThoughtRecordToInsertable on ThoughtRecord {
  _$ThoughtRecordInsertable toInsertable() {
    return _$ThoughtRecordInsertable(this);
  }
}

class $CrisisEntriesTable extends CrisisEntries
    with TableInfo<$CrisisEntriesTable, CrisisEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CrisisEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<CrisisKind, String> kind =
      GeneratedColumn<String>(
        'kind',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<CrisisKind>($CrisisEntriesTable.$converterkind);
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> triggers =
      GeneratedColumn<String>(
        'triggers',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<List<String>>($CrisisEntriesTable.$convertertriggers);
  static const VerificationMeta _sensoryLoadMeta = const VerificationMeta(
    'sensoryLoad',
  );
  @override
  late final GeneratedColumn<int> sensoryLoad = GeneratedColumn<int>(
    'sensory_load',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fatigueMeta = const VerificationMeta(
    'fatigue',
  );
  @override
  late final GeneratedColumn<int> fatigue = GeneratedColumn<int>(
    'fatigue',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _situationMeta = const VerificationMeta(
    'situation',
  );
  @override
  late final GeneratedColumn<String> situation = GeneratedColumn<String>(
    'situation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _warningSignsMeta = const VerificationMeta(
    'warningSigns',
  );
  @override
  late final GeneratedColumn<String> warningSigns = GeneratedColumn<String>(
    'warning_signs',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _helpedMeta = const VerificationMeta('helped');
  @override
  late final GeneratedColumn<String> helped = GeneratedColumn<String>(
    'helped',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _madeWorseMeta = const VerificationMeta(
    'madeWorse',
  );
  @override
  late final GeneratedColumn<String> madeWorse = GeneratedColumn<String>(
    'made_worse',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> emotions =
      GeneratedColumn<String>(
        'emotions',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<List<String>>($CrisisEntriesTable.$converteremotions);
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String>
  bodySignals = GeneratedColumn<String>(
    'body_signals',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<List<String>>($CrisisEntriesTable.$converterbodySignals);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    at,
    kind,
    triggers,
    sensoryLoad,
    fatigue,
    situation,
    warningSigns,
    helped,
    madeWorse,
    emotions,
    bodySignals,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'crisis_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<CrisisEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    if (data.containsKey('sensory_load')) {
      context.handle(
        _sensoryLoadMeta,
        sensoryLoad.isAcceptableOrUnknown(
          data['sensory_load']!,
          _sensoryLoadMeta,
        ),
      );
    }
    if (data.containsKey('fatigue')) {
      context.handle(
        _fatigueMeta,
        fatigue.isAcceptableOrUnknown(data['fatigue']!, _fatigueMeta),
      );
    }
    if (data.containsKey('situation')) {
      context.handle(
        _situationMeta,
        situation.isAcceptableOrUnknown(data['situation']!, _situationMeta),
      );
    } else if (isInserting) {
      context.missing(_situationMeta);
    }
    if (data.containsKey('warning_signs')) {
      context.handle(
        _warningSignsMeta,
        warningSigns.isAcceptableOrUnknown(
          data['warning_signs']!,
          _warningSignsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_warningSignsMeta);
    }
    if (data.containsKey('helped')) {
      context.handle(
        _helpedMeta,
        helped.isAcceptableOrUnknown(data['helped']!, _helpedMeta),
      );
    } else if (isInserting) {
      context.missing(_helpedMeta);
    }
    if (data.containsKey('made_worse')) {
      context.handle(
        _madeWorseMeta,
        madeWorse.isAcceptableOrUnknown(data['made_worse']!, _madeWorseMeta),
      );
    } else if (isInserting) {
      context.missing(_madeWorseMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CrisisEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CrisisEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      at: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}at'],
      )!,
      kind: $CrisisEntriesTable.$converterkind.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}kind'],
        )!,
      ),
      triggers: $CrisisEntriesTable.$convertertriggers.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}triggers'],
        )!,
      ),
      sensoryLoad: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sensory_load'],
      ),
      fatigue: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fatigue'],
      ),
      situation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}situation'],
      )!,
      warningSigns: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}warning_signs'],
      )!,
      helped: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}helped'],
      )!,
      madeWorse: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}made_worse'],
      )!,
      emotions: $CrisisEntriesTable.$converteremotions.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}emotions'],
        )!,
      ),
      bodySignals: $CrisisEntriesTable.$converterbodySignals.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}body_signals'],
        )!,
      ),
    );
  }

  @override
  $CrisisEntriesTable createAlias(String alias) {
    return $CrisisEntriesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<CrisisKind, String, String> $converterkind =
      const EnumNameConverter<CrisisKind>(CrisisKind.values);
  static TypeConverter<List<String>, String> $convertertriggers = stringList;
  static TypeConverter<List<String>, String> $converteremotions = stringList;
  static TypeConverter<List<String>, String> $converterbodySignals = stringList;
}

class CrisisEntriesCompanion extends UpdateCompanion<CrisisEntry> {
  final Value<String> id;
  final Value<DateTime> at;
  final Value<CrisisKind> kind;
  final Value<List<String>> triggers;
  final Value<int?> sensoryLoad;
  final Value<int?> fatigue;
  final Value<String> situation;
  final Value<String> warningSigns;
  final Value<String> helped;
  final Value<String> madeWorse;
  final Value<List<String>> emotions;
  final Value<List<String>> bodySignals;
  final Value<int> rowid;
  const CrisisEntriesCompanion({
    this.id = const Value.absent(),
    this.at = const Value.absent(),
    this.kind = const Value.absent(),
    this.triggers = const Value.absent(),
    this.sensoryLoad = const Value.absent(),
    this.fatigue = const Value.absent(),
    this.situation = const Value.absent(),
    this.warningSigns = const Value.absent(),
    this.helped = const Value.absent(),
    this.madeWorse = const Value.absent(),
    this.emotions = const Value.absent(),
    this.bodySignals = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CrisisEntriesCompanion.insert({
    required String id,
    required DateTime at,
    required CrisisKind kind,
    required List<String> triggers,
    this.sensoryLoad = const Value.absent(),
    this.fatigue = const Value.absent(),
    required String situation,
    required String warningSigns,
    required String helped,
    required String madeWorse,
    required List<String> emotions,
    required List<String> bodySignals,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       at = Value(at),
       kind = Value(kind),
       triggers = Value(triggers),
       situation = Value(situation),
       warningSigns = Value(warningSigns),
       helped = Value(helped),
       madeWorse = Value(madeWorse),
       emotions = Value(emotions),
       bodySignals = Value(bodySignals);
  static Insertable<CrisisEntry> custom({
    Expression<String>? id,
    Expression<DateTime>? at,
    Expression<String>? kind,
    Expression<String>? triggers,
    Expression<int>? sensoryLoad,
    Expression<int>? fatigue,
    Expression<String>? situation,
    Expression<String>? warningSigns,
    Expression<String>? helped,
    Expression<String>? madeWorse,
    Expression<String>? emotions,
    Expression<String>? bodySignals,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (at != null) 'at': at,
      if (kind != null) 'kind': kind,
      if (triggers != null) 'triggers': triggers,
      if (sensoryLoad != null) 'sensory_load': sensoryLoad,
      if (fatigue != null) 'fatigue': fatigue,
      if (situation != null) 'situation': situation,
      if (warningSigns != null) 'warning_signs': warningSigns,
      if (helped != null) 'helped': helped,
      if (madeWorse != null) 'made_worse': madeWorse,
      if (emotions != null) 'emotions': emotions,
      if (bodySignals != null) 'body_signals': bodySignals,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CrisisEntriesCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? at,
    Value<CrisisKind>? kind,
    Value<List<String>>? triggers,
    Value<int?>? sensoryLoad,
    Value<int?>? fatigue,
    Value<String>? situation,
    Value<String>? warningSigns,
    Value<String>? helped,
    Value<String>? madeWorse,
    Value<List<String>>? emotions,
    Value<List<String>>? bodySignals,
    Value<int>? rowid,
  }) {
    return CrisisEntriesCompanion(
      id: id ?? this.id,
      at: at ?? this.at,
      kind: kind ?? this.kind,
      triggers: triggers ?? this.triggers,
      sensoryLoad: sensoryLoad ?? this.sensoryLoad,
      fatigue: fatigue ?? this.fatigue,
      situation: situation ?? this.situation,
      warningSigns: warningSigns ?? this.warningSigns,
      helped: helped ?? this.helped,
      madeWorse: madeWorse ?? this.madeWorse,
      emotions: emotions ?? this.emotions,
      bodySignals: bodySignals ?? this.bodySignals,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(
        $CrisisEntriesTable.$converterkind.toSql(kind.value),
      );
    }
    if (triggers.present) {
      map['triggers'] = Variable<String>(
        $CrisisEntriesTable.$convertertriggers.toSql(triggers.value),
      );
    }
    if (sensoryLoad.present) {
      map['sensory_load'] = Variable<int>(sensoryLoad.value);
    }
    if (fatigue.present) {
      map['fatigue'] = Variable<int>(fatigue.value);
    }
    if (situation.present) {
      map['situation'] = Variable<String>(situation.value);
    }
    if (warningSigns.present) {
      map['warning_signs'] = Variable<String>(warningSigns.value);
    }
    if (helped.present) {
      map['helped'] = Variable<String>(helped.value);
    }
    if (madeWorse.present) {
      map['made_worse'] = Variable<String>(madeWorse.value);
    }
    if (emotions.present) {
      map['emotions'] = Variable<String>(
        $CrisisEntriesTable.$converteremotions.toSql(emotions.value),
      );
    }
    if (bodySignals.present) {
      map['body_signals'] = Variable<String>(
        $CrisisEntriesTable.$converterbodySignals.toSql(bodySignals.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CrisisEntriesCompanion(')
          ..write('id: $id, ')
          ..write('at: $at, ')
          ..write('kind: $kind, ')
          ..write('triggers: $triggers, ')
          ..write('sensoryLoad: $sensoryLoad, ')
          ..write('fatigue: $fatigue, ')
          ..write('situation: $situation, ')
          ..write('warningSigns: $warningSigns, ')
          ..write('helped: $helped, ')
          ..write('madeWorse: $madeWorse, ')
          ..write('emotions: $emotions, ')
          ..write('bodySignals: $bodySignals, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class _$CrisisEntryInsertable implements Insertable<CrisisEntry> {
  CrisisEntry _object;
  _$CrisisEntryInsertable(this._object);
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return CrisisEntriesCompanion(
      id: Value(_object.id),
      at: Value(_object.at),
      kind: Value(_object.kind),
      triggers: Value(_object.triggers),
      sensoryLoad: Value(_object.sensoryLoad),
      fatigue: Value(_object.fatigue),
      situation: Value(_object.situation),
      warningSigns: Value(_object.warningSigns),
      helped: Value(_object.helped),
      madeWorse: Value(_object.madeWorse),
      emotions: Value(_object.emotions),
      bodySignals: Value(_object.bodySignals),
    ).toColumns(false);
  }
}

extension CrisisEntryToInsertable on CrisisEntry {
  _$CrisisEntryInsertable toInsertable() {
    return _$CrisisEntryInsertable(this);
  }
}

class $DayChecksTable extends DayChecks
    with TableInfo<$DayChecksTable, DayCheck> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DayChecksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DayMood, String> mood =
      GeneratedColumn<String>(
        'mood',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DayMood>($DayChecksTable.$convertermood);
  @override
  List<GeneratedColumn> get $columns => [id, mood];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'day_checks';
  @override
  VerificationContext validateIntegrity(
    Insertable<DayCheck> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DayCheck map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DayCheck.fromRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      mood: $DayChecksTable.$convertermood.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}mood'],
        )!,
      ),
    );
  }

  @override
  $DayChecksTable createAlias(String alias) {
    return $DayChecksTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<DayMood, String, String> $convertermood =
      const EnumNameConverter<DayMood>(DayMood.values);
}

class DayChecksCompanion extends UpdateCompanion<DayCheck> {
  final Value<String> id;
  final Value<DayMood> mood;
  final Value<int> rowid;
  const DayChecksCompanion({
    this.id = const Value.absent(),
    this.mood = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DayChecksCompanion.insert({
    required String id,
    required DayMood mood,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       mood = Value(mood);
  static Insertable<DayCheck> custom({
    Expression<String>? id,
    Expression<String>? mood,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (mood != null) 'mood': mood,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DayChecksCompanion copyWith({
    Value<String>? id,
    Value<DayMood>? mood,
    Value<int>? rowid,
  }) {
    return DayChecksCompanion(
      id: id ?? this.id,
      mood: mood ?? this.mood,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (mood.present) {
      map['mood'] = Variable<String>(
        $DayChecksTable.$convertermood.toSql(mood.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DayChecksCompanion(')
          ..write('id: $id, ')
          ..write('mood: $mood, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class _$DayCheckInsertable implements Insertable<DayCheck> {
  DayCheck _object;
  _$DayCheckInsertable(this._object);
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return DayChecksCompanion(
      id: Value(_object.id),
      mood: Value(_object.mood),
    ).toColumns(false);
  }
}

extension DayCheckToInsertable on DayCheck {
  _$DayCheckInsertable toInsertable() {
    return _$DayCheckInsertable(this);
  }
}

class $SleepEntriesTable extends SleepEntries
    with TableInfo<$SleepEntriesTable, SleepEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SleepEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bedTimeMeta = const VerificationMeta(
    'bedTime',
  );
  @override
  late final GeneratedColumn<int> bedTime = GeneratedColumn<int>(
    'bed_time',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _wakeTimeMeta = const VerificationMeta(
    'wakeTime',
  );
  @override
  late final GeneratedColumn<int> wakeTime = GeneratedColumn<int>(
    'wake_time',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _latencyMeta = const VerificationMeta(
    'latency',
  );
  @override
  late final GeneratedColumn<int> latency = GeneratedColumn<int>(
    'latency',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _awakeningsMeta = const VerificationMeta(
    'awakenings',
  );
  @override
  late final GeneratedColumn<int> awakenings = GeneratedColumn<int>(
    'awakenings',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _qualityMeta = const VerificationMeta(
    'quality',
  );
  @override
  late final GeneratedColumn<int> quality = GeneratedColumn<int>(
    'quality',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    bedTime,
    wakeTime,
    latency,
    awakenings,
    quality,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sleep_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<SleepEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('bed_time')) {
      context.handle(
        _bedTimeMeta,
        bedTime.isAcceptableOrUnknown(data['bed_time']!, _bedTimeMeta),
      );
    } else if (isInserting) {
      context.missing(_bedTimeMeta);
    }
    if (data.containsKey('wake_time')) {
      context.handle(
        _wakeTimeMeta,
        wakeTime.isAcceptableOrUnknown(data['wake_time']!, _wakeTimeMeta),
      );
    } else if (isInserting) {
      context.missing(_wakeTimeMeta);
    }
    if (data.containsKey('latency')) {
      context.handle(
        _latencyMeta,
        latency.isAcceptableOrUnknown(data['latency']!, _latencyMeta),
      );
    } else if (isInserting) {
      context.missing(_latencyMeta);
    }
    if (data.containsKey('awakenings')) {
      context.handle(
        _awakeningsMeta,
        awakenings.isAcceptableOrUnknown(data['awakenings']!, _awakeningsMeta),
      );
    } else if (isInserting) {
      context.missing(_awakeningsMeta);
    }
    if (data.containsKey('quality')) {
      context.handle(
        _qualityMeta,
        quality.isAcceptableOrUnknown(data['quality']!, _qualityMeta),
      );
    } else if (isInserting) {
      context.missing(_qualityMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SleepEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SleepEntry.fromRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      bedTime: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bed_time'],
      )!,
      wakeTime: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}wake_time'],
      )!,
      latency: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}latency'],
      )!,
      awakenings: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}awakenings'],
      )!,
      quality: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quality'],
      )!,
    );
  }

  @override
  $SleepEntriesTable createAlias(String alias) {
    return $SleepEntriesTable(attachedDatabase, alias);
  }
}

class SleepEntriesCompanion extends UpdateCompanion<SleepEntry> {
  final Value<String> id;
  final Value<int> bedTime;
  final Value<int> wakeTime;
  final Value<int> latency;
  final Value<int> awakenings;
  final Value<int> quality;
  final Value<int> rowid;
  const SleepEntriesCompanion({
    this.id = const Value.absent(),
    this.bedTime = const Value.absent(),
    this.wakeTime = const Value.absent(),
    this.latency = const Value.absent(),
    this.awakenings = const Value.absent(),
    this.quality = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SleepEntriesCompanion.insert({
    required String id,
    required int bedTime,
    required int wakeTime,
    required int latency,
    required int awakenings,
    required int quality,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       bedTime = Value(bedTime),
       wakeTime = Value(wakeTime),
       latency = Value(latency),
       awakenings = Value(awakenings),
       quality = Value(quality);
  static Insertable<SleepEntry> custom({
    Expression<String>? id,
    Expression<int>? bedTime,
    Expression<int>? wakeTime,
    Expression<int>? latency,
    Expression<int>? awakenings,
    Expression<int>? quality,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (bedTime != null) 'bed_time': bedTime,
      if (wakeTime != null) 'wake_time': wakeTime,
      if (latency != null) 'latency': latency,
      if (awakenings != null) 'awakenings': awakenings,
      if (quality != null) 'quality': quality,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SleepEntriesCompanion copyWith({
    Value<String>? id,
    Value<int>? bedTime,
    Value<int>? wakeTime,
    Value<int>? latency,
    Value<int>? awakenings,
    Value<int>? quality,
    Value<int>? rowid,
  }) {
    return SleepEntriesCompanion(
      id: id ?? this.id,
      bedTime: bedTime ?? this.bedTime,
      wakeTime: wakeTime ?? this.wakeTime,
      latency: latency ?? this.latency,
      awakenings: awakenings ?? this.awakenings,
      quality: quality ?? this.quality,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (bedTime.present) {
      map['bed_time'] = Variable<int>(bedTime.value);
    }
    if (wakeTime.present) {
      map['wake_time'] = Variable<int>(wakeTime.value);
    }
    if (latency.present) {
      map['latency'] = Variable<int>(latency.value);
    }
    if (awakenings.present) {
      map['awakenings'] = Variable<int>(awakenings.value);
    }
    if (quality.present) {
      map['quality'] = Variable<int>(quality.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SleepEntriesCompanion(')
          ..write('id: $id, ')
          ..write('bedTime: $bedTime, ')
          ..write('wakeTime: $wakeTime, ')
          ..write('latency: $latency, ')
          ..write('awakenings: $awakenings, ')
          ..write('quality: $quality, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class _$SleepEntryInsertable implements Insertable<SleepEntry> {
  SleepEntry _object;
  _$SleepEntryInsertable(this._object);
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return SleepEntriesCompanion(
      id: Value(_object.id),
      bedTime: Value(_object.bedTime),
      wakeTime: Value(_object.wakeTime),
      latency: Value(_object.latency),
      awakenings: Value(_object.awakenings),
      quality: Value(_object.quality),
    ).toColumns(false);
  }
}

extension SleepEntryToInsertable on SleepEntry {
  _$SleepEntryInsertable toInsertable() {
    return _$SleepEntryInsertable(this);
  }
}

class $ProblemRecordsTable extends ProblemRecords
    with TableInfo<$ProblemRecordsTable, ProblemRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProblemRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _problemMeta = const VerificationMeta(
    'problem',
  );
  @override
  late final GeneratedColumn<String> problem = GeneratedColumn<String>(
    'problem',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _goalMeta = const VerificationMeta('goal');
  @override
  late final GeneratedColumn<String> goal = GeneratedColumn<String>(
    'goal',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<ProblemOption>, String>
  options = GeneratedColumn<String>(
    'options',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<List<ProblemOption>>($ProblemRecordsTable.$converteroptions);
  static const VerificationMeta _chosenMeta = const VerificationMeta('chosen');
  @override
  late final GeneratedColumn<int> chosen = GeneratedColumn<int>(
    'chosen',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _planMeta = const VerificationMeta('plan');
  @override
  late final GeneratedColumn<String> plan = GeneratedColumn<String>(
    'plan',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outcomeMeta = const VerificationMeta(
    'outcome',
  );
  @override
  late final GeneratedColumn<String> outcome = GeneratedColumn<String>(
    'outcome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _solvedMeta = const VerificationMeta('solved');
  @override
  late final GeneratedColumn<int> solved = GeneratedColumn<int>(
    'solved',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    at,
    problem,
    goal,
    options,
    chosen,
    plan,
    outcome,
    solved,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'problem_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProblemRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    if (data.containsKey('problem')) {
      context.handle(
        _problemMeta,
        problem.isAcceptableOrUnknown(data['problem']!, _problemMeta),
      );
    } else if (isInserting) {
      context.missing(_problemMeta);
    }
    if (data.containsKey('goal')) {
      context.handle(
        _goalMeta,
        goal.isAcceptableOrUnknown(data['goal']!, _goalMeta),
      );
    } else if (isInserting) {
      context.missing(_goalMeta);
    }
    if (data.containsKey('chosen')) {
      context.handle(
        _chosenMeta,
        chosen.isAcceptableOrUnknown(data['chosen']!, _chosenMeta),
      );
    }
    if (data.containsKey('plan')) {
      context.handle(
        _planMeta,
        plan.isAcceptableOrUnknown(data['plan']!, _planMeta),
      );
    } else if (isInserting) {
      context.missing(_planMeta);
    }
    if (data.containsKey('outcome')) {
      context.handle(
        _outcomeMeta,
        outcome.isAcceptableOrUnknown(data['outcome']!, _outcomeMeta),
      );
    } else if (isInserting) {
      context.missing(_outcomeMeta);
    }
    if (data.containsKey('solved')) {
      context.handle(
        _solvedMeta,
        solved.isAcceptableOrUnknown(data['solved']!, _solvedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProblemRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProblemRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      at: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}at'],
      )!,
      problem: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}problem'],
      )!,
      goal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}goal'],
      )!,
      options: $ProblemRecordsTable.$converteroptions.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}options'],
        )!,
      ),
      chosen: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}chosen'],
      ),
      plan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plan'],
      )!,
      outcome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outcome'],
      )!,
      solved: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}solved'],
      ),
    );
  }

  @override
  $ProblemRecordsTable createAlias(String alias) {
    return $ProblemRecordsTable(attachedDatabase, alias);
  }

  static TypeConverter<List<ProblemOption>, String> $converteroptions =
      problemOptions;
}

class ProblemRecordsCompanion extends UpdateCompanion<ProblemRecord> {
  final Value<String> id;
  final Value<DateTime> at;
  final Value<String> problem;
  final Value<String> goal;
  final Value<List<ProblemOption>> options;
  final Value<int?> chosen;
  final Value<String> plan;
  final Value<String> outcome;
  final Value<int?> solved;
  final Value<int> rowid;
  const ProblemRecordsCompanion({
    this.id = const Value.absent(),
    this.at = const Value.absent(),
    this.problem = const Value.absent(),
    this.goal = const Value.absent(),
    this.options = const Value.absent(),
    this.chosen = const Value.absent(),
    this.plan = const Value.absent(),
    this.outcome = const Value.absent(),
    this.solved = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProblemRecordsCompanion.insert({
    required String id,
    required DateTime at,
    required String problem,
    required String goal,
    required List<ProblemOption> options,
    this.chosen = const Value.absent(),
    required String plan,
    required String outcome,
    this.solved = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       at = Value(at),
       problem = Value(problem),
       goal = Value(goal),
       options = Value(options),
       plan = Value(plan),
       outcome = Value(outcome);
  static Insertable<ProblemRecord> custom({
    Expression<String>? id,
    Expression<DateTime>? at,
    Expression<String>? problem,
    Expression<String>? goal,
    Expression<String>? options,
    Expression<int>? chosen,
    Expression<String>? plan,
    Expression<String>? outcome,
    Expression<int>? solved,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (at != null) 'at': at,
      if (problem != null) 'problem': problem,
      if (goal != null) 'goal': goal,
      if (options != null) 'options': options,
      if (chosen != null) 'chosen': chosen,
      if (plan != null) 'plan': plan,
      if (outcome != null) 'outcome': outcome,
      if (solved != null) 'solved': solved,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProblemRecordsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? at,
    Value<String>? problem,
    Value<String>? goal,
    Value<List<ProblemOption>>? options,
    Value<int?>? chosen,
    Value<String>? plan,
    Value<String>? outcome,
    Value<int?>? solved,
    Value<int>? rowid,
  }) {
    return ProblemRecordsCompanion(
      id: id ?? this.id,
      at: at ?? this.at,
      problem: problem ?? this.problem,
      goal: goal ?? this.goal,
      options: options ?? this.options,
      chosen: chosen ?? this.chosen,
      plan: plan ?? this.plan,
      outcome: outcome ?? this.outcome,
      solved: solved ?? this.solved,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (problem.present) {
      map['problem'] = Variable<String>(problem.value);
    }
    if (goal.present) {
      map['goal'] = Variable<String>(goal.value);
    }
    if (options.present) {
      map['options'] = Variable<String>(
        $ProblemRecordsTable.$converteroptions.toSql(options.value),
      );
    }
    if (chosen.present) {
      map['chosen'] = Variable<int>(chosen.value);
    }
    if (plan.present) {
      map['plan'] = Variable<String>(plan.value);
    }
    if (outcome.present) {
      map['outcome'] = Variable<String>(outcome.value);
    }
    if (solved.present) {
      map['solved'] = Variable<int>(solved.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProblemRecordsCompanion(')
          ..write('id: $id, ')
          ..write('at: $at, ')
          ..write('problem: $problem, ')
          ..write('goal: $goal, ')
          ..write('options: $options, ')
          ..write('chosen: $chosen, ')
          ..write('plan: $plan, ')
          ..write('outcome: $outcome, ')
          ..write('solved: $solved, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class _$ProblemRecordInsertable implements Insertable<ProblemRecord> {
  ProblemRecord _object;
  _$ProblemRecordInsertable(this._object);
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return ProblemRecordsCompanion(
      id: Value(_object.id),
      at: Value(_object.at),
      problem: Value(_object.problem),
      goal: Value(_object.goal),
      options: Value(_object.options),
      chosen: Value(_object.chosen),
      plan: Value(_object.plan),
      outcome: Value(_object.outcome),
      solved: Value(_object.solved),
    ).toColumns(false);
  }
}

extension ProblemRecordToInsertable on ProblemRecord {
  _$ProblemRecordInsertable toInsertable() {
    return _$ProblemRecordInsertable(this);
  }
}

class $ExposureLaddersTable extends ExposureLadders
    with TableInfo<$ExposureLaddersTable, ExposureLadder> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExposureLaddersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fearMeta = const VerificationMeta('fear');
  @override
  late final GeneratedColumn<String> fear = GeneratedColumn<String>(
    'fear',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _goalMeta = const VerificationMeta('goal');
  @override
  late final GeneratedColumn<String> goal = GeneratedColumn<String>(
    'goal',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<ExposureStep>, String>
  steps = GeneratedColumn<String>(
    'steps',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<List<ExposureStep>>($ExposureLaddersTable.$convertersteps);
  @override
  List<GeneratedColumn> get $columns => [id, at, fear, goal, steps];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'exposure_ladders';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExposureLadder> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    if (data.containsKey('fear')) {
      context.handle(
        _fearMeta,
        fear.isAcceptableOrUnknown(data['fear']!, _fearMeta),
      );
    } else if (isInserting) {
      context.missing(_fearMeta);
    }
    if (data.containsKey('goal')) {
      context.handle(
        _goalMeta,
        goal.isAcceptableOrUnknown(data['goal']!, _goalMeta),
      );
    } else if (isInserting) {
      context.missing(_goalMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExposureLadder map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExposureLadder(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      at: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}at'],
      )!,
      fear: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fear'],
      )!,
      goal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}goal'],
      )!,
      steps: $ExposureLaddersTable.$convertersteps.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}steps'],
        )!,
      ),
    );
  }

  @override
  $ExposureLaddersTable createAlias(String alias) {
    return $ExposureLaddersTable(attachedDatabase, alias);
  }

  static TypeConverter<List<ExposureStep>, String> $convertersteps =
      exposureSteps;
}

class ExposureLaddersCompanion extends UpdateCompanion<ExposureLadder> {
  final Value<String> id;
  final Value<DateTime> at;
  final Value<String> fear;
  final Value<String> goal;
  final Value<List<ExposureStep>> steps;
  final Value<int> rowid;
  const ExposureLaddersCompanion({
    this.id = const Value.absent(),
    this.at = const Value.absent(),
    this.fear = const Value.absent(),
    this.goal = const Value.absent(),
    this.steps = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExposureLaddersCompanion.insert({
    required String id,
    required DateTime at,
    required String fear,
    required String goal,
    required List<ExposureStep> steps,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       at = Value(at),
       fear = Value(fear),
       goal = Value(goal),
       steps = Value(steps);
  static Insertable<ExposureLadder> custom({
    Expression<String>? id,
    Expression<DateTime>? at,
    Expression<String>? fear,
    Expression<String>? goal,
    Expression<String>? steps,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (at != null) 'at': at,
      if (fear != null) 'fear': fear,
      if (goal != null) 'goal': goal,
      if (steps != null) 'steps': steps,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExposureLaddersCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? at,
    Value<String>? fear,
    Value<String>? goal,
    Value<List<ExposureStep>>? steps,
    Value<int>? rowid,
  }) {
    return ExposureLaddersCompanion(
      id: id ?? this.id,
      at: at ?? this.at,
      fear: fear ?? this.fear,
      goal: goal ?? this.goal,
      steps: steps ?? this.steps,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (fear.present) {
      map['fear'] = Variable<String>(fear.value);
    }
    if (goal.present) {
      map['goal'] = Variable<String>(goal.value);
    }
    if (steps.present) {
      map['steps'] = Variable<String>(
        $ExposureLaddersTable.$convertersteps.toSql(steps.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExposureLaddersCompanion(')
          ..write('id: $id, ')
          ..write('at: $at, ')
          ..write('fear: $fear, ')
          ..write('goal: $goal, ')
          ..write('steps: $steps, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class _$ExposureLadderInsertable implements Insertable<ExposureLadder> {
  ExposureLadder _object;
  _$ExposureLadderInsertable(this._object);
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return ExposureLaddersCompanion(
      id: Value(_object.id),
      at: Value(_object.at),
      fear: Value(_object.fear),
      goal: Value(_object.goal),
      steps: Value(_object.steps),
    ).toColumns(false);
  }
}

extension ExposureLadderToInsertable on ExposureLadder {
  _$ExposureLadderInsertable toInsertable() {
    return _$ExposureLadderInsertable(this);
  }
}

class $ExposureAttemptsTable extends ExposureAttempts
    with TableInfo<$ExposureAttemptsTable, ExposureAttempt> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExposureAttemptsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ladderMeta = const VerificationMeta('ladder');
  @override
  late final GeneratedColumn<String> ladder = GeneratedColumn<String>(
    'ladder',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stepMeta = const VerificationMeta('step');
  @override
  late final GeneratedColumn<String> step = GeneratedColumn<String>(
    'step',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expectationMeta = const VerificationMeta(
    'expectation',
  );
  @override
  late final GeneratedColumn<String> expectation = GeneratedColumn<String>(
    'expectation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fearBeforeMeta = const VerificationMeta(
    'fearBefore',
  );
  @override
  late final GeneratedColumn<int> fearBefore = GeneratedColumn<int>(
    'fear_before',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fearPeakMeta = const VerificationMeta(
    'fearPeak',
  );
  @override
  late final GeneratedColumn<int> fearPeak = GeneratedColumn<int>(
    'fear_peak',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fearAfterMeta = const VerificationMeta(
    'fearAfter',
  );
  @override
  late final GeneratedColumn<int> fearAfter = GeneratedColumn<int>(
    'fear_after',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _outcomeMeta = const VerificationMeta(
    'outcome',
  );
  @override
  late final GeneratedColumn<String> outcome = GeneratedColumn<String>(
    'outcome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    ladder,
    step,
    at,
    expectation,
    fearBefore,
    fearPeak,
    fearAfter,
    outcome,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'exposure_attempts';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExposureAttempt> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('ladder')) {
      context.handle(
        _ladderMeta,
        ladder.isAcceptableOrUnknown(data['ladder']!, _ladderMeta),
      );
    } else if (isInserting) {
      context.missing(_ladderMeta);
    }
    if (data.containsKey('step')) {
      context.handle(
        _stepMeta,
        step.isAcceptableOrUnknown(data['step']!, _stepMeta),
      );
    } else if (isInserting) {
      context.missing(_stepMeta);
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    if (data.containsKey('expectation')) {
      context.handle(
        _expectationMeta,
        expectation.isAcceptableOrUnknown(
          data['expectation']!,
          _expectationMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_expectationMeta);
    }
    if (data.containsKey('fear_before')) {
      context.handle(
        _fearBeforeMeta,
        fearBefore.isAcceptableOrUnknown(data['fear_before']!, _fearBeforeMeta),
      );
    }
    if (data.containsKey('fear_peak')) {
      context.handle(
        _fearPeakMeta,
        fearPeak.isAcceptableOrUnknown(data['fear_peak']!, _fearPeakMeta),
      );
    }
    if (data.containsKey('fear_after')) {
      context.handle(
        _fearAfterMeta,
        fearAfter.isAcceptableOrUnknown(data['fear_after']!, _fearAfterMeta),
      );
    }
    if (data.containsKey('outcome')) {
      context.handle(
        _outcomeMeta,
        outcome.isAcceptableOrUnknown(data['outcome']!, _outcomeMeta),
      );
    } else if (isInserting) {
      context.missing(_outcomeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExposureAttempt map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExposureAttempt(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      ladder: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ladder'],
      )!,
      step: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}step'],
      )!,
      at: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}at'],
      )!,
      expectation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}expectation'],
      )!,
      fearBefore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fear_before'],
      ),
      fearPeak: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fear_peak'],
      ),
      fearAfter: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fear_after'],
      ),
      outcome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outcome'],
      )!,
    );
  }

  @override
  $ExposureAttemptsTable createAlias(String alias) {
    return $ExposureAttemptsTable(attachedDatabase, alias);
  }
}

class ExposureAttemptsCompanion extends UpdateCompanion<ExposureAttempt> {
  final Value<String> id;
  final Value<String> ladder;
  final Value<String> step;
  final Value<DateTime> at;
  final Value<String> expectation;
  final Value<int?> fearBefore;
  final Value<int?> fearPeak;
  final Value<int?> fearAfter;
  final Value<String> outcome;
  final Value<int> rowid;
  const ExposureAttemptsCompanion({
    this.id = const Value.absent(),
    this.ladder = const Value.absent(),
    this.step = const Value.absent(),
    this.at = const Value.absent(),
    this.expectation = const Value.absent(),
    this.fearBefore = const Value.absent(),
    this.fearPeak = const Value.absent(),
    this.fearAfter = const Value.absent(),
    this.outcome = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExposureAttemptsCompanion.insert({
    required String id,
    required String ladder,
    required String step,
    required DateTime at,
    required String expectation,
    this.fearBefore = const Value.absent(),
    this.fearPeak = const Value.absent(),
    this.fearAfter = const Value.absent(),
    required String outcome,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       ladder = Value(ladder),
       step = Value(step),
       at = Value(at),
       expectation = Value(expectation),
       outcome = Value(outcome);
  static Insertable<ExposureAttempt> custom({
    Expression<String>? id,
    Expression<String>? ladder,
    Expression<String>? step,
    Expression<DateTime>? at,
    Expression<String>? expectation,
    Expression<int>? fearBefore,
    Expression<int>? fearPeak,
    Expression<int>? fearAfter,
    Expression<String>? outcome,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ladder != null) 'ladder': ladder,
      if (step != null) 'step': step,
      if (at != null) 'at': at,
      if (expectation != null) 'expectation': expectation,
      if (fearBefore != null) 'fear_before': fearBefore,
      if (fearPeak != null) 'fear_peak': fearPeak,
      if (fearAfter != null) 'fear_after': fearAfter,
      if (outcome != null) 'outcome': outcome,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExposureAttemptsCompanion copyWith({
    Value<String>? id,
    Value<String>? ladder,
    Value<String>? step,
    Value<DateTime>? at,
    Value<String>? expectation,
    Value<int?>? fearBefore,
    Value<int?>? fearPeak,
    Value<int?>? fearAfter,
    Value<String>? outcome,
    Value<int>? rowid,
  }) {
    return ExposureAttemptsCompanion(
      id: id ?? this.id,
      ladder: ladder ?? this.ladder,
      step: step ?? this.step,
      at: at ?? this.at,
      expectation: expectation ?? this.expectation,
      fearBefore: fearBefore ?? this.fearBefore,
      fearPeak: fearPeak ?? this.fearPeak,
      fearAfter: fearAfter ?? this.fearAfter,
      outcome: outcome ?? this.outcome,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (ladder.present) {
      map['ladder'] = Variable<String>(ladder.value);
    }
    if (step.present) {
      map['step'] = Variable<String>(step.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (expectation.present) {
      map['expectation'] = Variable<String>(expectation.value);
    }
    if (fearBefore.present) {
      map['fear_before'] = Variable<int>(fearBefore.value);
    }
    if (fearPeak.present) {
      map['fear_peak'] = Variable<int>(fearPeak.value);
    }
    if (fearAfter.present) {
      map['fear_after'] = Variable<int>(fearAfter.value);
    }
    if (outcome.present) {
      map['outcome'] = Variable<String>(outcome.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExposureAttemptsCompanion(')
          ..write('id: $id, ')
          ..write('ladder: $ladder, ')
          ..write('step: $step, ')
          ..write('at: $at, ')
          ..write('expectation: $expectation, ')
          ..write('fearBefore: $fearBefore, ')
          ..write('fearPeak: $fearPeak, ')
          ..write('fearAfter: $fearAfter, ')
          ..write('outcome: $outcome, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class _$ExposureAttemptInsertable implements Insertable<ExposureAttempt> {
  ExposureAttempt _object;
  _$ExposureAttemptInsertable(this._object);
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return ExposureAttemptsCompanion(
      id: Value(_object.id),
      ladder: Value(_object.ladder),
      step: Value(_object.step),
      at: Value(_object.at),
      expectation: Value(_object.expectation),
      fearBefore: Value(_object.fearBefore),
      fearPeak: Value(_object.fearPeak),
      fearAfter: Value(_object.fearAfter),
      outcome: Value(_object.outcome),
    ).toColumns(false);
  }
}

extension ExposureAttemptToInsertable on ExposureAttempt {
  _$ExposureAttemptInsertable toInsertable() {
    return _$ExposureAttemptInsertable(this);
  }
}

class $CompassionNotesTable extends CompassionNotes
    with TableInfo<$CompassionNotesTable, CompassionNote> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CompassionNotesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _crisisMeta = const VerificationMeta('crisis');
  @override
  late final GeneratedColumn<String> crisis = GeneratedColumn<String>(
    'crisis',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _eventMeta = const VerificationMeta('event');
  @override
  late final GeneratedColumn<String> event = GeneratedColumn<String>(
    'event',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _selfTalkMeta = const VerificationMeta(
    'selfTalk',
  );
  @override
  late final GeneratedColumn<String> selfTalk = GeneratedColumn<String>(
    'self_talk',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _toFriendMeta = const VerificationMeta(
    'toFriend',
  );
  @override
  late final GeneratedColumn<String> toFriend = GeneratedColumn<String>(
    'to_friend',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _toSelfMeta = const VerificationMeta('toSelf');
  @override
  late final GeneratedColumn<String> toSelf = GeneratedColumn<String>(
    'to_self',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _blameBeforeMeta = const VerificationMeta(
    'blameBefore',
  );
  @override
  late final GeneratedColumn<int> blameBefore = GeneratedColumn<int>(
    'blame_before',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _blameAfterMeta = const VerificationMeta(
    'blameAfter',
  );
  @override
  late final GeneratedColumn<int> blameAfter = GeneratedColumn<int>(
    'blame_after',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    at,
    crisis,
    event,
    selfTalk,
    toFriend,
    toSelf,
    blameBefore,
    blameAfter,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'compassion_notes';
  @override
  VerificationContext validateIntegrity(
    Insertable<CompassionNote> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    if (data.containsKey('crisis')) {
      context.handle(
        _crisisMeta,
        crisis.isAcceptableOrUnknown(data['crisis']!, _crisisMeta),
      );
    }
    if (data.containsKey('event')) {
      context.handle(
        _eventMeta,
        event.isAcceptableOrUnknown(data['event']!, _eventMeta),
      );
    } else if (isInserting) {
      context.missing(_eventMeta);
    }
    if (data.containsKey('self_talk')) {
      context.handle(
        _selfTalkMeta,
        selfTalk.isAcceptableOrUnknown(data['self_talk']!, _selfTalkMeta),
      );
    } else if (isInserting) {
      context.missing(_selfTalkMeta);
    }
    if (data.containsKey('to_friend')) {
      context.handle(
        _toFriendMeta,
        toFriend.isAcceptableOrUnknown(data['to_friend']!, _toFriendMeta),
      );
    } else if (isInserting) {
      context.missing(_toFriendMeta);
    }
    if (data.containsKey('to_self')) {
      context.handle(
        _toSelfMeta,
        toSelf.isAcceptableOrUnknown(data['to_self']!, _toSelfMeta),
      );
    } else if (isInserting) {
      context.missing(_toSelfMeta);
    }
    if (data.containsKey('blame_before')) {
      context.handle(
        _blameBeforeMeta,
        blameBefore.isAcceptableOrUnknown(
          data['blame_before']!,
          _blameBeforeMeta,
        ),
      );
    }
    if (data.containsKey('blame_after')) {
      context.handle(
        _blameAfterMeta,
        blameAfter.isAcceptableOrUnknown(data['blame_after']!, _blameAfterMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CompassionNote map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CompassionNote(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      at: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}at'],
      )!,
      crisis: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}crisis'],
      ),
      event: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}event'],
      )!,
      selfTalk: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}self_talk'],
      )!,
      toFriend: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}to_friend'],
      )!,
      toSelf: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}to_self'],
      )!,
      blameBefore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}blame_before'],
      ),
      blameAfter: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}blame_after'],
      ),
    );
  }

  @override
  $CompassionNotesTable createAlias(String alias) {
    return $CompassionNotesTable(attachedDatabase, alias);
  }
}

class CompassionNotesCompanion extends UpdateCompanion<CompassionNote> {
  final Value<String> id;
  final Value<DateTime> at;
  final Value<String?> crisis;
  final Value<String> event;
  final Value<String> selfTalk;
  final Value<String> toFriend;
  final Value<String> toSelf;
  final Value<int?> blameBefore;
  final Value<int?> blameAfter;
  final Value<int> rowid;
  const CompassionNotesCompanion({
    this.id = const Value.absent(),
    this.at = const Value.absent(),
    this.crisis = const Value.absent(),
    this.event = const Value.absent(),
    this.selfTalk = const Value.absent(),
    this.toFriend = const Value.absent(),
    this.toSelf = const Value.absent(),
    this.blameBefore = const Value.absent(),
    this.blameAfter = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CompassionNotesCompanion.insert({
    required String id,
    required DateTime at,
    this.crisis = const Value.absent(),
    required String event,
    required String selfTalk,
    required String toFriend,
    required String toSelf,
    this.blameBefore = const Value.absent(),
    this.blameAfter = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       at = Value(at),
       event = Value(event),
       selfTalk = Value(selfTalk),
       toFriend = Value(toFriend),
       toSelf = Value(toSelf);
  static Insertable<CompassionNote> custom({
    Expression<String>? id,
    Expression<DateTime>? at,
    Expression<String>? crisis,
    Expression<String>? event,
    Expression<String>? selfTalk,
    Expression<String>? toFriend,
    Expression<String>? toSelf,
    Expression<int>? blameBefore,
    Expression<int>? blameAfter,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (at != null) 'at': at,
      if (crisis != null) 'crisis': crisis,
      if (event != null) 'event': event,
      if (selfTalk != null) 'self_talk': selfTalk,
      if (toFriend != null) 'to_friend': toFriend,
      if (toSelf != null) 'to_self': toSelf,
      if (blameBefore != null) 'blame_before': blameBefore,
      if (blameAfter != null) 'blame_after': blameAfter,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CompassionNotesCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? at,
    Value<String?>? crisis,
    Value<String>? event,
    Value<String>? selfTalk,
    Value<String>? toFriend,
    Value<String>? toSelf,
    Value<int?>? blameBefore,
    Value<int?>? blameAfter,
    Value<int>? rowid,
  }) {
    return CompassionNotesCompanion(
      id: id ?? this.id,
      at: at ?? this.at,
      crisis: crisis ?? this.crisis,
      event: event ?? this.event,
      selfTalk: selfTalk ?? this.selfTalk,
      toFriend: toFriend ?? this.toFriend,
      toSelf: toSelf ?? this.toSelf,
      blameBefore: blameBefore ?? this.blameBefore,
      blameAfter: blameAfter ?? this.blameAfter,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (crisis.present) {
      map['crisis'] = Variable<String>(crisis.value);
    }
    if (event.present) {
      map['event'] = Variable<String>(event.value);
    }
    if (selfTalk.present) {
      map['self_talk'] = Variable<String>(selfTalk.value);
    }
    if (toFriend.present) {
      map['to_friend'] = Variable<String>(toFriend.value);
    }
    if (toSelf.present) {
      map['to_self'] = Variable<String>(toSelf.value);
    }
    if (blameBefore.present) {
      map['blame_before'] = Variable<int>(blameBefore.value);
    }
    if (blameAfter.present) {
      map['blame_after'] = Variable<int>(blameAfter.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CompassionNotesCompanion(')
          ..write('id: $id, ')
          ..write('at: $at, ')
          ..write('crisis: $crisis, ')
          ..write('event: $event, ')
          ..write('selfTalk: $selfTalk, ')
          ..write('toFriend: $toFriend, ')
          ..write('toSelf: $toSelf, ')
          ..write('blameBefore: $blameBefore, ')
          ..write('blameAfter: $blameAfter, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class _$CompassionNoteInsertable implements Insertable<CompassionNote> {
  CompassionNote _object;
  _$CompassionNoteInsertable(this._object);
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return CompassionNotesCompanion(
      id: Value(_object.id),
      at: Value(_object.at),
      crisis: Value(_object.crisis),
      event: Value(_object.event),
      selfTalk: Value(_object.selfTalk),
      toFriend: Value(_object.toFriend),
      toSelf: Value(_object.toSelf),
      blameBefore: Value(_object.blameBefore),
      blameAfter: Value(_object.blameAfter),
    ).toColumns(false);
  }
}

extension CompassionNoteToInsertable on CompassionNote {
  _$CompassionNoteInsertable toInsertable() {
    return _$CompassionNoteInsertable(this);
  }
}

class $SelfMessagesTable extends SelfMessages
    with TableInfo<$SelfMessagesTable, SelfMessage> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SelfMessagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<SelfMessageKind, String> kind =
      GeneratedColumn<String>(
        'kind',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<SelfMessageKind>($SelfMessagesTable.$converterkind);
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _secondsMeta = const VerificationMeta(
    'seconds',
  );
  @override
  late final GeneratedColumn<int> seconds = GeneratedColumn<int>(
    'seconds',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, position, kind, body, seconds];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'self_messages';
  @override
  VerificationContext validateIntegrity(
    Insertable<SelfMessage> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    if (data.containsKey('seconds')) {
      context.handle(
        _secondsMeta,
        seconds.isAcceptableOrUnknown(data['seconds']!, _secondsMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SelfMessage map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SelfMessage(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      kind: $SelfMessagesTable.$converterkind.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}kind'],
        )!,
      ),
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
      seconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seconds'],
      ),
    );
  }

  @override
  $SelfMessagesTable createAlias(String alias) {
    return $SelfMessagesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<SelfMessageKind, String, String> $converterkind =
      const EnumNameConverter<SelfMessageKind>(SelfMessageKind.values);
}

class SelfMessagesCompanion extends UpdateCompanion<SelfMessage> {
  final Value<String> id;
  final Value<int> position;
  final Value<SelfMessageKind> kind;
  final Value<String> body;
  final Value<int?> seconds;
  final Value<int> rowid;
  const SelfMessagesCompanion({
    this.id = const Value.absent(),
    this.position = const Value.absent(),
    this.kind = const Value.absent(),
    this.body = const Value.absent(),
    this.seconds = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SelfMessagesCompanion.insert({
    required String id,
    required int position,
    required SelfMessageKind kind,
    required String body,
    this.seconds = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       position = Value(position),
       kind = Value(kind),
       body = Value(body);
  static Insertable<SelfMessage> custom({
    Expression<String>? id,
    Expression<int>? position,
    Expression<String>? kind,
    Expression<String>? body,
    Expression<int>? seconds,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (position != null) 'position': position,
      if (kind != null) 'kind': kind,
      if (body != null) 'body': body,
      if (seconds != null) 'seconds': seconds,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SelfMessagesCompanion copyWith({
    Value<String>? id,
    Value<int>? position,
    Value<SelfMessageKind>? kind,
    Value<String>? body,
    Value<int?>? seconds,
    Value<int>? rowid,
  }) {
    return SelfMessagesCompanion(
      id: id ?? this.id,
      position: position ?? this.position,
      kind: kind ?? this.kind,
      body: body ?? this.body,
      seconds: seconds ?? this.seconds,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(
        $SelfMessagesTable.$converterkind.toSql(kind.value),
      );
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (seconds.present) {
      map['seconds'] = Variable<int>(seconds.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SelfMessagesCompanion(')
          ..write('id: $id, ')
          ..write('position: $position, ')
          ..write('kind: $kind, ')
          ..write('body: $body, ')
          ..write('seconds: $seconds, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class _$SelfMessageInsertable implements Insertable<SelfMessage> {
  SelfMessage _object;
  _$SelfMessageInsertable(this._object);
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return SelfMessagesCompanion(
      id: Value(_object.id),
      position: Value(_object.position),
      kind: Value(_object.kind),
      body: Value(_object.body),
      seconds: Value(_object.seconds),
    ).toColumns(false);
  }
}

extension SelfMessageToInsertable on SelfMessage {
  _$SelfMessageInsertable toInsertable() {
    return _$SelfMessageInsertable(this);
  }
}

class $MediaFilesTable extends MediaFiles
    with TableInfo<$MediaFilesTable, MediaFile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MediaFilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mimeMeta = const VerificationMeta('mime');
  @override
  late final GeneratedColumn<String> mime = GeneratedColumn<String>(
    'mime',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bytesMeta = const VerificationMeta('bytes');
  @override
  late final GeneratedColumn<Uint8List> bytes = GeneratedColumn<Uint8List>(
    'bytes',
    aliasedName,
    false,
    type: DriftSqlType.blob,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, mime, bytes];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'media_files';
  @override
  VerificationContext validateIntegrity(
    Insertable<MediaFile> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('mime')) {
      context.handle(
        _mimeMeta,
        mime.isAcceptableOrUnknown(data['mime']!, _mimeMeta),
      );
    } else if (isInserting) {
      context.missing(_mimeMeta);
    }
    if (data.containsKey('bytes')) {
      context.handle(
        _bytesMeta,
        bytes.isAcceptableOrUnknown(data['bytes']!, _bytesMeta),
      );
    } else if (isInserting) {
      context.missing(_bytesMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MediaFile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MediaFile(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      mime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mime'],
      )!,
      bytes: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}bytes'],
      )!,
    );
  }

  @override
  $MediaFilesTable createAlias(String alias) {
    return $MediaFilesTable(attachedDatabase, alias);
  }
}

class MediaFilesCompanion extends UpdateCompanion<MediaFile> {
  final Value<String> id;
  final Value<String> mime;
  final Value<Uint8List> bytes;
  final Value<int> rowid;
  const MediaFilesCompanion({
    this.id = const Value.absent(),
    this.mime = const Value.absent(),
    this.bytes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MediaFilesCompanion.insert({
    required String id,
    required String mime,
    required Uint8List bytes,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       mime = Value(mime),
       bytes = Value(bytes);
  static Insertable<MediaFile> custom({
    Expression<String>? id,
    Expression<String>? mime,
    Expression<Uint8List>? bytes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (mime != null) 'mime': mime,
      if (bytes != null) 'bytes': bytes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MediaFilesCompanion copyWith({
    Value<String>? id,
    Value<String>? mime,
    Value<Uint8List>? bytes,
    Value<int>? rowid,
  }) {
    return MediaFilesCompanion(
      id: id ?? this.id,
      mime: mime ?? this.mime,
      bytes: bytes ?? this.bytes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (mime.present) {
      map['mime'] = Variable<String>(mime.value);
    }
    if (bytes.present) {
      map['bytes'] = Variable<Uint8List>(bytes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MediaFilesCompanion(')
          ..write('id: $id, ')
          ..write('mime: $mime, ')
          ..write('bytes: $bytes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class _$MediaFileInsertable implements Insertable<MediaFile> {
  MediaFile _object;
  _$MediaFileInsertable(this._object);
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    return MediaFilesCompanion(
      id: Value(_object.id),
      mime: Value(_object.mime),
      bytes: Value(_object.bytes),
    ).toColumns(false);
  }
}

extension MediaFileToInsertable on MediaFile {
  _$MediaFileInsertable toInsertable() {
    return _$MediaFileInsertable(this);
  }
}

class $SettingsTable extends Settings with TableInfo<$SettingsTable, Setting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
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
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  Setting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Setting(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $SettingsTable createAlias(String alias) {
    return $SettingsTable(attachedDatabase, alias);
  }
}

class Setting extends DataClass implements Insertable<Setting> {
  final String key;
  final String value;
  const Setting({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  SettingsCompanion toCompanion(bool nullToAbsent) {
    return SettingsCompanion(key: Value(key), value: Value(value));
  }

  factory Setting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Setting(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  Setting copyWith({String? key, String? value}) =>
      Setting(key: key ?? this.key, value: value ?? this.value);
  Setting copyWithCompanion(SettingsCompanion data) {
    return Setting(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Setting(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Setting && other.key == this.key && other.value == this.value);
}

class SettingsCompanion extends UpdateCompanion<Setting> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const SettingsCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SettingsCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<Setting> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SettingsCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return SettingsCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SettingsCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $BreathingSessionsTable breathingSessions =
      $BreathingSessionsTable(this);
  late final $QuestionnaireResultsTable questionnaireResults =
      $QuestionnaireResultsTable(this);
  late final $ActivitiesTable activities = $ActivitiesTable(this);
  late final $ThoughtRecordsTable thoughtRecords = $ThoughtRecordsTable(this);
  late final $CrisisEntriesTable crisisEntries = $CrisisEntriesTable(this);
  late final $DayChecksTable dayChecks = $DayChecksTable(this);
  late final $SleepEntriesTable sleepEntries = $SleepEntriesTable(this);
  late final $ProblemRecordsTable problemRecords = $ProblemRecordsTable(this);
  late final $ExposureLaddersTable exposureLadders = $ExposureLaddersTable(
    this,
  );
  late final $ExposureAttemptsTable exposureAttempts = $ExposureAttemptsTable(
    this,
  );
  late final $CompassionNotesTable compassionNotes = $CompassionNotesTable(
    this,
  );
  late final $SelfMessagesTable selfMessages = $SelfMessagesTable(this);
  late final $MediaFilesTable mediaFiles = $MediaFilesTable(this);
  late final $SettingsTable settings = $SettingsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    breathingSessions,
    questionnaireResults,
    activities,
    thoughtRecords,
    crisisEntries,
    dayChecks,
    sleepEntries,
    problemRecords,
    exposureLadders,
    exposureAttempts,
    compassionNotes,
    selfMessages,
    mediaFiles,
    settings,
  ];
  @override
  DriftDatabaseOptions get options =>
      const DriftDatabaseOptions(storeDateTimeAsText: true);
}

typedef $$BreathingSessionsTableCreateCompanionBuilder =
    BreathingSessionsCompanion Function({
      required String id,
      required DateTime at,
      required String protocol,
      required int seconds,
      Value<int?> stressBefore,
      Value<int?> stressAfter,
      Value<int> rowid,
    });
typedef $$BreathingSessionsTableUpdateCompanionBuilder =
    BreathingSessionsCompanion Function({
      Value<String> id,
      Value<DateTime> at,
      Value<String> protocol,
      Value<int> seconds,
      Value<int?> stressBefore,
      Value<int?> stressAfter,
      Value<int> rowid,
    });

class $$BreathingSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $BreathingSessionsTable> {
  $$BreathingSessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get protocol => $composableBuilder(
    column: $table.protocol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seconds => $composableBuilder(
    column: $table.seconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get stressBefore => $composableBuilder(
    column: $table.stressBefore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get stressAfter => $composableBuilder(
    column: $table.stressAfter,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BreathingSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $BreathingSessionsTable> {
  $$BreathingSessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get protocol => $composableBuilder(
    column: $table.protocol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seconds => $composableBuilder(
    column: $table.seconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get stressBefore => $composableBuilder(
    column: $table.stressBefore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get stressAfter => $composableBuilder(
    column: $table.stressAfter,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BreathingSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BreathingSessionsTable> {
  $$BreathingSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);

  GeneratedColumn<String> get protocol =>
      $composableBuilder(column: $table.protocol, builder: (column) => column);

  GeneratedColumn<int> get seconds =>
      $composableBuilder(column: $table.seconds, builder: (column) => column);

  GeneratedColumn<int> get stressBefore => $composableBuilder(
    column: $table.stressBefore,
    builder: (column) => column,
  );

  GeneratedColumn<int> get stressAfter => $composableBuilder(
    column: $table.stressAfter,
    builder: (column) => column,
  );
}

class $$BreathingSessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BreathingSessionsTable,
          BreathingSession,
          $$BreathingSessionsTableFilterComposer,
          $$BreathingSessionsTableOrderingComposer,
          $$BreathingSessionsTableAnnotationComposer,
          $$BreathingSessionsTableCreateCompanionBuilder,
          $$BreathingSessionsTableUpdateCompanionBuilder,
          (
            BreathingSession,
            BaseReferences<
              _$AppDatabase,
              $BreathingSessionsTable,
              BreathingSession
            >,
          ),
          BreathingSession,
          PrefetchHooks Function()
        > {
  $$BreathingSessionsTableTableManager(
    _$AppDatabase db,
    $BreathingSessionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BreathingSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BreathingSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BreathingSessionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
                Value<String> protocol = const Value.absent(),
                Value<int> seconds = const Value.absent(),
                Value<int?> stressBefore = const Value.absent(),
                Value<int?> stressAfter = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BreathingSessionsCompanion(
                id: id,
                at: at,
                protocol: protocol,
                seconds: seconds,
                stressBefore: stressBefore,
                stressAfter: stressAfter,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime at,
                required String protocol,
                required int seconds,
                Value<int?> stressBefore = const Value.absent(),
                Value<int?> stressAfter = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BreathingSessionsCompanion.insert(
                id: id,
                at: at,
                protocol: protocol,
                seconds: seconds,
                stressBefore: stressBefore,
                stressAfter: stressAfter,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BreathingSessionsTable, BreathingSession>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $BreathingSessionsTable,
                    BreathingSession
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BreathingSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BreathingSessionsTable,
      BreathingSession,
      $$BreathingSessionsTableFilterComposer,
      $$BreathingSessionsTableOrderingComposer,
      $$BreathingSessionsTableAnnotationComposer,
      $$BreathingSessionsTableCreateCompanionBuilder,
      $$BreathingSessionsTableUpdateCompanionBuilder,
      (
        BreathingSession,
        BaseReferences<
          _$AppDatabase,
          $BreathingSessionsTable,
          BreathingSession
        >,
      ),
      BreathingSession,
      PrefetchHooks Function()
    >;
typedef $$QuestionnaireResultsTableCreateCompanionBuilder =
    QuestionnaireResultsCompanion Function({
      required String id,
      required DateTime at,
      required String questionnaire,
      required List<int> answers,
      Value<int> rowid,
    });
typedef $$QuestionnaireResultsTableUpdateCompanionBuilder =
    QuestionnaireResultsCompanion Function({
      Value<String> id,
      Value<DateTime> at,
      Value<String> questionnaire,
      Value<List<int>> answers,
      Value<int> rowid,
    });

class $$QuestionnaireResultsTableFilterComposer
    extends Composer<_$AppDatabase, $QuestionnaireResultsTable> {
  $$QuestionnaireResultsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get questionnaire => $composableBuilder(
    column: $table.questionnaire,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<int>, List<int>, String> get answers =>
      $composableBuilder(
        column: $table.answers,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );
}

class $$QuestionnaireResultsTableOrderingComposer
    extends Composer<_$AppDatabase, $QuestionnaireResultsTable> {
  $$QuestionnaireResultsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get questionnaire => $composableBuilder(
    column: $table.questionnaire,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get answers => $composableBuilder(
    column: $table.answers,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$QuestionnaireResultsTableAnnotationComposer
    extends Composer<_$AppDatabase, $QuestionnaireResultsTable> {
  $$QuestionnaireResultsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);

  GeneratedColumn<String> get questionnaire => $composableBuilder(
    column: $table.questionnaire,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<int>, String> get answers =>
      $composableBuilder(column: $table.answers, builder: (column) => column);
}

class $$QuestionnaireResultsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $QuestionnaireResultsTable,
          QuestionnaireResult,
          $$QuestionnaireResultsTableFilterComposer,
          $$QuestionnaireResultsTableOrderingComposer,
          $$QuestionnaireResultsTableAnnotationComposer,
          $$QuestionnaireResultsTableCreateCompanionBuilder,
          $$QuestionnaireResultsTableUpdateCompanionBuilder,
          (
            QuestionnaireResult,
            BaseReferences<
              _$AppDatabase,
              $QuestionnaireResultsTable,
              QuestionnaireResult
            >,
          ),
          QuestionnaireResult,
          PrefetchHooks Function()
        > {
  $$QuestionnaireResultsTableTableManager(
    _$AppDatabase db,
    $QuestionnaireResultsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$QuestionnaireResultsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$QuestionnaireResultsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$QuestionnaireResultsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
                Value<String> questionnaire = const Value.absent(),
                Value<List<int>> answers = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => QuestionnaireResultsCompanion(
                id: id,
                at: at,
                questionnaire: questionnaire,
                answers: answers,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime at,
                required String questionnaire,
                required List<int> answers,
                Value<int> rowid = const Value.absent(),
              }) => QuestionnaireResultsCompanion.insert(
                id: id,
                at: at,
                questionnaire: questionnaire,
                answers: answers,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$QuestionnaireResultsTable, QuestionnaireResult>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $QuestionnaireResultsTable,
                    QuestionnaireResult
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$QuestionnaireResultsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $QuestionnaireResultsTable,
      QuestionnaireResult,
      $$QuestionnaireResultsTableFilterComposer,
      $$QuestionnaireResultsTableOrderingComposer,
      $$QuestionnaireResultsTableAnnotationComposer,
      $$QuestionnaireResultsTableCreateCompanionBuilder,
      $$QuestionnaireResultsTableUpdateCompanionBuilder,
      (
        QuestionnaireResult,
        BaseReferences<
          _$AppDatabase,
          $QuestionnaireResultsTable,
          QuestionnaireResult
        >,
      ),
      QuestionnaireResult,
      PrefetchHooks Function()
    >;
typedef $$ActivitiesTableCreateCompanionBuilder = ActivitiesCompanion Function({
  required String id,
  required String title,
  required DateTime plannedFor,
  Value<DateTime?> doneAt,
  Value<int?> pleasure,
  Value<int?> mastery,
  Value<int> rowid,
});
typedef $$ActivitiesTableUpdateCompanionBuilder = ActivitiesCompanion Function({
  Value<String> id,
  Value<String> title,
  Value<DateTime> plannedFor,
  Value<DateTime?> doneAt,
  Value<int?> pleasure,
  Value<int?> mastery,
  Value<int> rowid,
});

class $$ActivitiesTableFilterComposer
    extends Composer<_$AppDatabase, $ActivitiesTable> {
  $$ActivitiesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get plannedFor => $composableBuilder(
    column: $table.plannedFor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get doneAt => $composableBuilder(
    column: $table.doneAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pleasure => $composableBuilder(
    column: $table.pleasure,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get mastery => $composableBuilder(
    column: $table.mastery,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ActivitiesTableOrderingComposer
    extends Composer<_$AppDatabase, $ActivitiesTable> {
  $$ActivitiesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get plannedFor => $composableBuilder(
    column: $table.plannedFor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get doneAt => $composableBuilder(
    column: $table.doneAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pleasure => $composableBuilder(
    column: $table.pleasure,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get mastery => $composableBuilder(
    column: $table.mastery,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ActivitiesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ActivitiesTable> {
  $$ActivitiesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<DateTime> get plannedFor => $composableBuilder(
    column: $table.plannedFor,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get doneAt =>
      $composableBuilder(column: $table.doneAt, builder: (column) => column);

  GeneratedColumn<int> get pleasure =>
      $composableBuilder(column: $table.pleasure, builder: (column) => column);

  GeneratedColumn<int> get mastery =>
      $composableBuilder(column: $table.mastery, builder: (column) => column);
}

class $$ActivitiesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ActivitiesTable,
          Activity,
          $$ActivitiesTableFilterComposer,
          $$ActivitiesTableOrderingComposer,
          $$ActivitiesTableAnnotationComposer,
          $$ActivitiesTableCreateCompanionBuilder,
          $$ActivitiesTableUpdateCompanionBuilder,
          (Activity, BaseReferences<_$AppDatabase, $ActivitiesTable, Activity>),
          Activity,
          PrefetchHooks Function()
        > {
  $$ActivitiesTableTableManager(_$AppDatabase db, $ActivitiesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ActivitiesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ActivitiesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ActivitiesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<DateTime> plannedFor = const Value.absent(),
                Value<DateTime?> doneAt = const Value.absent(),
                Value<int?> pleasure = const Value.absent(),
                Value<int?> mastery = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ActivitiesCompanion(
                id: id,
                title: title,
                plannedFor: plannedFor,
                doneAt: doneAt,
                pleasure: pleasure,
                mastery: mastery,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                required DateTime plannedFor,
                Value<DateTime?> doneAt = const Value.absent(),
                Value<int?> pleasure = const Value.absent(),
                Value<int?> mastery = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ActivitiesCompanion.insert(
                id: id,
                title: title,
                plannedFor: plannedFor,
                doneAt: doneAt,
                pleasure: pleasure,
                mastery: mastery,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ActivitiesTable, Activity>(table),
                  BaseReferences<_$AppDatabase, $ActivitiesTable, Activity>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ActivitiesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ActivitiesTable,
      Activity,
      $$ActivitiesTableFilterComposer,
      $$ActivitiesTableOrderingComposer,
      $$ActivitiesTableAnnotationComposer,
      $$ActivitiesTableCreateCompanionBuilder,
      $$ActivitiesTableUpdateCompanionBuilder,
      (Activity, BaseReferences<_$AppDatabase, $ActivitiesTable, Activity>),
      Activity,
      PrefetchHooks Function()
    >;
typedef $$ThoughtRecordsTableCreateCompanionBuilder =
    ThoughtRecordsCompanion Function({
      required String id,
      required DateTime at,
      required String situation,
      required String emotion,
      Value<int?> intensityBefore,
      required String automaticThought,
      required String evidenceFor,
      required String evidenceAgainst,
      required String balancedThought,
      Value<int?> intensityAfter,
      Value<int> rowid,
    });
typedef $$ThoughtRecordsTableUpdateCompanionBuilder =
    ThoughtRecordsCompanion Function({
      Value<String> id,
      Value<DateTime> at,
      Value<String> situation,
      Value<String> emotion,
      Value<int?> intensityBefore,
      Value<String> automaticThought,
      Value<String> evidenceFor,
      Value<String> evidenceAgainst,
      Value<String> balancedThought,
      Value<int?> intensityAfter,
      Value<int> rowid,
    });

class $$ThoughtRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $ThoughtRecordsTable> {
  $$ThoughtRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get situation => $composableBuilder(
    column: $table.situation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get emotion => $composableBuilder(
    column: $table.emotion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intensityBefore => $composableBuilder(
    column: $table.intensityBefore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get automaticThought => $composableBuilder(
    column: $table.automaticThought,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get evidenceFor => $composableBuilder(
    column: $table.evidenceFor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get evidenceAgainst => $composableBuilder(
    column: $table.evidenceAgainst,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get balancedThought => $composableBuilder(
    column: $table.balancedThought,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intensityAfter => $composableBuilder(
    column: $table.intensityAfter,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ThoughtRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $ThoughtRecordsTable> {
  $$ThoughtRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get situation => $composableBuilder(
    column: $table.situation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get emotion => $composableBuilder(
    column: $table.emotion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intensityBefore => $composableBuilder(
    column: $table.intensityBefore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get automaticThought => $composableBuilder(
    column: $table.automaticThought,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get evidenceFor => $composableBuilder(
    column: $table.evidenceFor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get evidenceAgainst => $composableBuilder(
    column: $table.evidenceAgainst,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get balancedThought => $composableBuilder(
    column: $table.balancedThought,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intensityAfter => $composableBuilder(
    column: $table.intensityAfter,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ThoughtRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ThoughtRecordsTable> {
  $$ThoughtRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);

  GeneratedColumn<String> get situation =>
      $composableBuilder(column: $table.situation, builder: (column) => column);

  GeneratedColumn<String> get emotion =>
      $composableBuilder(column: $table.emotion, builder: (column) => column);

  GeneratedColumn<int> get intensityBefore => $composableBuilder(
    column: $table.intensityBefore,
    builder: (column) => column,
  );

  GeneratedColumn<String> get automaticThought => $composableBuilder(
    column: $table.automaticThought,
    builder: (column) => column,
  );

  GeneratedColumn<String> get evidenceFor => $composableBuilder(
    column: $table.evidenceFor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get evidenceAgainst => $composableBuilder(
    column: $table.evidenceAgainst,
    builder: (column) => column,
  );

  GeneratedColumn<String> get balancedThought => $composableBuilder(
    column: $table.balancedThought,
    builder: (column) => column,
  );

  GeneratedColumn<int> get intensityAfter => $composableBuilder(
    column: $table.intensityAfter,
    builder: (column) => column,
  );
}

class $$ThoughtRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ThoughtRecordsTable,
          ThoughtRecord,
          $$ThoughtRecordsTableFilterComposer,
          $$ThoughtRecordsTableOrderingComposer,
          $$ThoughtRecordsTableAnnotationComposer,
          $$ThoughtRecordsTableCreateCompanionBuilder,
          $$ThoughtRecordsTableUpdateCompanionBuilder,
          (
            ThoughtRecord,
            BaseReferences<_$AppDatabase, $ThoughtRecordsTable, ThoughtRecord>,
          ),
          ThoughtRecord,
          PrefetchHooks Function()
        > {
  $$ThoughtRecordsTableTableManager(
    _$AppDatabase db,
    $ThoughtRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ThoughtRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ThoughtRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ThoughtRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
                Value<String> situation = const Value.absent(),
                Value<String> emotion = const Value.absent(),
                Value<int?> intensityBefore = const Value.absent(),
                Value<String> automaticThought = const Value.absent(),
                Value<String> evidenceFor = const Value.absent(),
                Value<String> evidenceAgainst = const Value.absent(),
                Value<String> balancedThought = const Value.absent(),
                Value<int?> intensityAfter = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ThoughtRecordsCompanion(
                id: id,
                at: at,
                situation: situation,
                emotion: emotion,
                intensityBefore: intensityBefore,
                automaticThought: automaticThought,
                evidenceFor: evidenceFor,
                evidenceAgainst: evidenceAgainst,
                balancedThought: balancedThought,
                intensityAfter: intensityAfter,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime at,
                required String situation,
                required String emotion,
                Value<int?> intensityBefore = const Value.absent(),
                required String automaticThought,
                required String evidenceFor,
                required String evidenceAgainst,
                required String balancedThought,
                Value<int?> intensityAfter = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ThoughtRecordsCompanion.insert(
                id: id,
                at: at,
                situation: situation,
                emotion: emotion,
                intensityBefore: intensityBefore,
                automaticThought: automaticThought,
                evidenceFor: evidenceFor,
                evidenceAgainst: evidenceAgainst,
                balancedThought: balancedThought,
                intensityAfter: intensityAfter,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ThoughtRecordsTable, ThoughtRecord>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ThoughtRecordsTable,
                    ThoughtRecord
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ThoughtRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ThoughtRecordsTable,
      ThoughtRecord,
      $$ThoughtRecordsTableFilterComposer,
      $$ThoughtRecordsTableOrderingComposer,
      $$ThoughtRecordsTableAnnotationComposer,
      $$ThoughtRecordsTableCreateCompanionBuilder,
      $$ThoughtRecordsTableUpdateCompanionBuilder,
      (
        ThoughtRecord,
        BaseReferences<_$AppDatabase, $ThoughtRecordsTable, ThoughtRecord>,
      ),
      ThoughtRecord,
      PrefetchHooks Function()
    >;
typedef $$CrisisEntriesTableCreateCompanionBuilder =
    CrisisEntriesCompanion Function({
      required String id,
      required DateTime at,
      required CrisisKind kind,
      required List<String> triggers,
      Value<int?> sensoryLoad,
      Value<int?> fatigue,
      required String situation,
      required String warningSigns,
      required String helped,
      required String madeWorse,
      required List<String> emotions,
      required List<String> bodySignals,
      Value<int> rowid,
    });
typedef $$CrisisEntriesTableUpdateCompanionBuilder =
    CrisisEntriesCompanion Function({
      Value<String> id,
      Value<DateTime> at,
      Value<CrisisKind> kind,
      Value<List<String>> triggers,
      Value<int?> sensoryLoad,
      Value<int?> fatigue,
      Value<String> situation,
      Value<String> warningSigns,
      Value<String> helped,
      Value<String> madeWorse,
      Value<List<String>> emotions,
      Value<List<String>> bodySignals,
      Value<int> rowid,
    });

class $$CrisisEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $CrisisEntriesTable> {
  $$CrisisEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<CrisisKind, CrisisKind, String> get kind =>
      $composableBuilder(
        column: $table.kind,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get triggers => $composableBuilder(
    column: $table.triggers,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get sensoryLoad => $composableBuilder(
    column: $table.sensoryLoad,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fatigue => $composableBuilder(
    column: $table.fatigue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get situation => $composableBuilder(
    column: $table.situation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get warningSigns => $composableBuilder(
    column: $table.warningSigns,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get helped => $composableBuilder(
    column: $table.helped,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get madeWorse => $composableBuilder(
    column: $table.madeWorse,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get emotions => $composableBuilder(
    column: $table.emotions,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String>
  get bodySignals => $composableBuilder(
    column: $table.bodySignals,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );
}

class $$CrisisEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $CrisisEntriesTable> {
  $$CrisisEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get triggers => $composableBuilder(
    column: $table.triggers,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sensoryLoad => $composableBuilder(
    column: $table.sensoryLoad,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fatigue => $composableBuilder(
    column: $table.fatigue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get situation => $composableBuilder(
    column: $table.situation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get warningSigns => $composableBuilder(
    column: $table.warningSigns,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get helped => $composableBuilder(
    column: $table.helped,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get madeWorse => $composableBuilder(
    column: $table.madeWorse,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get emotions => $composableBuilder(
    column: $table.emotions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bodySignals => $composableBuilder(
    column: $table.bodySignals,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CrisisEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CrisisEntriesTable> {
  $$CrisisEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);

  GeneratedColumnWithTypeConverter<CrisisKind, String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>, String> get triggers =>
      $composableBuilder(column: $table.triggers, builder: (column) => column);

  GeneratedColumn<int> get sensoryLoad => $composableBuilder(
    column: $table.sensoryLoad,
    builder: (column) => column,
  );

  GeneratedColumn<int> get fatigue =>
      $composableBuilder(column: $table.fatigue, builder: (column) => column);

  GeneratedColumn<String> get situation =>
      $composableBuilder(column: $table.situation, builder: (column) => column);

  GeneratedColumn<String> get warningSigns => $composableBuilder(
    column: $table.warningSigns,
    builder: (column) => column,
  );

  GeneratedColumn<String> get helped =>
      $composableBuilder(column: $table.helped, builder: (column) => column);

  GeneratedColumn<String> get madeWorse =>
      $composableBuilder(column: $table.madeWorse, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>, String> get emotions =>
      $composableBuilder(column: $table.emotions, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>, String> get bodySignals =>
      $composableBuilder(
        column: $table.bodySignals,
        builder: (column) => column,
      );
}

class $$CrisisEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CrisisEntriesTable,
          CrisisEntry,
          $$CrisisEntriesTableFilterComposer,
          $$CrisisEntriesTableOrderingComposer,
          $$CrisisEntriesTableAnnotationComposer,
          $$CrisisEntriesTableCreateCompanionBuilder,
          $$CrisisEntriesTableUpdateCompanionBuilder,
          (
            CrisisEntry,
            BaseReferences<_$AppDatabase, $CrisisEntriesTable, CrisisEntry>,
          ),
          CrisisEntry,
          PrefetchHooks Function()
        > {
  $$CrisisEntriesTableTableManager(_$AppDatabase db, $CrisisEntriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CrisisEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CrisisEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CrisisEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
                Value<CrisisKind> kind = const Value.absent(),
                Value<List<String>> triggers = const Value.absent(),
                Value<int?> sensoryLoad = const Value.absent(),
                Value<int?> fatigue = const Value.absent(),
                Value<String> situation = const Value.absent(),
                Value<String> warningSigns = const Value.absent(),
                Value<String> helped = const Value.absent(),
                Value<String> madeWorse = const Value.absent(),
                Value<List<String>> emotions = const Value.absent(),
                Value<List<String>> bodySignals = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CrisisEntriesCompanion(
                id: id,
                at: at,
                kind: kind,
                triggers: triggers,
                sensoryLoad: sensoryLoad,
                fatigue: fatigue,
                situation: situation,
                warningSigns: warningSigns,
                helped: helped,
                madeWorse: madeWorse,
                emotions: emotions,
                bodySignals: bodySignals,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime at,
                required CrisisKind kind,
                required List<String> triggers,
                Value<int?> sensoryLoad = const Value.absent(),
                Value<int?> fatigue = const Value.absent(),
                required String situation,
                required String warningSigns,
                required String helped,
                required String madeWorse,
                required List<String> emotions,
                required List<String> bodySignals,
                Value<int> rowid = const Value.absent(),
              }) => CrisisEntriesCompanion.insert(
                id: id,
                at: at,
                kind: kind,
                triggers: triggers,
                sensoryLoad: sensoryLoad,
                fatigue: fatigue,
                situation: situation,
                warningSigns: warningSigns,
                helped: helped,
                madeWorse: madeWorse,
                emotions: emotions,
                bodySignals: bodySignals,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CrisisEntriesTable, CrisisEntry>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $CrisisEntriesTable,
                    CrisisEntry
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CrisisEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CrisisEntriesTable,
      CrisisEntry,
      $$CrisisEntriesTableFilterComposer,
      $$CrisisEntriesTableOrderingComposer,
      $$CrisisEntriesTableAnnotationComposer,
      $$CrisisEntriesTableCreateCompanionBuilder,
      $$CrisisEntriesTableUpdateCompanionBuilder,
      (
        CrisisEntry,
        BaseReferences<_$AppDatabase, $CrisisEntriesTable, CrisisEntry>,
      ),
      CrisisEntry,
      PrefetchHooks Function()
    >;
typedef $$DayChecksTableCreateCompanionBuilder = DayChecksCompanion Function({
  required String id,
  required DayMood mood,
  Value<int> rowid,
});
typedef $$DayChecksTableUpdateCompanionBuilder = DayChecksCompanion Function({
  Value<String> id,
  Value<DayMood> mood,
  Value<int> rowid,
});

class $$DayChecksTableFilterComposer
    extends Composer<_$AppDatabase, $DayChecksTable> {
  $$DayChecksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DayMood, DayMood, String> get mood =>
      $composableBuilder(
        column: $table.mood,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );
}

class $$DayChecksTableOrderingComposer
    extends Composer<_$AppDatabase, $DayChecksTable> {
  $$DayChecksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mood => $composableBuilder(
    column: $table.mood,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DayChecksTableAnnotationComposer
    extends Composer<_$AppDatabase, $DayChecksTable> {
  $$DayChecksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DayMood, String> get mood =>
      $composableBuilder(column: $table.mood, builder: (column) => column);
}

class $$DayChecksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DayChecksTable,
          DayCheck,
          $$DayChecksTableFilterComposer,
          $$DayChecksTableOrderingComposer,
          $$DayChecksTableAnnotationComposer,
          $$DayChecksTableCreateCompanionBuilder,
          $$DayChecksTableUpdateCompanionBuilder,
          (DayCheck, BaseReferences<_$AppDatabase, $DayChecksTable, DayCheck>),
          DayCheck,
          PrefetchHooks Function()
        > {
  $$DayChecksTableTableManager(_$AppDatabase db, $DayChecksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DayChecksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DayChecksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DayChecksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<DayMood> mood = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => DayChecksCompanion(id: id, mood: mood, rowid: rowid),
          createCompanionCallback: ({
            required String id,
            required DayMood mood,
            Value<int> rowid = const Value.absent(),
          }) => DayChecksCompanion.insert(id: id, mood: mood, rowid: rowid),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DayChecksTable, DayCheck>(table),
                  BaseReferences<_$AppDatabase, $DayChecksTable, DayCheck>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DayChecksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DayChecksTable,
      DayCheck,
      $$DayChecksTableFilterComposer,
      $$DayChecksTableOrderingComposer,
      $$DayChecksTableAnnotationComposer,
      $$DayChecksTableCreateCompanionBuilder,
      $$DayChecksTableUpdateCompanionBuilder,
      (DayCheck, BaseReferences<_$AppDatabase, $DayChecksTable, DayCheck>),
      DayCheck,
      PrefetchHooks Function()
    >;
typedef $$SleepEntriesTableCreateCompanionBuilder =
    SleepEntriesCompanion Function({
      required String id,
      required int bedTime,
      required int wakeTime,
      required int latency,
      required int awakenings,
      required int quality,
      Value<int> rowid,
    });
typedef $$SleepEntriesTableUpdateCompanionBuilder =
    SleepEntriesCompanion Function({
      Value<String> id,
      Value<int> bedTime,
      Value<int> wakeTime,
      Value<int> latency,
      Value<int> awakenings,
      Value<int> quality,
      Value<int> rowid,
    });

class $$SleepEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $SleepEntriesTable> {
  $$SleepEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get bedTime => $composableBuilder(
    column: $table.bedTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get wakeTime => $composableBuilder(
    column: $table.wakeTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get latency => $composableBuilder(
    column: $table.latency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get awakenings => $composableBuilder(
    column: $table.awakenings,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SleepEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $SleepEntriesTable> {
  $$SleepEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get bedTime => $composableBuilder(
    column: $table.bedTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get wakeTime => $composableBuilder(
    column: $table.wakeTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get latency => $composableBuilder(
    column: $table.latency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get awakenings => $composableBuilder(
    column: $table.awakenings,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SleepEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SleepEntriesTable> {
  $$SleepEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get bedTime =>
      $composableBuilder(column: $table.bedTime, builder: (column) => column);

  GeneratedColumn<int> get wakeTime =>
      $composableBuilder(column: $table.wakeTime, builder: (column) => column);

  GeneratedColumn<int> get latency =>
      $composableBuilder(column: $table.latency, builder: (column) => column);

  GeneratedColumn<int> get awakenings => $composableBuilder(
    column: $table.awakenings,
    builder: (column) => column,
  );

  GeneratedColumn<int> get quality =>
      $composableBuilder(column: $table.quality, builder: (column) => column);
}

class $$SleepEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SleepEntriesTable,
          SleepEntry,
          $$SleepEntriesTableFilterComposer,
          $$SleepEntriesTableOrderingComposer,
          $$SleepEntriesTableAnnotationComposer,
          $$SleepEntriesTableCreateCompanionBuilder,
          $$SleepEntriesTableUpdateCompanionBuilder,
          (
            SleepEntry,
            BaseReferences<_$AppDatabase, $SleepEntriesTable, SleepEntry>,
          ),
          SleepEntry,
          PrefetchHooks Function()
        > {
  $$SleepEntriesTableTableManager(_$AppDatabase db, $SleepEntriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SleepEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SleepEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SleepEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> bedTime = const Value.absent(),
                Value<int> wakeTime = const Value.absent(),
                Value<int> latency = const Value.absent(),
                Value<int> awakenings = const Value.absent(),
                Value<int> quality = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SleepEntriesCompanion(
                id: id,
                bedTime: bedTime,
                wakeTime: wakeTime,
                latency: latency,
                awakenings: awakenings,
                quality: quality,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int bedTime,
                required int wakeTime,
                required int latency,
                required int awakenings,
                required int quality,
                Value<int> rowid = const Value.absent(),
              }) => SleepEntriesCompanion.insert(
                id: id,
                bedTime: bedTime,
                wakeTime: wakeTime,
                latency: latency,
                awakenings: awakenings,
                quality: quality,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SleepEntriesTable, SleepEntry>(table),
                  BaseReferences<_$AppDatabase, $SleepEntriesTable, SleepEntry>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SleepEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SleepEntriesTable,
      SleepEntry,
      $$SleepEntriesTableFilterComposer,
      $$SleepEntriesTableOrderingComposer,
      $$SleepEntriesTableAnnotationComposer,
      $$SleepEntriesTableCreateCompanionBuilder,
      $$SleepEntriesTableUpdateCompanionBuilder,
      (
        SleepEntry,
        BaseReferences<_$AppDatabase, $SleepEntriesTable, SleepEntry>,
      ),
      SleepEntry,
      PrefetchHooks Function()
    >;
typedef $$ProblemRecordsTableCreateCompanionBuilder =
    ProblemRecordsCompanion Function({
      required String id,
      required DateTime at,
      required String problem,
      required String goal,
      required List<ProblemOption> options,
      Value<int?> chosen,
      required String plan,
      required String outcome,
      Value<int?> solved,
      Value<int> rowid,
    });
typedef $$ProblemRecordsTableUpdateCompanionBuilder =
    ProblemRecordsCompanion Function({
      Value<String> id,
      Value<DateTime> at,
      Value<String> problem,
      Value<String> goal,
      Value<List<ProblemOption>> options,
      Value<int?> chosen,
      Value<String> plan,
      Value<String> outcome,
      Value<int?> solved,
      Value<int> rowid,
    });

class $$ProblemRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $ProblemRecordsTable> {
  $$ProblemRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get problem => $composableBuilder(
    column: $table.problem,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get goal => $composableBuilder(
    column: $table.goal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<
    List<ProblemOption>,
    List<ProblemOption>,
    String
  >
  get options => $composableBuilder(
    column: $table.options,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get chosen => $composableBuilder(
    column: $table.chosen,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get plan => $composableBuilder(
    column: $table.plan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outcome => $composableBuilder(
    column: $table.outcome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get solved => $composableBuilder(
    column: $table.solved,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ProblemRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $ProblemRecordsTable> {
  $$ProblemRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get problem => $composableBuilder(
    column: $table.problem,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get goal => $composableBuilder(
    column: $table.goal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get options => $composableBuilder(
    column: $table.options,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get chosen => $composableBuilder(
    column: $table.chosen,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get plan => $composableBuilder(
    column: $table.plan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outcome => $composableBuilder(
    column: $table.outcome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get solved => $composableBuilder(
    column: $table.solved,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProblemRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProblemRecordsTable> {
  $$ProblemRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);

  GeneratedColumn<String> get problem =>
      $composableBuilder(column: $table.problem, builder: (column) => column);

  GeneratedColumn<String> get goal =>
      $composableBuilder(column: $table.goal, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<ProblemOption>, String> get options =>
      $composableBuilder(column: $table.options, builder: (column) => column);

  GeneratedColumn<int> get chosen =>
      $composableBuilder(column: $table.chosen, builder: (column) => column);

  GeneratedColumn<String> get plan =>
      $composableBuilder(column: $table.plan, builder: (column) => column);

  GeneratedColumn<String> get outcome =>
      $composableBuilder(column: $table.outcome, builder: (column) => column);

  GeneratedColumn<int> get solved =>
      $composableBuilder(column: $table.solved, builder: (column) => column);
}

class $$ProblemRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProblemRecordsTable,
          ProblemRecord,
          $$ProblemRecordsTableFilterComposer,
          $$ProblemRecordsTableOrderingComposer,
          $$ProblemRecordsTableAnnotationComposer,
          $$ProblemRecordsTableCreateCompanionBuilder,
          $$ProblemRecordsTableUpdateCompanionBuilder,
          (
            ProblemRecord,
            BaseReferences<_$AppDatabase, $ProblemRecordsTable, ProblemRecord>,
          ),
          ProblemRecord,
          PrefetchHooks Function()
        > {
  $$ProblemRecordsTableTableManager(
    _$AppDatabase db,
    $ProblemRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProblemRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProblemRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProblemRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
                Value<String> problem = const Value.absent(),
                Value<String> goal = const Value.absent(),
                Value<List<ProblemOption>> options = const Value.absent(),
                Value<int?> chosen = const Value.absent(),
                Value<String> plan = const Value.absent(),
                Value<String> outcome = const Value.absent(),
                Value<int?> solved = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProblemRecordsCompanion(
                id: id,
                at: at,
                problem: problem,
                goal: goal,
                options: options,
                chosen: chosen,
                plan: plan,
                outcome: outcome,
                solved: solved,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime at,
                required String problem,
                required String goal,
                required List<ProblemOption> options,
                Value<int?> chosen = const Value.absent(),
                required String plan,
                required String outcome,
                Value<int?> solved = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProblemRecordsCompanion.insert(
                id: id,
                at: at,
                problem: problem,
                goal: goal,
                options: options,
                chosen: chosen,
                plan: plan,
                outcome: outcome,
                solved: solved,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProblemRecordsTable, ProblemRecord>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ProblemRecordsTable,
                    ProblemRecord
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ProblemRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProblemRecordsTable,
      ProblemRecord,
      $$ProblemRecordsTableFilterComposer,
      $$ProblemRecordsTableOrderingComposer,
      $$ProblemRecordsTableAnnotationComposer,
      $$ProblemRecordsTableCreateCompanionBuilder,
      $$ProblemRecordsTableUpdateCompanionBuilder,
      (
        ProblemRecord,
        BaseReferences<_$AppDatabase, $ProblemRecordsTable, ProblemRecord>,
      ),
      ProblemRecord,
      PrefetchHooks Function()
    >;
typedef $$ExposureLaddersTableCreateCompanionBuilder =
    ExposureLaddersCompanion Function({
      required String id,
      required DateTime at,
      required String fear,
      required String goal,
      required List<ExposureStep> steps,
      Value<int> rowid,
    });
typedef $$ExposureLaddersTableUpdateCompanionBuilder =
    ExposureLaddersCompanion Function({
      Value<String> id,
      Value<DateTime> at,
      Value<String> fear,
      Value<String> goal,
      Value<List<ExposureStep>> steps,
      Value<int> rowid,
    });

class $$ExposureLaddersTableFilterComposer
    extends Composer<_$AppDatabase, $ExposureLaddersTable> {
  $$ExposureLaddersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fear => $composableBuilder(
    column: $table.fear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get goal => $composableBuilder(
    column: $table.goal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<ExposureStep>, List<ExposureStep>, String>
  get steps => $composableBuilder(
    column: $table.steps,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );
}

class $$ExposureLaddersTableOrderingComposer
    extends Composer<_$AppDatabase, $ExposureLaddersTable> {
  $$ExposureLaddersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fear => $composableBuilder(
    column: $table.fear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get goal => $composableBuilder(
    column: $table.goal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get steps => $composableBuilder(
    column: $table.steps,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ExposureLaddersTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExposureLaddersTable> {
  $$ExposureLaddersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);

  GeneratedColumn<String> get fear =>
      $composableBuilder(column: $table.fear, builder: (column) => column);

  GeneratedColumn<String> get goal =>
      $composableBuilder(column: $table.goal, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<ExposureStep>, String> get steps =>
      $composableBuilder(column: $table.steps, builder: (column) => column);
}

class $$ExposureLaddersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExposureLaddersTable,
          ExposureLadder,
          $$ExposureLaddersTableFilterComposer,
          $$ExposureLaddersTableOrderingComposer,
          $$ExposureLaddersTableAnnotationComposer,
          $$ExposureLaddersTableCreateCompanionBuilder,
          $$ExposureLaddersTableUpdateCompanionBuilder,
          (
            ExposureLadder,
            BaseReferences<
              _$AppDatabase,
              $ExposureLaddersTable,
              ExposureLadder
            >,
          ),
          ExposureLadder,
          PrefetchHooks Function()
        > {
  $$ExposureLaddersTableTableManager(
    _$AppDatabase db,
    $ExposureLaddersTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExposureLaddersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExposureLaddersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExposureLaddersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
                Value<String> fear = const Value.absent(),
                Value<String> goal = const Value.absent(),
                Value<List<ExposureStep>> steps = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExposureLaddersCompanion(
                id: id,
                at: at,
                fear: fear,
                goal: goal,
                steps: steps,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime at,
                required String fear,
                required String goal,
                required List<ExposureStep> steps,
                Value<int> rowid = const Value.absent(),
              }) => ExposureLaddersCompanion.insert(
                id: id,
                at: at,
                fear: fear,
                goal: goal,
                steps: steps,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ExposureLaddersTable, ExposureLadder>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ExposureLaddersTable,
                    ExposureLadder
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ExposureLaddersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExposureLaddersTable,
      ExposureLadder,
      $$ExposureLaddersTableFilterComposer,
      $$ExposureLaddersTableOrderingComposer,
      $$ExposureLaddersTableAnnotationComposer,
      $$ExposureLaddersTableCreateCompanionBuilder,
      $$ExposureLaddersTableUpdateCompanionBuilder,
      (
        ExposureLadder,
        BaseReferences<_$AppDatabase, $ExposureLaddersTable, ExposureLadder>,
      ),
      ExposureLadder,
      PrefetchHooks Function()
    >;
typedef $$ExposureAttemptsTableCreateCompanionBuilder =
    ExposureAttemptsCompanion Function({
      required String id,
      required String ladder,
      required String step,
      required DateTime at,
      required String expectation,
      Value<int?> fearBefore,
      Value<int?> fearPeak,
      Value<int?> fearAfter,
      required String outcome,
      Value<int> rowid,
    });
typedef $$ExposureAttemptsTableUpdateCompanionBuilder =
    ExposureAttemptsCompanion Function({
      Value<String> id,
      Value<String> ladder,
      Value<String> step,
      Value<DateTime> at,
      Value<String> expectation,
      Value<int?> fearBefore,
      Value<int?> fearPeak,
      Value<int?> fearAfter,
      Value<String> outcome,
      Value<int> rowid,
    });

class $$ExposureAttemptsTableFilterComposer
    extends Composer<_$AppDatabase, $ExposureAttemptsTable> {
  $$ExposureAttemptsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ladder => $composableBuilder(
    column: $table.ladder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get step => $composableBuilder(
    column: $table.step,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get expectation => $composableBuilder(
    column: $table.expectation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fearBefore => $composableBuilder(
    column: $table.fearBefore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fearPeak => $composableBuilder(
    column: $table.fearPeak,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fearAfter => $composableBuilder(
    column: $table.fearAfter,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outcome => $composableBuilder(
    column: $table.outcome,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ExposureAttemptsTableOrderingComposer
    extends Composer<_$AppDatabase, $ExposureAttemptsTable> {
  $$ExposureAttemptsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ladder => $composableBuilder(
    column: $table.ladder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get step => $composableBuilder(
    column: $table.step,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get expectation => $composableBuilder(
    column: $table.expectation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fearBefore => $composableBuilder(
    column: $table.fearBefore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fearPeak => $composableBuilder(
    column: $table.fearPeak,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fearAfter => $composableBuilder(
    column: $table.fearAfter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outcome => $composableBuilder(
    column: $table.outcome,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ExposureAttemptsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExposureAttemptsTable> {
  $$ExposureAttemptsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get ladder =>
      $composableBuilder(column: $table.ladder, builder: (column) => column);

  GeneratedColumn<String> get step =>
      $composableBuilder(column: $table.step, builder: (column) => column);

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);

  GeneratedColumn<String> get expectation => $composableBuilder(
    column: $table.expectation,
    builder: (column) => column,
  );

  GeneratedColumn<int> get fearBefore => $composableBuilder(
    column: $table.fearBefore,
    builder: (column) => column,
  );

  GeneratedColumn<int> get fearPeak =>
      $composableBuilder(column: $table.fearPeak, builder: (column) => column);

  GeneratedColumn<int> get fearAfter =>
      $composableBuilder(column: $table.fearAfter, builder: (column) => column);

  GeneratedColumn<String> get outcome =>
      $composableBuilder(column: $table.outcome, builder: (column) => column);
}

class $$ExposureAttemptsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExposureAttemptsTable,
          ExposureAttempt,
          $$ExposureAttemptsTableFilterComposer,
          $$ExposureAttemptsTableOrderingComposer,
          $$ExposureAttemptsTableAnnotationComposer,
          $$ExposureAttemptsTableCreateCompanionBuilder,
          $$ExposureAttemptsTableUpdateCompanionBuilder,
          (
            ExposureAttempt,
            BaseReferences<
              _$AppDatabase,
              $ExposureAttemptsTable,
              ExposureAttempt
            >,
          ),
          ExposureAttempt,
          PrefetchHooks Function()
        > {
  $$ExposureAttemptsTableTableManager(
    _$AppDatabase db,
    $ExposureAttemptsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExposureAttemptsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExposureAttemptsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExposureAttemptsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> ladder = const Value.absent(),
                Value<String> step = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
                Value<String> expectation = const Value.absent(),
                Value<int?> fearBefore = const Value.absent(),
                Value<int?> fearPeak = const Value.absent(),
                Value<int?> fearAfter = const Value.absent(),
                Value<String> outcome = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExposureAttemptsCompanion(
                id: id,
                ladder: ladder,
                step: step,
                at: at,
                expectation: expectation,
                fearBefore: fearBefore,
                fearPeak: fearPeak,
                fearAfter: fearAfter,
                outcome: outcome,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String ladder,
                required String step,
                required DateTime at,
                required String expectation,
                Value<int?> fearBefore = const Value.absent(),
                Value<int?> fearPeak = const Value.absent(),
                Value<int?> fearAfter = const Value.absent(),
                required String outcome,
                Value<int> rowid = const Value.absent(),
              }) => ExposureAttemptsCompanion.insert(
                id: id,
                ladder: ladder,
                step: step,
                at: at,
                expectation: expectation,
                fearBefore: fearBefore,
                fearPeak: fearPeak,
                fearAfter: fearAfter,
                outcome: outcome,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ExposureAttemptsTable, ExposureAttempt>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ExposureAttemptsTable,
                    ExposureAttempt
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ExposureAttemptsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExposureAttemptsTable,
      ExposureAttempt,
      $$ExposureAttemptsTableFilterComposer,
      $$ExposureAttemptsTableOrderingComposer,
      $$ExposureAttemptsTableAnnotationComposer,
      $$ExposureAttemptsTableCreateCompanionBuilder,
      $$ExposureAttemptsTableUpdateCompanionBuilder,
      (
        ExposureAttempt,
        BaseReferences<_$AppDatabase, $ExposureAttemptsTable, ExposureAttempt>,
      ),
      ExposureAttempt,
      PrefetchHooks Function()
    >;
typedef $$CompassionNotesTableCreateCompanionBuilder =
    CompassionNotesCompanion Function({
      required String id,
      required DateTime at,
      Value<String?> crisis,
      required String event,
      required String selfTalk,
      required String toFriend,
      required String toSelf,
      Value<int?> blameBefore,
      Value<int?> blameAfter,
      Value<int> rowid,
    });
typedef $$CompassionNotesTableUpdateCompanionBuilder =
    CompassionNotesCompanion Function({
      Value<String> id,
      Value<DateTime> at,
      Value<String?> crisis,
      Value<String> event,
      Value<String> selfTalk,
      Value<String> toFriend,
      Value<String> toSelf,
      Value<int?> blameBefore,
      Value<int?> blameAfter,
      Value<int> rowid,
    });

class $$CompassionNotesTableFilterComposer
    extends Composer<_$AppDatabase, $CompassionNotesTable> {
  $$CompassionNotesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get crisis => $composableBuilder(
    column: $table.crisis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get event => $composableBuilder(
    column: $table.event,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get selfTalk => $composableBuilder(
    column: $table.selfTalk,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get toFriend => $composableBuilder(
    column: $table.toFriend,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get toSelf => $composableBuilder(
    column: $table.toSelf,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get blameBefore => $composableBuilder(
    column: $table.blameBefore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get blameAfter => $composableBuilder(
    column: $table.blameAfter,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CompassionNotesTableOrderingComposer
    extends Composer<_$AppDatabase, $CompassionNotesTable> {
  $$CompassionNotesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get crisis => $composableBuilder(
    column: $table.crisis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get event => $composableBuilder(
    column: $table.event,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get selfTalk => $composableBuilder(
    column: $table.selfTalk,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get toFriend => $composableBuilder(
    column: $table.toFriend,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get toSelf => $composableBuilder(
    column: $table.toSelf,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get blameBefore => $composableBuilder(
    column: $table.blameBefore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get blameAfter => $composableBuilder(
    column: $table.blameAfter,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CompassionNotesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CompassionNotesTable> {
  $$CompassionNotesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);

  GeneratedColumn<String> get crisis =>
      $composableBuilder(column: $table.crisis, builder: (column) => column);

  GeneratedColumn<String> get event =>
      $composableBuilder(column: $table.event, builder: (column) => column);

  GeneratedColumn<String> get selfTalk =>
      $composableBuilder(column: $table.selfTalk, builder: (column) => column);

  GeneratedColumn<String> get toFriend =>
      $composableBuilder(column: $table.toFriend, builder: (column) => column);

  GeneratedColumn<String> get toSelf =>
      $composableBuilder(column: $table.toSelf, builder: (column) => column);

  GeneratedColumn<int> get blameBefore => $composableBuilder(
    column: $table.blameBefore,
    builder: (column) => column,
  );

  GeneratedColumn<int> get blameAfter => $composableBuilder(
    column: $table.blameAfter,
    builder: (column) => column,
  );
}

class $$CompassionNotesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CompassionNotesTable,
          CompassionNote,
          $$CompassionNotesTableFilterComposer,
          $$CompassionNotesTableOrderingComposer,
          $$CompassionNotesTableAnnotationComposer,
          $$CompassionNotesTableCreateCompanionBuilder,
          $$CompassionNotesTableUpdateCompanionBuilder,
          (
            CompassionNote,
            BaseReferences<
              _$AppDatabase,
              $CompassionNotesTable,
              CompassionNote
            >,
          ),
          CompassionNote,
          PrefetchHooks Function()
        > {
  $$CompassionNotesTableTableManager(
    _$AppDatabase db,
    $CompassionNotesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CompassionNotesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CompassionNotesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CompassionNotesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
                Value<String?> crisis = const Value.absent(),
                Value<String> event = const Value.absent(),
                Value<String> selfTalk = const Value.absent(),
                Value<String> toFriend = const Value.absent(),
                Value<String> toSelf = const Value.absent(),
                Value<int?> blameBefore = const Value.absent(),
                Value<int?> blameAfter = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CompassionNotesCompanion(
                id: id,
                at: at,
                crisis: crisis,
                event: event,
                selfTalk: selfTalk,
                toFriend: toFriend,
                toSelf: toSelf,
                blameBefore: blameBefore,
                blameAfter: blameAfter,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime at,
                Value<String?> crisis = const Value.absent(),
                required String event,
                required String selfTalk,
                required String toFriend,
                required String toSelf,
                Value<int?> blameBefore = const Value.absent(),
                Value<int?> blameAfter = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CompassionNotesCompanion.insert(
                id: id,
                at: at,
                crisis: crisis,
                event: event,
                selfTalk: selfTalk,
                toFriend: toFriend,
                toSelf: toSelf,
                blameBefore: blameBefore,
                blameAfter: blameAfter,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CompassionNotesTable, CompassionNote>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $CompassionNotesTable,
                    CompassionNote
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CompassionNotesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CompassionNotesTable,
      CompassionNote,
      $$CompassionNotesTableFilterComposer,
      $$CompassionNotesTableOrderingComposer,
      $$CompassionNotesTableAnnotationComposer,
      $$CompassionNotesTableCreateCompanionBuilder,
      $$CompassionNotesTableUpdateCompanionBuilder,
      (
        CompassionNote,
        BaseReferences<_$AppDatabase, $CompassionNotesTable, CompassionNote>,
      ),
      CompassionNote,
      PrefetchHooks Function()
    >;
typedef $$SelfMessagesTableCreateCompanionBuilder =
    SelfMessagesCompanion Function({
      required String id,
      required int position,
      required SelfMessageKind kind,
      required String body,
      Value<int?> seconds,
      Value<int> rowid,
    });
typedef $$SelfMessagesTableUpdateCompanionBuilder =
    SelfMessagesCompanion Function({
      Value<String> id,
      Value<int> position,
      Value<SelfMessageKind> kind,
      Value<String> body,
      Value<int?> seconds,
      Value<int> rowid,
    });

class $$SelfMessagesTableFilterComposer
    extends Composer<_$AppDatabase, $SelfMessagesTable> {
  $$SelfMessagesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<SelfMessageKind, SelfMessageKind, String>
  get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seconds => $composableBuilder(
    column: $table.seconds,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SelfMessagesTableOrderingComposer
    extends Composer<_$AppDatabase, $SelfMessagesTable> {
  $$SelfMessagesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seconds => $composableBuilder(
    column: $table.seconds,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SelfMessagesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SelfMessagesTable> {
  $$SelfMessagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumnWithTypeConverter<SelfMessageKind, String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<int> get seconds =>
      $composableBuilder(column: $table.seconds, builder: (column) => column);
}

class $$SelfMessagesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SelfMessagesTable,
          SelfMessage,
          $$SelfMessagesTableFilterComposer,
          $$SelfMessagesTableOrderingComposer,
          $$SelfMessagesTableAnnotationComposer,
          $$SelfMessagesTableCreateCompanionBuilder,
          $$SelfMessagesTableUpdateCompanionBuilder,
          (
            SelfMessage,
            BaseReferences<_$AppDatabase, $SelfMessagesTable, SelfMessage>,
          ),
          SelfMessage,
          PrefetchHooks Function()
        > {
  $$SelfMessagesTableTableManager(_$AppDatabase db, $SelfMessagesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SelfMessagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SelfMessagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SelfMessagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<SelfMessageKind> kind = const Value.absent(),
                Value<String> body = const Value.absent(),
                Value<int?> seconds = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SelfMessagesCompanion(
                id: id,
                position: position,
                kind: kind,
                body: body,
                seconds: seconds,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int position,
                required SelfMessageKind kind,
                required String body,
                Value<int?> seconds = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SelfMessagesCompanion.insert(
                id: id,
                position: position,
                kind: kind,
                body: body,
                seconds: seconds,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SelfMessagesTable, SelfMessage>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $SelfMessagesTable,
                    SelfMessage
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SelfMessagesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SelfMessagesTable,
      SelfMessage,
      $$SelfMessagesTableFilterComposer,
      $$SelfMessagesTableOrderingComposer,
      $$SelfMessagesTableAnnotationComposer,
      $$SelfMessagesTableCreateCompanionBuilder,
      $$SelfMessagesTableUpdateCompanionBuilder,
      (
        SelfMessage,
        BaseReferences<_$AppDatabase, $SelfMessagesTable, SelfMessage>,
      ),
      SelfMessage,
      PrefetchHooks Function()
    >;
typedef $$MediaFilesTableCreateCompanionBuilder = MediaFilesCompanion Function({
  required String id,
  required String mime,
  required Uint8List bytes,
  Value<int> rowid,
});
typedef $$MediaFilesTableUpdateCompanionBuilder = MediaFilesCompanion Function({
  Value<String> id,
  Value<String> mime,
  Value<Uint8List> bytes,
  Value<int> rowid,
});

class $$MediaFilesTableFilterComposer
    extends Composer<_$AppDatabase, $MediaFilesTable> {
  $$MediaFilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mime => $composableBuilder(
    column: $table.mime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get bytes => $composableBuilder(
    column: $table.bytes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MediaFilesTableOrderingComposer
    extends Composer<_$AppDatabase, $MediaFilesTable> {
  $$MediaFilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mime => $composableBuilder(
    column: $table.mime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get bytes => $composableBuilder(
    column: $table.bytes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MediaFilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MediaFilesTable> {
  $$MediaFilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get mime =>
      $composableBuilder(column: $table.mime, builder: (column) => column);

  GeneratedColumn<Uint8List> get bytes =>
      $composableBuilder(column: $table.bytes, builder: (column) => column);
}

class $$MediaFilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MediaFilesTable,
          MediaFile,
          $$MediaFilesTableFilterComposer,
          $$MediaFilesTableOrderingComposer,
          $$MediaFilesTableAnnotationComposer,
          $$MediaFilesTableCreateCompanionBuilder,
          $$MediaFilesTableUpdateCompanionBuilder,
          (
            MediaFile,
            BaseReferences<_$AppDatabase, $MediaFilesTable, MediaFile>,
          ),
          MediaFile,
          PrefetchHooks Function()
        > {
  $$MediaFilesTableTableManager(_$AppDatabase db, $MediaFilesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MediaFilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MediaFilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MediaFilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> mime = const Value.absent(),
                Value<Uint8List> bytes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MediaFilesCompanion(
                id: id,
                mime: mime,
                bytes: bytes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String mime,
                required Uint8List bytes,
                Value<int> rowid = const Value.absent(),
              }) => MediaFilesCompanion.insert(
                id: id,
                mime: mime,
                bytes: bytes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MediaFilesTable, MediaFile>(table),
                  BaseReferences<_$AppDatabase, $MediaFilesTable, MediaFile>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MediaFilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MediaFilesTable,
      MediaFile,
      $$MediaFilesTableFilterComposer,
      $$MediaFilesTableOrderingComposer,
      $$MediaFilesTableAnnotationComposer,
      $$MediaFilesTableCreateCompanionBuilder,
      $$MediaFilesTableUpdateCompanionBuilder,
      (MediaFile, BaseReferences<_$AppDatabase, $MediaFilesTable, MediaFile>),
      MediaFile,
      PrefetchHooks Function()
    >;
typedef $$SettingsTableCreateCompanionBuilder = SettingsCompanion Function({
  required String key,
  required String value,
  Value<int> rowid,
});
typedef $$SettingsTableUpdateCompanionBuilder = SettingsCompanion Function({
  Value<String> key,
  Value<String> value,
  Value<int> rowid,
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
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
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
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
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
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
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
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => SettingsCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback: ({
            required String key,
            required String value,
            Value<int> rowid = const Value.absent(),
          }) => SettingsCompanion.insert(key: key, value: value, rowid: rowid),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SettingsTable, Setting>(table),
                  BaseReferences<_$AppDatabase, $SettingsTable, Setting>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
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

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$BreathingSessionsTableTableManager get breathingSessions =>
      $$BreathingSessionsTableTableManager(_db, _db.breathingSessions);
  $$QuestionnaireResultsTableTableManager get questionnaireResults =>
      $$QuestionnaireResultsTableTableManager(_db, _db.questionnaireResults);
  $$ActivitiesTableTableManager get activities =>
      $$ActivitiesTableTableManager(_db, _db.activities);
  $$ThoughtRecordsTableTableManager get thoughtRecords =>
      $$ThoughtRecordsTableTableManager(_db, _db.thoughtRecords);
  $$CrisisEntriesTableTableManager get crisisEntries =>
      $$CrisisEntriesTableTableManager(_db, _db.crisisEntries);
  $$DayChecksTableTableManager get dayChecks =>
      $$DayChecksTableTableManager(_db, _db.dayChecks);
  $$SleepEntriesTableTableManager get sleepEntries =>
      $$SleepEntriesTableTableManager(_db, _db.sleepEntries);
  $$ProblemRecordsTableTableManager get problemRecords =>
      $$ProblemRecordsTableTableManager(_db, _db.problemRecords);
  $$ExposureLaddersTableTableManager get exposureLadders =>
      $$ExposureLaddersTableTableManager(_db, _db.exposureLadders);
  $$ExposureAttemptsTableTableManager get exposureAttempts =>
      $$ExposureAttemptsTableTableManager(_db, _db.exposureAttempts);
  $$CompassionNotesTableTableManager get compassionNotes =>
      $$CompassionNotesTableTableManager(_db, _db.compassionNotes);
  $$SelfMessagesTableTableManager get selfMessages =>
      $$SelfMessagesTableTableManager(_db, _db.selfMessages);
  $$MediaFilesTableTableManager get mediaFiles =>
      $$MediaFilesTableTableManager(_db, _db.mediaFiles);
  $$SettingsTableTableManager get settings =>
      $$SettingsTableTableManager(_db, _db.settings);
}
