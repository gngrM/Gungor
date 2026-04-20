// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $PlayersTable extends Players with TableInfo<$PlayersTable, Player> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlayersTable(this.attachedDatabase, [this._alias]);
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
      maxTextLength: 50,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _jerseyNumberMeta = const VerificationMeta(
    'jerseyNumber',
  );
  @override
  late final GeneratedColumn<int> jerseyNumber = GeneratedColumn<int>(
    'jersey_number',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _preferredPositionMeta = const VerificationMeta(
    'preferredPosition',
  );
  @override
  late final GeneratedColumn<String> preferredPosition =
      GeneratedColumn<String>(
        'preferred_position',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('ANY'),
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
  static const VerificationMeta _overallRatingMeta = const VerificationMeta(
    'overallRating',
  );
  @override
  late final GeneratedColumn<double> overallRating = GeneratedColumn<double>(
    'overall_rating',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(5.0),
  );
  static const VerificationMeta _totalMatchesMeta = const VerificationMeta(
    'totalMatches',
  );
  @override
  late final GeneratedColumn<int> totalMatches = GeneratedColumn<int>(
    'total_matches',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _totalGoalsMeta = const VerificationMeta(
    'totalGoals',
  );
  @override
  late final GeneratedColumn<int> totalGoals = GeneratedColumn<int>(
    'total_goals',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _totalAssistsMeta = const VerificationMeta(
    'totalAssists',
  );
  @override
  late final GeneratedColumn<int> totalAssists = GeneratedColumn<int>(
    'total_assists',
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    jerseyNumber,
    preferredPosition,
    phone,
    overallRating,
    totalMatches,
    totalGoals,
    totalAssists,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'players';
  @override
  VerificationContext validateIntegrity(
    Insertable<Player> instance, {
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
    if (data.containsKey('jersey_number')) {
      context.handle(
        _jerseyNumberMeta,
        jerseyNumber.isAcceptableOrUnknown(
          data['jersey_number']!,
          _jerseyNumberMeta,
        ),
      );
    }
    if (data.containsKey('preferred_position')) {
      context.handle(
        _preferredPositionMeta,
        preferredPosition.isAcceptableOrUnknown(
          data['preferred_position']!,
          _preferredPositionMeta,
        ),
      );
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('overall_rating')) {
      context.handle(
        _overallRatingMeta,
        overallRating.isAcceptableOrUnknown(
          data['overall_rating']!,
          _overallRatingMeta,
        ),
      );
    }
    if (data.containsKey('total_matches')) {
      context.handle(
        _totalMatchesMeta,
        totalMatches.isAcceptableOrUnknown(
          data['total_matches']!,
          _totalMatchesMeta,
        ),
      );
    }
    if (data.containsKey('total_goals')) {
      context.handle(
        _totalGoalsMeta,
        totalGoals.isAcceptableOrUnknown(data['total_goals']!, _totalGoalsMeta),
      );
    }
    if (data.containsKey('total_assists')) {
      context.handle(
        _totalAssistsMeta,
        totalAssists.isAcceptableOrUnknown(
          data['total_assists']!,
          _totalAssistsMeta,
        ),
      );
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
  Player map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Player(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      jerseyNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}jersey_number'],
      ),
      preferredPosition: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}preferred_position'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      ),
      overallRating: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}overall_rating'],
      )!,
      totalMatches: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_matches'],
      )!,
      totalGoals: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_goals'],
      )!,
      totalAssists: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_assists'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $PlayersTable createAlias(String alias) {
    return $PlayersTable(attachedDatabase, alias);
  }
}

class Player extends DataClass implements Insertable<Player> {
  final int id;
  final String name;
  final int? jerseyNumber;
  final String preferredPosition;
  final String? phone;
  final double overallRating;
  final int totalMatches;
  final int totalGoals;
  final int totalAssists;
  final DateTime createdAt;
  const Player({
    required this.id,
    required this.name,
    this.jerseyNumber,
    required this.preferredPosition,
    this.phone,
    required this.overallRating,
    required this.totalMatches,
    required this.totalGoals,
    required this.totalAssists,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || jerseyNumber != null) {
      map['jersey_number'] = Variable<int>(jerseyNumber);
    }
    map['preferred_position'] = Variable<String>(preferredPosition);
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    map['overall_rating'] = Variable<double>(overallRating);
    map['total_matches'] = Variable<int>(totalMatches);
    map['total_goals'] = Variable<int>(totalGoals);
    map['total_assists'] = Variable<int>(totalAssists);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  PlayersCompanion toCompanion(bool nullToAbsent) {
    return PlayersCompanion(
      id: Value(id),
      name: Value(name),
      jerseyNumber: jerseyNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(jerseyNumber),
      preferredPosition: Value(preferredPosition),
      phone: phone == null && nullToAbsent
          ? const Value.absent()
          : Value(phone),
      overallRating: Value(overallRating),
      totalMatches: Value(totalMatches),
      totalGoals: Value(totalGoals),
      totalAssists: Value(totalAssists),
      createdAt: Value(createdAt),
    );
  }

  factory Player.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Player(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      jerseyNumber: serializer.fromJson<int?>(json['jerseyNumber']),
      preferredPosition: serializer.fromJson<String>(json['preferredPosition']),
      phone: serializer.fromJson<String?>(json['phone']),
      overallRating: serializer.fromJson<double>(json['overallRating']),
      totalMatches: serializer.fromJson<int>(json['totalMatches']),
      totalGoals: serializer.fromJson<int>(json['totalGoals']),
      totalAssists: serializer.fromJson<int>(json['totalAssists']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'jerseyNumber': serializer.toJson<int?>(jerseyNumber),
      'preferredPosition': serializer.toJson<String>(preferredPosition),
      'phone': serializer.toJson<String?>(phone),
      'overallRating': serializer.toJson<double>(overallRating),
      'totalMatches': serializer.toJson<int>(totalMatches),
      'totalGoals': serializer.toJson<int>(totalGoals),
      'totalAssists': serializer.toJson<int>(totalAssists),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Player copyWith({
    int? id,
    String? name,
    Value<int?> jerseyNumber = const Value.absent(),
    String? preferredPosition,
    Value<String?> phone = const Value.absent(),
    double? overallRating,
    int? totalMatches,
    int? totalGoals,
    int? totalAssists,
    DateTime? createdAt,
  }) => Player(
    id: id ?? this.id,
    name: name ?? this.name,
    jerseyNumber: jerseyNumber.present ? jerseyNumber.value : this.jerseyNumber,
    preferredPosition: preferredPosition ?? this.preferredPosition,
    phone: phone.present ? phone.value : this.phone,
    overallRating: overallRating ?? this.overallRating,
    totalMatches: totalMatches ?? this.totalMatches,
    totalGoals: totalGoals ?? this.totalGoals,
    totalAssists: totalAssists ?? this.totalAssists,
    createdAt: createdAt ?? this.createdAt,
  );
  Player copyWithCompanion(PlayersCompanion data) {
    return Player(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      jerseyNumber: data.jerseyNumber.present
          ? data.jerseyNumber.value
          : this.jerseyNumber,
      preferredPosition: data.preferredPosition.present
          ? data.preferredPosition.value
          : this.preferredPosition,
      phone: data.phone.present ? data.phone.value : this.phone,
      overallRating: data.overallRating.present
          ? data.overallRating.value
          : this.overallRating,
      totalMatches: data.totalMatches.present
          ? data.totalMatches.value
          : this.totalMatches,
      totalGoals: data.totalGoals.present
          ? data.totalGoals.value
          : this.totalGoals,
      totalAssists: data.totalAssists.present
          ? data.totalAssists.value
          : this.totalAssists,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Player(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('jerseyNumber: $jerseyNumber, ')
          ..write('preferredPosition: $preferredPosition, ')
          ..write('phone: $phone, ')
          ..write('overallRating: $overallRating, ')
          ..write('totalMatches: $totalMatches, ')
          ..write('totalGoals: $totalGoals, ')
          ..write('totalAssists: $totalAssists, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    jerseyNumber,
    preferredPosition,
    phone,
    overallRating,
    totalMatches,
    totalGoals,
    totalAssists,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Player &&
          other.id == this.id &&
          other.name == this.name &&
          other.jerseyNumber == this.jerseyNumber &&
          other.preferredPosition == this.preferredPosition &&
          other.phone == this.phone &&
          other.overallRating == this.overallRating &&
          other.totalMatches == this.totalMatches &&
          other.totalGoals == this.totalGoals &&
          other.totalAssists == this.totalAssists &&
          other.createdAt == this.createdAt);
}

class PlayersCompanion extends UpdateCompanion<Player> {
  final Value<int> id;
  final Value<String> name;
  final Value<int?> jerseyNumber;
  final Value<String> preferredPosition;
  final Value<String?> phone;
  final Value<double> overallRating;
  final Value<int> totalMatches;
  final Value<int> totalGoals;
  final Value<int> totalAssists;
  final Value<DateTime> createdAt;
  const PlayersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.jerseyNumber = const Value.absent(),
    this.preferredPosition = const Value.absent(),
    this.phone = const Value.absent(),
    this.overallRating = const Value.absent(),
    this.totalMatches = const Value.absent(),
    this.totalGoals = const Value.absent(),
    this.totalAssists = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  PlayersCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.jerseyNumber = const Value.absent(),
    this.preferredPosition = const Value.absent(),
    this.phone = const Value.absent(),
    this.overallRating = const Value.absent(),
    this.totalMatches = const Value.absent(),
    this.totalGoals = const Value.absent(),
    this.totalAssists = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : name = Value(name);
  static Insertable<Player> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? jerseyNumber,
    Expression<String>? preferredPosition,
    Expression<String>? phone,
    Expression<double>? overallRating,
    Expression<int>? totalMatches,
    Expression<int>? totalGoals,
    Expression<int>? totalAssists,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (jerseyNumber != null) 'jersey_number': jerseyNumber,
      if (preferredPosition != null) 'preferred_position': preferredPosition,
      if (phone != null) 'phone': phone,
      if (overallRating != null) 'overall_rating': overallRating,
      if (totalMatches != null) 'total_matches': totalMatches,
      if (totalGoals != null) 'total_goals': totalGoals,
      if (totalAssists != null) 'total_assists': totalAssists,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  PlayersCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int?>? jerseyNumber,
    Value<String>? preferredPosition,
    Value<String?>? phone,
    Value<double>? overallRating,
    Value<int>? totalMatches,
    Value<int>? totalGoals,
    Value<int>? totalAssists,
    Value<DateTime>? createdAt,
  }) {
    return PlayersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      jerseyNumber: jerseyNumber ?? this.jerseyNumber,
      preferredPosition: preferredPosition ?? this.preferredPosition,
      phone: phone ?? this.phone,
      overallRating: overallRating ?? this.overallRating,
      totalMatches: totalMatches ?? this.totalMatches,
      totalGoals: totalGoals ?? this.totalGoals,
      totalAssists: totalAssists ?? this.totalAssists,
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
    if (jerseyNumber.present) {
      map['jersey_number'] = Variable<int>(jerseyNumber.value);
    }
    if (preferredPosition.present) {
      map['preferred_position'] = Variable<String>(preferredPosition.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (overallRating.present) {
      map['overall_rating'] = Variable<double>(overallRating.value);
    }
    if (totalMatches.present) {
      map['total_matches'] = Variable<int>(totalMatches.value);
    }
    if (totalGoals.present) {
      map['total_goals'] = Variable<int>(totalGoals.value);
    }
    if (totalAssists.present) {
      map['total_assists'] = Variable<int>(totalAssists.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlayersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('jerseyNumber: $jerseyNumber, ')
          ..write('preferredPosition: $preferredPosition, ')
          ..write('phone: $phone, ')
          ..write('overallRating: $overallRating, ')
          ..write('totalMatches: $totalMatches, ')
          ..write('totalGoals: $totalGoals, ')
          ..write('totalAssists: $totalAssists, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $SquadsTable extends Squads with TableInfo<$SquadsTable, Squad> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SquadsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _formationTypeMeta = const VerificationMeta(
    'formationType',
  );
  @override
  late final GeneratedColumn<String> formationType = GeneratedColumn<String>(
    'formation_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pitchFormatMeta = const VerificationMeta(
    'pitchFormat',
  );
  @override
  late final GeneratedColumn<int> pitchFormat = GeneratedColumn<int>(
    'pitch_format',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _teamColorValueMeta = const VerificationMeta(
    'teamColorValue',
  );
  @override
  late final GeneratedColumn<int> teamColorValue = GeneratedColumn<int>(
    'team_color_value',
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
    formationType,
    pitchFormat,
    teamColorValue,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'squads';
  @override
  VerificationContext validateIntegrity(
    Insertable<Squad> instance, {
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
    if (data.containsKey('formation_type')) {
      context.handle(
        _formationTypeMeta,
        formationType.isAcceptableOrUnknown(
          data['formation_type']!,
          _formationTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_formationTypeMeta);
    }
    if (data.containsKey('pitch_format')) {
      context.handle(
        _pitchFormatMeta,
        pitchFormat.isAcceptableOrUnknown(
          data['pitch_format']!,
          _pitchFormatMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_pitchFormatMeta);
    }
    if (data.containsKey('team_color_value')) {
      context.handle(
        _teamColorValueMeta,
        teamColorValue.isAcceptableOrUnknown(
          data['team_color_value']!,
          _teamColorValueMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_teamColorValueMeta);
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
  Squad map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Squad(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      formationType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}formation_type'],
      )!,
      pitchFormat: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pitch_format'],
      )!,
      teamColorValue: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}team_color_value'],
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
  $SquadsTable createAlias(String alias) {
    return $SquadsTable(attachedDatabase, alias);
  }
}

class Squad extends DataClass implements Insertable<Squad> {
  final int id;
  final String name;
  final String formationType;
  final int pitchFormat;
  final int teamColorValue;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Squad({
    required this.id,
    required this.name,
    required this.formationType,
    required this.pitchFormat,
    required this.teamColorValue,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['formation_type'] = Variable<String>(formationType);
    map['pitch_format'] = Variable<int>(pitchFormat);
    map['team_color_value'] = Variable<int>(teamColorValue);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  SquadsCompanion toCompanion(bool nullToAbsent) {
    return SquadsCompanion(
      id: Value(id),
      name: Value(name),
      formationType: Value(formationType),
      pitchFormat: Value(pitchFormat),
      teamColorValue: Value(teamColorValue),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Squad.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Squad(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      formationType: serializer.fromJson<String>(json['formationType']),
      pitchFormat: serializer.fromJson<int>(json['pitchFormat']),
      teamColorValue: serializer.fromJson<int>(json['teamColorValue']),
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
      'formationType': serializer.toJson<String>(formationType),
      'pitchFormat': serializer.toJson<int>(pitchFormat),
      'teamColorValue': serializer.toJson<int>(teamColorValue),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Squad copyWith({
    int? id,
    String? name,
    String? formationType,
    int? pitchFormat,
    int? teamColorValue,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Squad(
    id: id ?? this.id,
    name: name ?? this.name,
    formationType: formationType ?? this.formationType,
    pitchFormat: pitchFormat ?? this.pitchFormat,
    teamColorValue: teamColorValue ?? this.teamColorValue,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Squad copyWithCompanion(SquadsCompanion data) {
    return Squad(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      formationType: data.formationType.present
          ? data.formationType.value
          : this.formationType,
      pitchFormat: data.pitchFormat.present
          ? data.pitchFormat.value
          : this.pitchFormat,
      teamColorValue: data.teamColorValue.present
          ? data.teamColorValue.value
          : this.teamColorValue,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Squad(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('formationType: $formationType, ')
          ..write('pitchFormat: $pitchFormat, ')
          ..write('teamColorValue: $teamColorValue, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    formationType,
    pitchFormat,
    teamColorValue,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Squad &&
          other.id == this.id &&
          other.name == this.name &&
          other.formationType == this.formationType &&
          other.pitchFormat == this.pitchFormat &&
          other.teamColorValue == this.teamColorValue &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class SquadsCompanion extends UpdateCompanion<Squad> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> formationType;
  final Value<int> pitchFormat;
  final Value<int> teamColorValue;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const SquadsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.formationType = const Value.absent(),
    this.pitchFormat = const Value.absent(),
    this.teamColorValue = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  SquadsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String formationType,
    required int pitchFormat,
    required int teamColorValue,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : name = Value(name),
       formationType = Value(formationType),
       pitchFormat = Value(pitchFormat),
       teamColorValue = Value(teamColorValue);
  static Insertable<Squad> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? formationType,
    Expression<int>? pitchFormat,
    Expression<int>? teamColorValue,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (formationType != null) 'formation_type': formationType,
      if (pitchFormat != null) 'pitch_format': pitchFormat,
      if (teamColorValue != null) 'team_color_value': teamColorValue,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  SquadsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? formationType,
    Value<int>? pitchFormat,
    Value<int>? teamColorValue,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return SquadsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      formationType: formationType ?? this.formationType,
      pitchFormat: pitchFormat ?? this.pitchFormat,
      teamColorValue: teamColorValue ?? this.teamColorValue,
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
    if (formationType.present) {
      map['formation_type'] = Variable<String>(formationType.value);
    }
    if (pitchFormat.present) {
      map['pitch_format'] = Variable<int>(pitchFormat.value);
    }
    if (teamColorValue.present) {
      map['team_color_value'] = Variable<int>(teamColorValue.value);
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
    return (StringBuffer('SquadsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('formationType: $formationType, ')
          ..write('pitchFormat: $pitchFormat, ')
          ..write('teamColorValue: $teamColorValue, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $SquadPlayersTable extends SquadPlayers
    with TableInfo<$SquadPlayersTable, SquadPlayer> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SquadPlayersTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _squadIdMeta = const VerificationMeta(
    'squadId',
  );
  @override
  late final GeneratedColumn<int> squadId = GeneratedColumn<int>(
    'squad_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES squads (id)',
    ),
  );
  static const VerificationMeta _playerIdMeta = const VerificationMeta(
    'playerId',
  );
  @override
  late final GeneratedColumn<int> playerId = GeneratedColumn<int>(
    'player_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES players (id)',
    ),
  );
  static const VerificationMeta _positionXMeta = const VerificationMeta(
    'positionX',
  );
  @override
  late final GeneratedColumn<double> positionX = GeneratedColumn<double>(
    'position_x',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _positionYMeta = const VerificationMeta(
    'positionY',
  );
  @override
  late final GeneratedColumn<double> positionY = GeneratedColumn<double>(
    'position_y',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _assignedPositionMeta = const VerificationMeta(
    'assignedPosition',
  );
  @override
  late final GeneratedColumn<String> assignedPosition = GeneratedColumn<String>(
    'assigned_position',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    squadId,
    playerId,
    positionX,
    positionY,
    assignedPosition,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'squad_players';
  @override
  VerificationContext validateIntegrity(
    Insertable<SquadPlayer> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('squad_id')) {
      context.handle(
        _squadIdMeta,
        squadId.isAcceptableOrUnknown(data['squad_id']!, _squadIdMeta),
      );
    } else if (isInserting) {
      context.missing(_squadIdMeta);
    }
    if (data.containsKey('player_id')) {
      context.handle(
        _playerIdMeta,
        playerId.isAcceptableOrUnknown(data['player_id']!, _playerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_playerIdMeta);
    }
    if (data.containsKey('position_x')) {
      context.handle(
        _positionXMeta,
        positionX.isAcceptableOrUnknown(data['position_x']!, _positionXMeta),
      );
    } else if (isInserting) {
      context.missing(_positionXMeta);
    }
    if (data.containsKey('position_y')) {
      context.handle(
        _positionYMeta,
        positionY.isAcceptableOrUnknown(data['position_y']!, _positionYMeta),
      );
    } else if (isInserting) {
      context.missing(_positionYMeta);
    }
    if (data.containsKey('assigned_position')) {
      context.handle(
        _assignedPositionMeta,
        assignedPosition.isAcceptableOrUnknown(
          data['assigned_position']!,
          _assignedPositionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_assignedPositionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SquadPlayer map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SquadPlayer(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      squadId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}squad_id'],
      )!,
      playerId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}player_id'],
      )!,
      positionX: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}position_x'],
      )!,
      positionY: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}position_y'],
      )!,
      assignedPosition: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}assigned_position'],
      )!,
    );
  }

  @override
  $SquadPlayersTable createAlias(String alias) {
    return $SquadPlayersTable(attachedDatabase, alias);
  }
}

class SquadPlayer extends DataClass implements Insertable<SquadPlayer> {
  final int id;
  final int squadId;
  final int playerId;
  final double positionX;
  final double positionY;
  final String assignedPosition;
  const SquadPlayer({
    required this.id,
    required this.squadId,
    required this.playerId,
    required this.positionX,
    required this.positionY,
    required this.assignedPosition,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['squad_id'] = Variable<int>(squadId);
    map['player_id'] = Variable<int>(playerId);
    map['position_x'] = Variable<double>(positionX);
    map['position_y'] = Variable<double>(positionY);
    map['assigned_position'] = Variable<String>(assignedPosition);
    return map;
  }

  SquadPlayersCompanion toCompanion(bool nullToAbsent) {
    return SquadPlayersCompanion(
      id: Value(id),
      squadId: Value(squadId),
      playerId: Value(playerId),
      positionX: Value(positionX),
      positionY: Value(positionY),
      assignedPosition: Value(assignedPosition),
    );
  }

  factory SquadPlayer.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SquadPlayer(
      id: serializer.fromJson<int>(json['id']),
      squadId: serializer.fromJson<int>(json['squadId']),
      playerId: serializer.fromJson<int>(json['playerId']),
      positionX: serializer.fromJson<double>(json['positionX']),
      positionY: serializer.fromJson<double>(json['positionY']),
      assignedPosition: serializer.fromJson<String>(json['assignedPosition']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'squadId': serializer.toJson<int>(squadId),
      'playerId': serializer.toJson<int>(playerId),
      'positionX': serializer.toJson<double>(positionX),
      'positionY': serializer.toJson<double>(positionY),
      'assignedPosition': serializer.toJson<String>(assignedPosition),
    };
  }

  SquadPlayer copyWith({
    int? id,
    int? squadId,
    int? playerId,
    double? positionX,
    double? positionY,
    String? assignedPosition,
  }) => SquadPlayer(
    id: id ?? this.id,
    squadId: squadId ?? this.squadId,
    playerId: playerId ?? this.playerId,
    positionX: positionX ?? this.positionX,
    positionY: positionY ?? this.positionY,
    assignedPosition: assignedPosition ?? this.assignedPosition,
  );
  SquadPlayer copyWithCompanion(SquadPlayersCompanion data) {
    return SquadPlayer(
      id: data.id.present ? data.id.value : this.id,
      squadId: data.squadId.present ? data.squadId.value : this.squadId,
      playerId: data.playerId.present ? data.playerId.value : this.playerId,
      positionX: data.positionX.present ? data.positionX.value : this.positionX,
      positionY: data.positionY.present ? data.positionY.value : this.positionY,
      assignedPosition: data.assignedPosition.present
          ? data.assignedPosition.value
          : this.assignedPosition,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SquadPlayer(')
          ..write('id: $id, ')
          ..write('squadId: $squadId, ')
          ..write('playerId: $playerId, ')
          ..write('positionX: $positionX, ')
          ..write('positionY: $positionY, ')
          ..write('assignedPosition: $assignedPosition')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    squadId,
    playerId,
    positionX,
    positionY,
    assignedPosition,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SquadPlayer &&
          other.id == this.id &&
          other.squadId == this.squadId &&
          other.playerId == this.playerId &&
          other.positionX == this.positionX &&
          other.positionY == this.positionY &&
          other.assignedPosition == this.assignedPosition);
}

class SquadPlayersCompanion extends UpdateCompanion<SquadPlayer> {
  final Value<int> id;
  final Value<int> squadId;
  final Value<int> playerId;
  final Value<double> positionX;
  final Value<double> positionY;
  final Value<String> assignedPosition;
  const SquadPlayersCompanion({
    this.id = const Value.absent(),
    this.squadId = const Value.absent(),
    this.playerId = const Value.absent(),
    this.positionX = const Value.absent(),
    this.positionY = const Value.absent(),
    this.assignedPosition = const Value.absent(),
  });
  SquadPlayersCompanion.insert({
    this.id = const Value.absent(),
    required int squadId,
    required int playerId,
    required double positionX,
    required double positionY,
    required String assignedPosition,
  }) : squadId = Value(squadId),
       playerId = Value(playerId),
       positionX = Value(positionX),
       positionY = Value(positionY),
       assignedPosition = Value(assignedPosition);
  static Insertable<SquadPlayer> custom({
    Expression<int>? id,
    Expression<int>? squadId,
    Expression<int>? playerId,
    Expression<double>? positionX,
    Expression<double>? positionY,
    Expression<String>? assignedPosition,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (squadId != null) 'squad_id': squadId,
      if (playerId != null) 'player_id': playerId,
      if (positionX != null) 'position_x': positionX,
      if (positionY != null) 'position_y': positionY,
      if (assignedPosition != null) 'assigned_position': assignedPosition,
    });
  }

  SquadPlayersCompanion copyWith({
    Value<int>? id,
    Value<int>? squadId,
    Value<int>? playerId,
    Value<double>? positionX,
    Value<double>? positionY,
    Value<String>? assignedPosition,
  }) {
    return SquadPlayersCompanion(
      id: id ?? this.id,
      squadId: squadId ?? this.squadId,
      playerId: playerId ?? this.playerId,
      positionX: positionX ?? this.positionX,
      positionY: positionY ?? this.positionY,
      assignedPosition: assignedPosition ?? this.assignedPosition,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (squadId.present) {
      map['squad_id'] = Variable<int>(squadId.value);
    }
    if (playerId.present) {
      map['player_id'] = Variable<int>(playerId.value);
    }
    if (positionX.present) {
      map['position_x'] = Variable<double>(positionX.value);
    }
    if (positionY.present) {
      map['position_y'] = Variable<double>(positionY.value);
    }
    if (assignedPosition.present) {
      map['assigned_position'] = Variable<String>(assignedPosition.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SquadPlayersCompanion(')
          ..write('id: $id, ')
          ..write('squadId: $squadId, ')
          ..write('playerId: $playerId, ')
          ..write('positionX: $positionX, ')
          ..write('positionY: $positionY, ')
          ..write('assignedPosition: $assignedPosition')
          ..write(')'))
        .toString();
  }
}

class $MatchesTable extends Matches with TableInfo<$MatchesTable, Matche> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MatchesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _squadAIdMeta = const VerificationMeta(
    'squadAId',
  );
  @override
  late final GeneratedColumn<int> squadAId = GeneratedColumn<int>(
    'squad_a_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES squads (id)',
    ),
  );
  static const VerificationMeta _squadBIdMeta = const VerificationMeta(
    'squadBId',
  );
  @override
  late final GeneratedColumn<int> squadBId = GeneratedColumn<int>(
    'squad_b_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES squads (id)',
    ),
  );
  static const VerificationMeta _squadANameMeta = const VerificationMeta(
    'squadAName',
  );
  @override
  late final GeneratedColumn<String> squadAName = GeneratedColumn<String>(
    'squad_a_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Takim A'),
  );
  static const VerificationMeta _squadBNameMeta = const VerificationMeta(
    'squadBName',
  );
  @override
  late final GeneratedColumn<String> squadBName = GeneratedColumn<String>(
    'squad_b_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Takim B'),
  );
  static const VerificationMeta _scoreAMeta = const VerificationMeta('scoreA');
  @override
  late final GeneratedColumn<int> scoreA = GeneratedColumn<int>(
    'score_a',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _scoreBMeta = const VerificationMeta('scoreB');
  @override
  late final GeneratedColumn<int> scoreB = GeneratedColumn<int>(
    'score_b',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _matchDateMeta = const VerificationMeta(
    'matchDate',
  );
  @override
  late final GeneratedColumn<DateTime> matchDate = GeneratedColumn<DateTime>(
    'match_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    squadAId,
    squadBId,
    squadAName,
    squadBName,
    scoreA,
    scoreB,
    matchDate,
    notes,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'matches';
  @override
  VerificationContext validateIntegrity(
    Insertable<Matche> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('squad_a_id')) {
      context.handle(
        _squadAIdMeta,
        squadAId.isAcceptableOrUnknown(data['squad_a_id']!, _squadAIdMeta),
      );
    }
    if (data.containsKey('squad_b_id')) {
      context.handle(
        _squadBIdMeta,
        squadBId.isAcceptableOrUnknown(data['squad_b_id']!, _squadBIdMeta),
      );
    }
    if (data.containsKey('squad_a_name')) {
      context.handle(
        _squadANameMeta,
        squadAName.isAcceptableOrUnknown(
          data['squad_a_name']!,
          _squadANameMeta,
        ),
      );
    }
    if (data.containsKey('squad_b_name')) {
      context.handle(
        _squadBNameMeta,
        squadBName.isAcceptableOrUnknown(
          data['squad_b_name']!,
          _squadBNameMeta,
        ),
      );
    }
    if (data.containsKey('score_a')) {
      context.handle(
        _scoreAMeta,
        scoreA.isAcceptableOrUnknown(data['score_a']!, _scoreAMeta),
      );
    }
    if (data.containsKey('score_b')) {
      context.handle(
        _scoreBMeta,
        scoreB.isAcceptableOrUnknown(data['score_b']!, _scoreBMeta),
      );
    }
    if (data.containsKey('match_date')) {
      context.handle(
        _matchDateMeta,
        matchDate.isAcceptableOrUnknown(data['match_date']!, _matchDateMeta),
      );
    } else if (isInserting) {
      context.missing(_matchDateMeta);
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Matche map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Matche(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      squadAId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}squad_a_id'],
      ),
      squadBId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}squad_b_id'],
      ),
      squadAName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}squad_a_name'],
      )!,
      squadBName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}squad_b_name'],
      )!,
      scoreA: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}score_a'],
      )!,
      scoreB: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}score_b'],
      )!,
      matchDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}match_date'],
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
  $MatchesTable createAlias(String alias) {
    return $MatchesTable(attachedDatabase, alias);
  }
}

class Matche extends DataClass implements Insertable<Matche> {
  final int id;
  final int? squadAId;
  final int? squadBId;
  final String squadAName;
  final String squadBName;
  final int scoreA;
  final int scoreB;
  final DateTime matchDate;
  final String? notes;
  final DateTime createdAt;
  const Matche({
    required this.id,
    this.squadAId,
    this.squadBId,
    required this.squadAName,
    required this.squadBName,
    required this.scoreA,
    required this.scoreB,
    required this.matchDate,
    this.notes,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || squadAId != null) {
      map['squad_a_id'] = Variable<int>(squadAId);
    }
    if (!nullToAbsent || squadBId != null) {
      map['squad_b_id'] = Variable<int>(squadBId);
    }
    map['squad_a_name'] = Variable<String>(squadAName);
    map['squad_b_name'] = Variable<String>(squadBName);
    map['score_a'] = Variable<int>(scoreA);
    map['score_b'] = Variable<int>(scoreB);
    map['match_date'] = Variable<DateTime>(matchDate);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  MatchesCompanion toCompanion(bool nullToAbsent) {
    return MatchesCompanion(
      id: Value(id),
      squadAId: squadAId == null && nullToAbsent
          ? const Value.absent()
          : Value(squadAId),
      squadBId: squadBId == null && nullToAbsent
          ? const Value.absent()
          : Value(squadBId),
      squadAName: Value(squadAName),
      squadBName: Value(squadBName),
      scoreA: Value(scoreA),
      scoreB: Value(scoreB),
      matchDate: Value(matchDate),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory Matche.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Matche(
      id: serializer.fromJson<int>(json['id']),
      squadAId: serializer.fromJson<int?>(json['squadAId']),
      squadBId: serializer.fromJson<int?>(json['squadBId']),
      squadAName: serializer.fromJson<String>(json['squadAName']),
      squadBName: serializer.fromJson<String>(json['squadBName']),
      scoreA: serializer.fromJson<int>(json['scoreA']),
      scoreB: serializer.fromJson<int>(json['scoreB']),
      matchDate: serializer.fromJson<DateTime>(json['matchDate']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'squadAId': serializer.toJson<int?>(squadAId),
      'squadBId': serializer.toJson<int?>(squadBId),
      'squadAName': serializer.toJson<String>(squadAName),
      'squadBName': serializer.toJson<String>(squadBName),
      'scoreA': serializer.toJson<int>(scoreA),
      'scoreB': serializer.toJson<int>(scoreB),
      'matchDate': serializer.toJson<DateTime>(matchDate),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Matche copyWith({
    int? id,
    Value<int?> squadAId = const Value.absent(),
    Value<int?> squadBId = const Value.absent(),
    String? squadAName,
    String? squadBName,
    int? scoreA,
    int? scoreB,
    DateTime? matchDate,
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
  }) => Matche(
    id: id ?? this.id,
    squadAId: squadAId.present ? squadAId.value : this.squadAId,
    squadBId: squadBId.present ? squadBId.value : this.squadBId,
    squadAName: squadAName ?? this.squadAName,
    squadBName: squadBName ?? this.squadBName,
    scoreA: scoreA ?? this.scoreA,
    scoreB: scoreB ?? this.scoreB,
    matchDate: matchDate ?? this.matchDate,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
  );
  Matche copyWithCompanion(MatchesCompanion data) {
    return Matche(
      id: data.id.present ? data.id.value : this.id,
      squadAId: data.squadAId.present ? data.squadAId.value : this.squadAId,
      squadBId: data.squadBId.present ? data.squadBId.value : this.squadBId,
      squadAName: data.squadAName.present
          ? data.squadAName.value
          : this.squadAName,
      squadBName: data.squadBName.present
          ? data.squadBName.value
          : this.squadBName,
      scoreA: data.scoreA.present ? data.scoreA.value : this.scoreA,
      scoreB: data.scoreB.present ? data.scoreB.value : this.scoreB,
      matchDate: data.matchDate.present ? data.matchDate.value : this.matchDate,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Matche(')
          ..write('id: $id, ')
          ..write('squadAId: $squadAId, ')
          ..write('squadBId: $squadBId, ')
          ..write('squadAName: $squadAName, ')
          ..write('squadBName: $squadBName, ')
          ..write('scoreA: $scoreA, ')
          ..write('scoreB: $scoreB, ')
          ..write('matchDate: $matchDate, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    squadAId,
    squadBId,
    squadAName,
    squadBName,
    scoreA,
    scoreB,
    matchDate,
    notes,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Matche &&
          other.id == this.id &&
          other.squadAId == this.squadAId &&
          other.squadBId == this.squadBId &&
          other.squadAName == this.squadAName &&
          other.squadBName == this.squadBName &&
          other.scoreA == this.scoreA &&
          other.scoreB == this.scoreB &&
          other.matchDate == this.matchDate &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class MatchesCompanion extends UpdateCompanion<Matche> {
  final Value<int> id;
  final Value<int?> squadAId;
  final Value<int?> squadBId;
  final Value<String> squadAName;
  final Value<String> squadBName;
  final Value<int> scoreA;
  final Value<int> scoreB;
  final Value<DateTime> matchDate;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  const MatchesCompanion({
    this.id = const Value.absent(),
    this.squadAId = const Value.absent(),
    this.squadBId = const Value.absent(),
    this.squadAName = const Value.absent(),
    this.squadBName = const Value.absent(),
    this.scoreA = const Value.absent(),
    this.scoreB = const Value.absent(),
    this.matchDate = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  MatchesCompanion.insert({
    this.id = const Value.absent(),
    this.squadAId = const Value.absent(),
    this.squadBId = const Value.absent(),
    this.squadAName = const Value.absent(),
    this.squadBName = const Value.absent(),
    this.scoreA = const Value.absent(),
    this.scoreB = const Value.absent(),
    required DateTime matchDate,
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : matchDate = Value(matchDate);
  static Insertable<Matche> custom({
    Expression<int>? id,
    Expression<int>? squadAId,
    Expression<int>? squadBId,
    Expression<String>? squadAName,
    Expression<String>? squadBName,
    Expression<int>? scoreA,
    Expression<int>? scoreB,
    Expression<DateTime>? matchDate,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (squadAId != null) 'squad_a_id': squadAId,
      if (squadBId != null) 'squad_b_id': squadBId,
      if (squadAName != null) 'squad_a_name': squadAName,
      if (squadBName != null) 'squad_b_name': squadBName,
      if (scoreA != null) 'score_a': scoreA,
      if (scoreB != null) 'score_b': scoreB,
      if (matchDate != null) 'match_date': matchDate,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  MatchesCompanion copyWith({
    Value<int>? id,
    Value<int?>? squadAId,
    Value<int?>? squadBId,
    Value<String>? squadAName,
    Value<String>? squadBName,
    Value<int>? scoreA,
    Value<int>? scoreB,
    Value<DateTime>? matchDate,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
  }) {
    return MatchesCompanion(
      id: id ?? this.id,
      squadAId: squadAId ?? this.squadAId,
      squadBId: squadBId ?? this.squadBId,
      squadAName: squadAName ?? this.squadAName,
      squadBName: squadBName ?? this.squadBName,
      scoreA: scoreA ?? this.scoreA,
      scoreB: scoreB ?? this.scoreB,
      matchDate: matchDate ?? this.matchDate,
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
    if (squadAId.present) {
      map['squad_a_id'] = Variable<int>(squadAId.value);
    }
    if (squadBId.present) {
      map['squad_b_id'] = Variable<int>(squadBId.value);
    }
    if (squadAName.present) {
      map['squad_a_name'] = Variable<String>(squadAName.value);
    }
    if (squadBName.present) {
      map['squad_b_name'] = Variable<String>(squadBName.value);
    }
    if (scoreA.present) {
      map['score_a'] = Variable<int>(scoreA.value);
    }
    if (scoreB.present) {
      map['score_b'] = Variable<int>(scoreB.value);
    }
    if (matchDate.present) {
      map['match_date'] = Variable<DateTime>(matchDate.value);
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
    return (StringBuffer('MatchesCompanion(')
          ..write('id: $id, ')
          ..write('squadAId: $squadAId, ')
          ..write('squadBId: $squadBId, ')
          ..write('squadAName: $squadAName, ')
          ..write('squadBName: $squadBName, ')
          ..write('scoreA: $scoreA, ')
          ..write('scoreB: $scoreB, ')
          ..write('matchDate: $matchDate, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $MatchPlayerStatsTable extends MatchPlayerStats
    with TableInfo<$MatchPlayerStatsTable, MatchPlayerStat> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MatchPlayerStatsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _matchIdMeta = const VerificationMeta(
    'matchId',
  );
  @override
  late final GeneratedColumn<int> matchId = GeneratedColumn<int>(
    'match_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES matches (id)',
    ),
  );
  static const VerificationMeta _playerIdMeta = const VerificationMeta(
    'playerId',
  );
  @override
  late final GeneratedColumn<int> playerId = GeneratedColumn<int>(
    'player_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES players (id)',
    ),
  );
  static const VerificationMeta _goalsMeta = const VerificationMeta('goals');
  @override
  late final GeneratedColumn<int> goals = GeneratedColumn<int>(
    'goals',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _assistsMeta = const VerificationMeta(
    'assists',
  );
  @override
  late final GeneratedColumn<int> assists = GeneratedColumn<int>(
    'assists',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _ratingMeta = const VerificationMeta('rating');
  @override
  late final GeneratedColumn<double> rating = GeneratedColumn<double>(
    'rating',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(5.0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    matchId,
    playerId,
    goals,
    assists,
    rating,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'match_player_stats';
  @override
  VerificationContext validateIntegrity(
    Insertable<MatchPlayerStat> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('match_id')) {
      context.handle(
        _matchIdMeta,
        matchId.isAcceptableOrUnknown(data['match_id']!, _matchIdMeta),
      );
    } else if (isInserting) {
      context.missing(_matchIdMeta);
    }
    if (data.containsKey('player_id')) {
      context.handle(
        _playerIdMeta,
        playerId.isAcceptableOrUnknown(data['player_id']!, _playerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_playerIdMeta);
    }
    if (data.containsKey('goals')) {
      context.handle(
        _goalsMeta,
        goals.isAcceptableOrUnknown(data['goals']!, _goalsMeta),
      );
    }
    if (data.containsKey('assists')) {
      context.handle(
        _assistsMeta,
        assists.isAcceptableOrUnknown(data['assists']!, _assistsMeta),
      );
    }
    if (data.containsKey('rating')) {
      context.handle(
        _ratingMeta,
        rating.isAcceptableOrUnknown(data['rating']!, _ratingMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MatchPlayerStat map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MatchPlayerStat(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      matchId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}match_id'],
      )!,
      playerId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}player_id'],
      )!,
      goals: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}goals'],
      )!,
      assists: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}assists'],
      )!,
      rating: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}rating'],
      )!,
    );
  }

  @override
  $MatchPlayerStatsTable createAlias(String alias) {
    return $MatchPlayerStatsTable(attachedDatabase, alias);
  }
}

class MatchPlayerStat extends DataClass implements Insertable<MatchPlayerStat> {
  final int id;
  final int matchId;
  final int playerId;
  final int goals;
  final int assists;
  final double rating;
  const MatchPlayerStat({
    required this.id,
    required this.matchId,
    required this.playerId,
    required this.goals,
    required this.assists,
    required this.rating,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['match_id'] = Variable<int>(matchId);
    map['player_id'] = Variable<int>(playerId);
    map['goals'] = Variable<int>(goals);
    map['assists'] = Variable<int>(assists);
    map['rating'] = Variable<double>(rating);
    return map;
  }

  MatchPlayerStatsCompanion toCompanion(bool nullToAbsent) {
    return MatchPlayerStatsCompanion(
      id: Value(id),
      matchId: Value(matchId),
      playerId: Value(playerId),
      goals: Value(goals),
      assists: Value(assists),
      rating: Value(rating),
    );
  }

  factory MatchPlayerStat.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MatchPlayerStat(
      id: serializer.fromJson<int>(json['id']),
      matchId: serializer.fromJson<int>(json['matchId']),
      playerId: serializer.fromJson<int>(json['playerId']),
      goals: serializer.fromJson<int>(json['goals']),
      assists: serializer.fromJson<int>(json['assists']),
      rating: serializer.fromJson<double>(json['rating']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'matchId': serializer.toJson<int>(matchId),
      'playerId': serializer.toJson<int>(playerId),
      'goals': serializer.toJson<int>(goals),
      'assists': serializer.toJson<int>(assists),
      'rating': serializer.toJson<double>(rating),
    };
  }

  MatchPlayerStat copyWith({
    int? id,
    int? matchId,
    int? playerId,
    int? goals,
    int? assists,
    double? rating,
  }) => MatchPlayerStat(
    id: id ?? this.id,
    matchId: matchId ?? this.matchId,
    playerId: playerId ?? this.playerId,
    goals: goals ?? this.goals,
    assists: assists ?? this.assists,
    rating: rating ?? this.rating,
  );
  MatchPlayerStat copyWithCompanion(MatchPlayerStatsCompanion data) {
    return MatchPlayerStat(
      id: data.id.present ? data.id.value : this.id,
      matchId: data.matchId.present ? data.matchId.value : this.matchId,
      playerId: data.playerId.present ? data.playerId.value : this.playerId,
      goals: data.goals.present ? data.goals.value : this.goals,
      assists: data.assists.present ? data.assists.value : this.assists,
      rating: data.rating.present ? data.rating.value : this.rating,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MatchPlayerStat(')
          ..write('id: $id, ')
          ..write('matchId: $matchId, ')
          ..write('playerId: $playerId, ')
          ..write('goals: $goals, ')
          ..write('assists: $assists, ')
          ..write('rating: $rating')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, matchId, playerId, goals, assists, rating);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MatchPlayerStat &&
          other.id == this.id &&
          other.matchId == this.matchId &&
          other.playerId == this.playerId &&
          other.goals == this.goals &&
          other.assists == this.assists &&
          other.rating == this.rating);
}

class MatchPlayerStatsCompanion extends UpdateCompanion<MatchPlayerStat> {
  final Value<int> id;
  final Value<int> matchId;
  final Value<int> playerId;
  final Value<int> goals;
  final Value<int> assists;
  final Value<double> rating;
  const MatchPlayerStatsCompanion({
    this.id = const Value.absent(),
    this.matchId = const Value.absent(),
    this.playerId = const Value.absent(),
    this.goals = const Value.absent(),
    this.assists = const Value.absent(),
    this.rating = const Value.absent(),
  });
  MatchPlayerStatsCompanion.insert({
    this.id = const Value.absent(),
    required int matchId,
    required int playerId,
    this.goals = const Value.absent(),
    this.assists = const Value.absent(),
    this.rating = const Value.absent(),
  }) : matchId = Value(matchId),
       playerId = Value(playerId);
  static Insertable<MatchPlayerStat> custom({
    Expression<int>? id,
    Expression<int>? matchId,
    Expression<int>? playerId,
    Expression<int>? goals,
    Expression<int>? assists,
    Expression<double>? rating,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (matchId != null) 'match_id': matchId,
      if (playerId != null) 'player_id': playerId,
      if (goals != null) 'goals': goals,
      if (assists != null) 'assists': assists,
      if (rating != null) 'rating': rating,
    });
  }

  MatchPlayerStatsCompanion copyWith({
    Value<int>? id,
    Value<int>? matchId,
    Value<int>? playerId,
    Value<int>? goals,
    Value<int>? assists,
    Value<double>? rating,
  }) {
    return MatchPlayerStatsCompanion(
      id: id ?? this.id,
      matchId: matchId ?? this.matchId,
      playerId: playerId ?? this.playerId,
      goals: goals ?? this.goals,
      assists: assists ?? this.assists,
      rating: rating ?? this.rating,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (matchId.present) {
      map['match_id'] = Variable<int>(matchId.value);
    }
    if (playerId.present) {
      map['player_id'] = Variable<int>(playerId.value);
    }
    if (goals.present) {
      map['goals'] = Variable<int>(goals.value);
    }
    if (assists.present) {
      map['assists'] = Variable<int>(assists.value);
    }
    if (rating.present) {
      map['rating'] = Variable<double>(rating.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MatchPlayerStatsCompanion(')
          ..write('id: $id, ')
          ..write('matchId: $matchId, ')
          ..write('playerId: $playerId, ')
          ..write('goals: $goals, ')
          ..write('assists: $assists, ')
          ..write('rating: $rating')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $PlayersTable players = $PlayersTable(this);
  late final $SquadsTable squads = $SquadsTable(this);
  late final $SquadPlayersTable squadPlayers = $SquadPlayersTable(this);
  late final $MatchesTable matches = $MatchesTable(this);
  late final $MatchPlayerStatsTable matchPlayerStats = $MatchPlayerStatsTable(
    this,
  );
  late final PlayerDao playerDao = PlayerDao(this as AppDatabase);
  late final SquadDao squadDao = SquadDao(this as AppDatabase);
  late final MatchDao matchDao = MatchDao(this as AppDatabase);
  late final StatsDao statsDao = StatsDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    players,
    squads,
    squadPlayers,
    matches,
    matchPlayerStats,
  ];
}

typedef $$PlayersTableCreateCompanionBuilder =
    PlayersCompanion Function({
      Value<int> id,
      required String name,
      Value<int?> jerseyNumber,
      Value<String> preferredPosition,
      Value<String?> phone,
      Value<double> overallRating,
      Value<int> totalMatches,
      Value<int> totalGoals,
      Value<int> totalAssists,
      Value<DateTime> createdAt,
    });
typedef $$PlayersTableUpdateCompanionBuilder =
    PlayersCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int?> jerseyNumber,
      Value<String> preferredPosition,
      Value<String?> phone,
      Value<double> overallRating,
      Value<int> totalMatches,
      Value<int> totalGoals,
      Value<int> totalAssists,
      Value<DateTime> createdAt,
    });

final class $$PlayersTableReferences
    extends BaseReferences<_$AppDatabase, $PlayersTable, Player> {
  $$PlayersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$SquadPlayersTable, List<SquadPlayer>>
  _squadPlayersRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.squadPlayers,
    aliasName: $_aliasNameGenerator(db.players.id, db.squadPlayers.playerId),
  );

  $$SquadPlayersTableProcessedTableManager get squadPlayersRefs {
    final manager = $$SquadPlayersTableTableManager(
      $_db,
      $_db.squadPlayers,
    ).filter((f) => f.playerId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_squadPlayersRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MatchPlayerStatsTable, List<MatchPlayerStat>>
  _matchPlayerStatsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.matchPlayerStats,
    aliasName: $_aliasNameGenerator(
      db.players.id,
      db.matchPlayerStats.playerId,
    ),
  );

  $$MatchPlayerStatsTableProcessedTableManager get matchPlayerStatsRefs {
    final manager = $$MatchPlayerStatsTableTableManager(
      $_db,
      $_db.matchPlayerStats,
    ).filter((f) => f.playerId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _matchPlayerStatsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PlayersTableFilterComposer
    extends Composer<_$AppDatabase, $PlayersTable> {
  $$PlayersTableFilterComposer({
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

  ColumnFilters<int> get jerseyNumber => $composableBuilder(
    column: $table.jerseyNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get preferredPosition => $composableBuilder(
    column: $table.preferredPosition,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get overallRating => $composableBuilder(
    column: $table.overallRating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalMatches => $composableBuilder(
    column: $table.totalMatches,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalGoals => $composableBuilder(
    column: $table.totalGoals,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalAssists => $composableBuilder(
    column: $table.totalAssists,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> squadPlayersRefs(
    Expression<bool> Function($$SquadPlayersTableFilterComposer f) f,
  ) {
    final $$SquadPlayersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.squadPlayers,
      getReferencedColumn: (t) => t.playerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SquadPlayersTableFilterComposer(
            $db: $db,
            $table: $db.squadPlayers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> matchPlayerStatsRefs(
    Expression<bool> Function($$MatchPlayerStatsTableFilterComposer f) f,
  ) {
    final $$MatchPlayerStatsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.matchPlayerStats,
      getReferencedColumn: (t) => t.playerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MatchPlayerStatsTableFilterComposer(
            $db: $db,
            $table: $db.matchPlayerStats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PlayersTableOrderingComposer
    extends Composer<_$AppDatabase, $PlayersTable> {
  $$PlayersTableOrderingComposer({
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

  ColumnOrderings<int> get jerseyNumber => $composableBuilder(
    column: $table.jerseyNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get preferredPosition => $composableBuilder(
    column: $table.preferredPosition,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get overallRating => $composableBuilder(
    column: $table.overallRating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalMatches => $composableBuilder(
    column: $table.totalMatches,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalGoals => $composableBuilder(
    column: $table.totalGoals,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalAssists => $composableBuilder(
    column: $table.totalAssists,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PlayersTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlayersTable> {
  $$PlayersTableAnnotationComposer({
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

  GeneratedColumn<int> get jerseyNumber => $composableBuilder(
    column: $table.jerseyNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get preferredPosition => $composableBuilder(
    column: $table.preferredPosition,
    builder: (column) => column,
  );

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<double> get overallRating => $composableBuilder(
    column: $table.overallRating,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalMatches => $composableBuilder(
    column: $table.totalMatches,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalGoals => $composableBuilder(
    column: $table.totalGoals,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalAssists => $composableBuilder(
    column: $table.totalAssists,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> squadPlayersRefs<T extends Object>(
    Expression<T> Function($$SquadPlayersTableAnnotationComposer a) f,
  ) {
    final $$SquadPlayersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.squadPlayers,
      getReferencedColumn: (t) => t.playerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SquadPlayersTableAnnotationComposer(
            $db: $db,
            $table: $db.squadPlayers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> matchPlayerStatsRefs<T extends Object>(
    Expression<T> Function($$MatchPlayerStatsTableAnnotationComposer a) f,
  ) {
    final $$MatchPlayerStatsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.matchPlayerStats,
      getReferencedColumn: (t) => t.playerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MatchPlayerStatsTableAnnotationComposer(
            $db: $db,
            $table: $db.matchPlayerStats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PlayersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PlayersTable,
          Player,
          $$PlayersTableFilterComposer,
          $$PlayersTableOrderingComposer,
          $$PlayersTableAnnotationComposer,
          $$PlayersTableCreateCompanionBuilder,
          $$PlayersTableUpdateCompanionBuilder,
          (Player, $$PlayersTableReferences),
          Player,
          PrefetchHooks Function({
            bool squadPlayersRefs,
            bool matchPlayerStatsRefs,
          })
        > {
  $$PlayersTableTableManager(_$AppDatabase db, $PlayersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlayersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlayersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlayersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int?> jerseyNumber = const Value.absent(),
                Value<String> preferredPosition = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<double> overallRating = const Value.absent(),
                Value<int> totalMatches = const Value.absent(),
                Value<int> totalGoals = const Value.absent(),
                Value<int> totalAssists = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => PlayersCompanion(
                id: id,
                name: name,
                jerseyNumber: jerseyNumber,
                preferredPosition: preferredPosition,
                phone: phone,
                overallRating: overallRating,
                totalMatches: totalMatches,
                totalGoals: totalGoals,
                totalAssists: totalAssists,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<int?> jerseyNumber = const Value.absent(),
                Value<String> preferredPosition = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<double> overallRating = const Value.absent(),
                Value<int> totalMatches = const Value.absent(),
                Value<int> totalGoals = const Value.absent(),
                Value<int> totalAssists = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => PlayersCompanion.insert(
                id: id,
                name: name,
                jerseyNumber: jerseyNumber,
                preferredPosition: preferredPosition,
                phone: phone,
                overallRating: overallRating,
                totalMatches: totalMatches,
                totalGoals: totalGoals,
                totalAssists: totalAssists,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PlayersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({squadPlayersRefs = false, matchPlayerStatsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (squadPlayersRefs) db.squadPlayers,
                    if (matchPlayerStatsRefs) db.matchPlayerStats,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (squadPlayersRefs)
                        await $_getPrefetchedData<
                          Player,
                          $PlayersTable,
                          SquadPlayer
                        >(
                          currentTable: table,
                          referencedTable: $$PlayersTableReferences
                              ._squadPlayersRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PlayersTableReferences(
                                db,
                                table,
                                p0,
                              ).squadPlayersRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.playerId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (matchPlayerStatsRefs)
                        await $_getPrefetchedData<
                          Player,
                          $PlayersTable,
                          MatchPlayerStat
                        >(
                          currentTable: table,
                          referencedTable: $$PlayersTableReferences
                              ._matchPlayerStatsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PlayersTableReferences(
                                db,
                                table,
                                p0,
                              ).matchPlayerStatsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.playerId == item.id,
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

typedef $$PlayersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PlayersTable,
      Player,
      $$PlayersTableFilterComposer,
      $$PlayersTableOrderingComposer,
      $$PlayersTableAnnotationComposer,
      $$PlayersTableCreateCompanionBuilder,
      $$PlayersTableUpdateCompanionBuilder,
      (Player, $$PlayersTableReferences),
      Player,
      PrefetchHooks Function({bool squadPlayersRefs, bool matchPlayerStatsRefs})
    >;
typedef $$SquadsTableCreateCompanionBuilder =
    SquadsCompanion Function({
      Value<int> id,
      required String name,
      required String formationType,
      required int pitchFormat,
      required int teamColorValue,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$SquadsTableUpdateCompanionBuilder =
    SquadsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> formationType,
      Value<int> pitchFormat,
      Value<int> teamColorValue,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$SquadsTableReferences
    extends BaseReferences<_$AppDatabase, $SquadsTable, Squad> {
  $$SquadsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$SquadPlayersTable, List<SquadPlayer>>
  _squadPlayersRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.squadPlayers,
    aliasName: $_aliasNameGenerator(db.squads.id, db.squadPlayers.squadId),
  );

  $$SquadPlayersTableProcessedTableManager get squadPlayersRefs {
    final manager = $$SquadPlayersTableTableManager(
      $_db,
      $_db.squadPlayers,
    ).filter((f) => f.squadId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_squadPlayersRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SquadsTableFilterComposer
    extends Composer<_$AppDatabase, $SquadsTable> {
  $$SquadsTableFilterComposer({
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

  ColumnFilters<String> get formationType => $composableBuilder(
    column: $table.formationType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pitchFormat => $composableBuilder(
    column: $table.pitchFormat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get teamColorValue => $composableBuilder(
    column: $table.teamColorValue,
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

  Expression<bool> squadPlayersRefs(
    Expression<bool> Function($$SquadPlayersTableFilterComposer f) f,
  ) {
    final $$SquadPlayersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.squadPlayers,
      getReferencedColumn: (t) => t.squadId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SquadPlayersTableFilterComposer(
            $db: $db,
            $table: $db.squadPlayers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SquadsTableOrderingComposer
    extends Composer<_$AppDatabase, $SquadsTable> {
  $$SquadsTableOrderingComposer({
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

  ColumnOrderings<String> get formationType => $composableBuilder(
    column: $table.formationType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pitchFormat => $composableBuilder(
    column: $table.pitchFormat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get teamColorValue => $composableBuilder(
    column: $table.teamColorValue,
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

class $$SquadsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SquadsTable> {
  $$SquadsTableAnnotationComposer({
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

  GeneratedColumn<String> get formationType => $composableBuilder(
    column: $table.formationType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get pitchFormat => $composableBuilder(
    column: $table.pitchFormat,
    builder: (column) => column,
  );

  GeneratedColumn<int> get teamColorValue => $composableBuilder(
    column: $table.teamColorValue,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> squadPlayersRefs<T extends Object>(
    Expression<T> Function($$SquadPlayersTableAnnotationComposer a) f,
  ) {
    final $$SquadPlayersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.squadPlayers,
      getReferencedColumn: (t) => t.squadId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SquadPlayersTableAnnotationComposer(
            $db: $db,
            $table: $db.squadPlayers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SquadsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SquadsTable,
          Squad,
          $$SquadsTableFilterComposer,
          $$SquadsTableOrderingComposer,
          $$SquadsTableAnnotationComposer,
          $$SquadsTableCreateCompanionBuilder,
          $$SquadsTableUpdateCompanionBuilder,
          (Squad, $$SquadsTableReferences),
          Squad,
          PrefetchHooks Function({bool squadPlayersRefs})
        > {
  $$SquadsTableTableManager(_$AppDatabase db, $SquadsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SquadsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SquadsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SquadsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> formationType = const Value.absent(),
                Value<int> pitchFormat = const Value.absent(),
                Value<int> teamColorValue = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => SquadsCompanion(
                id: id,
                name: name,
                formationType: formationType,
                pitchFormat: pitchFormat,
                teamColorValue: teamColorValue,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String formationType,
                required int pitchFormat,
                required int teamColorValue,
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => SquadsCompanion.insert(
                id: id,
                name: name,
                formationType: formationType,
                pitchFormat: pitchFormat,
                teamColorValue: teamColorValue,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$SquadsTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback: ({squadPlayersRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (squadPlayersRefs) db.squadPlayers],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (squadPlayersRefs)
                    await $_getPrefetchedData<Squad, $SquadsTable, SquadPlayer>(
                      currentTable: table,
                      referencedTable: $$SquadsTableReferences
                          ._squadPlayersRefsTable(db),
                      managerFromTypedResult: (p0) => $$SquadsTableReferences(
                        db,
                        table,
                        p0,
                      ).squadPlayersRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.squadId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$SquadsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SquadsTable,
      Squad,
      $$SquadsTableFilterComposer,
      $$SquadsTableOrderingComposer,
      $$SquadsTableAnnotationComposer,
      $$SquadsTableCreateCompanionBuilder,
      $$SquadsTableUpdateCompanionBuilder,
      (Squad, $$SquadsTableReferences),
      Squad,
      PrefetchHooks Function({bool squadPlayersRefs})
    >;
typedef $$SquadPlayersTableCreateCompanionBuilder =
    SquadPlayersCompanion Function({
      Value<int> id,
      required int squadId,
      required int playerId,
      required double positionX,
      required double positionY,
      required String assignedPosition,
    });
typedef $$SquadPlayersTableUpdateCompanionBuilder =
    SquadPlayersCompanion Function({
      Value<int> id,
      Value<int> squadId,
      Value<int> playerId,
      Value<double> positionX,
      Value<double> positionY,
      Value<String> assignedPosition,
    });

final class $$SquadPlayersTableReferences
    extends BaseReferences<_$AppDatabase, $SquadPlayersTable, SquadPlayer> {
  $$SquadPlayersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SquadsTable _squadIdTable(_$AppDatabase db) => db.squads.createAlias(
    $_aliasNameGenerator(db.squadPlayers.squadId, db.squads.id),
  );

  $$SquadsTableProcessedTableManager get squadId {
    final $_column = $_itemColumn<int>('squad_id')!;

    final manager = $$SquadsTableTableManager(
      $_db,
      $_db.squads,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_squadIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PlayersTable _playerIdTable(_$AppDatabase db) =>
      db.players.createAlias(
        $_aliasNameGenerator(db.squadPlayers.playerId, db.players.id),
      );

  $$PlayersTableProcessedTableManager get playerId {
    final $_column = $_itemColumn<int>('player_id')!;

    final manager = $$PlayersTableTableManager(
      $_db,
      $_db.players,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_playerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SquadPlayersTableFilterComposer
    extends Composer<_$AppDatabase, $SquadPlayersTable> {
  $$SquadPlayersTableFilterComposer({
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

  ColumnFilters<double> get positionX => $composableBuilder(
    column: $table.positionX,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get positionY => $composableBuilder(
    column: $table.positionY,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get assignedPosition => $composableBuilder(
    column: $table.assignedPosition,
    builder: (column) => ColumnFilters(column),
  );

  $$SquadsTableFilterComposer get squadId {
    final $$SquadsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.squadId,
      referencedTable: $db.squads,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SquadsTableFilterComposer(
            $db: $db,
            $table: $db.squads,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PlayersTableFilterComposer get playerId {
    final $$PlayersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.playerId,
      referencedTable: $db.players,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlayersTableFilterComposer(
            $db: $db,
            $table: $db.players,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SquadPlayersTableOrderingComposer
    extends Composer<_$AppDatabase, $SquadPlayersTable> {
  $$SquadPlayersTableOrderingComposer({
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

  ColumnOrderings<double> get positionX => $composableBuilder(
    column: $table.positionX,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get positionY => $composableBuilder(
    column: $table.positionY,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get assignedPosition => $composableBuilder(
    column: $table.assignedPosition,
    builder: (column) => ColumnOrderings(column),
  );

  $$SquadsTableOrderingComposer get squadId {
    final $$SquadsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.squadId,
      referencedTable: $db.squads,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SquadsTableOrderingComposer(
            $db: $db,
            $table: $db.squads,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PlayersTableOrderingComposer get playerId {
    final $$PlayersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.playerId,
      referencedTable: $db.players,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlayersTableOrderingComposer(
            $db: $db,
            $table: $db.players,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SquadPlayersTableAnnotationComposer
    extends Composer<_$AppDatabase, $SquadPlayersTable> {
  $$SquadPlayersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get positionX =>
      $composableBuilder(column: $table.positionX, builder: (column) => column);

  GeneratedColumn<double> get positionY =>
      $composableBuilder(column: $table.positionY, builder: (column) => column);

  GeneratedColumn<String> get assignedPosition => $composableBuilder(
    column: $table.assignedPosition,
    builder: (column) => column,
  );

  $$SquadsTableAnnotationComposer get squadId {
    final $$SquadsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.squadId,
      referencedTable: $db.squads,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SquadsTableAnnotationComposer(
            $db: $db,
            $table: $db.squads,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PlayersTableAnnotationComposer get playerId {
    final $$PlayersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.playerId,
      referencedTable: $db.players,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlayersTableAnnotationComposer(
            $db: $db,
            $table: $db.players,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SquadPlayersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SquadPlayersTable,
          SquadPlayer,
          $$SquadPlayersTableFilterComposer,
          $$SquadPlayersTableOrderingComposer,
          $$SquadPlayersTableAnnotationComposer,
          $$SquadPlayersTableCreateCompanionBuilder,
          $$SquadPlayersTableUpdateCompanionBuilder,
          (SquadPlayer, $$SquadPlayersTableReferences),
          SquadPlayer,
          PrefetchHooks Function({bool squadId, bool playerId})
        > {
  $$SquadPlayersTableTableManager(_$AppDatabase db, $SquadPlayersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SquadPlayersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SquadPlayersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SquadPlayersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> squadId = const Value.absent(),
                Value<int> playerId = const Value.absent(),
                Value<double> positionX = const Value.absent(),
                Value<double> positionY = const Value.absent(),
                Value<String> assignedPosition = const Value.absent(),
              }) => SquadPlayersCompanion(
                id: id,
                squadId: squadId,
                playerId: playerId,
                positionX: positionX,
                positionY: positionY,
                assignedPosition: assignedPosition,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int squadId,
                required int playerId,
                required double positionX,
                required double positionY,
                required String assignedPosition,
              }) => SquadPlayersCompanion.insert(
                id: id,
                squadId: squadId,
                playerId: playerId,
                positionX: positionX,
                positionY: positionY,
                assignedPosition: assignedPosition,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SquadPlayersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({squadId = false, playerId = false}) {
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
                    if (squadId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.squadId,
                                referencedTable: $$SquadPlayersTableReferences
                                    ._squadIdTable(db),
                                referencedColumn: $$SquadPlayersTableReferences
                                    ._squadIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (playerId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.playerId,
                                referencedTable: $$SquadPlayersTableReferences
                                    ._playerIdTable(db),
                                referencedColumn: $$SquadPlayersTableReferences
                                    ._playerIdTable(db)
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

typedef $$SquadPlayersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SquadPlayersTable,
      SquadPlayer,
      $$SquadPlayersTableFilterComposer,
      $$SquadPlayersTableOrderingComposer,
      $$SquadPlayersTableAnnotationComposer,
      $$SquadPlayersTableCreateCompanionBuilder,
      $$SquadPlayersTableUpdateCompanionBuilder,
      (SquadPlayer, $$SquadPlayersTableReferences),
      SquadPlayer,
      PrefetchHooks Function({bool squadId, bool playerId})
    >;
typedef $$MatchesTableCreateCompanionBuilder =
    MatchesCompanion Function({
      Value<int> id,
      Value<int?> squadAId,
      Value<int?> squadBId,
      Value<String> squadAName,
      Value<String> squadBName,
      Value<int> scoreA,
      Value<int> scoreB,
      required DateTime matchDate,
      Value<String?> notes,
      Value<DateTime> createdAt,
    });
typedef $$MatchesTableUpdateCompanionBuilder =
    MatchesCompanion Function({
      Value<int> id,
      Value<int?> squadAId,
      Value<int?> squadBId,
      Value<String> squadAName,
      Value<String> squadBName,
      Value<int> scoreA,
      Value<int> scoreB,
      Value<DateTime> matchDate,
      Value<String?> notes,
      Value<DateTime> createdAt,
    });

final class $$MatchesTableReferences
    extends BaseReferences<_$AppDatabase, $MatchesTable, Matche> {
  $$MatchesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SquadsTable _squadAIdTable(_$AppDatabase db) => db.squads.createAlias(
    $_aliasNameGenerator(db.matches.squadAId, db.squads.id),
  );

  $$SquadsTableProcessedTableManager? get squadAId {
    final $_column = $_itemColumn<int>('squad_a_id');
    if ($_column == null) return null;
    final manager = $$SquadsTableTableManager(
      $_db,
      $_db.squads,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_squadAIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SquadsTable _squadBIdTable(_$AppDatabase db) => db.squads.createAlias(
    $_aliasNameGenerator(db.matches.squadBId, db.squads.id),
  );

  $$SquadsTableProcessedTableManager? get squadBId {
    final $_column = $_itemColumn<int>('squad_b_id');
    if ($_column == null) return null;
    final manager = $$SquadsTableTableManager(
      $_db,
      $_db.squads,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_squadBIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$MatchPlayerStatsTable, List<MatchPlayerStat>>
  _matchPlayerStatsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.matchPlayerStats,
    aliasName: $_aliasNameGenerator(db.matches.id, db.matchPlayerStats.matchId),
  );

  $$MatchPlayerStatsTableProcessedTableManager get matchPlayerStatsRefs {
    final manager = $$MatchPlayerStatsTableTableManager(
      $_db,
      $_db.matchPlayerStats,
    ).filter((f) => f.matchId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _matchPlayerStatsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MatchesTableFilterComposer
    extends Composer<_$AppDatabase, $MatchesTable> {
  $$MatchesTableFilterComposer({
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

  ColumnFilters<String> get squadAName => $composableBuilder(
    column: $table.squadAName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get squadBName => $composableBuilder(
    column: $table.squadBName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get scoreA => $composableBuilder(
    column: $table.scoreA,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get scoreB => $composableBuilder(
    column: $table.scoreB,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get matchDate => $composableBuilder(
    column: $table.matchDate,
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

  $$SquadsTableFilterComposer get squadAId {
    final $$SquadsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.squadAId,
      referencedTable: $db.squads,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SquadsTableFilterComposer(
            $db: $db,
            $table: $db.squads,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SquadsTableFilterComposer get squadBId {
    final $$SquadsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.squadBId,
      referencedTable: $db.squads,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SquadsTableFilterComposer(
            $db: $db,
            $table: $db.squads,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> matchPlayerStatsRefs(
    Expression<bool> Function($$MatchPlayerStatsTableFilterComposer f) f,
  ) {
    final $$MatchPlayerStatsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.matchPlayerStats,
      getReferencedColumn: (t) => t.matchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MatchPlayerStatsTableFilterComposer(
            $db: $db,
            $table: $db.matchPlayerStats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MatchesTableOrderingComposer
    extends Composer<_$AppDatabase, $MatchesTable> {
  $$MatchesTableOrderingComposer({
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

  ColumnOrderings<String> get squadAName => $composableBuilder(
    column: $table.squadAName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get squadBName => $composableBuilder(
    column: $table.squadBName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get scoreA => $composableBuilder(
    column: $table.scoreA,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get scoreB => $composableBuilder(
    column: $table.scoreB,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get matchDate => $composableBuilder(
    column: $table.matchDate,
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

  $$SquadsTableOrderingComposer get squadAId {
    final $$SquadsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.squadAId,
      referencedTable: $db.squads,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SquadsTableOrderingComposer(
            $db: $db,
            $table: $db.squads,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SquadsTableOrderingComposer get squadBId {
    final $$SquadsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.squadBId,
      referencedTable: $db.squads,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SquadsTableOrderingComposer(
            $db: $db,
            $table: $db.squads,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MatchesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MatchesTable> {
  $$MatchesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get squadAName => $composableBuilder(
    column: $table.squadAName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get squadBName => $composableBuilder(
    column: $table.squadBName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get scoreA =>
      $composableBuilder(column: $table.scoreA, builder: (column) => column);

  GeneratedColumn<int> get scoreB =>
      $composableBuilder(column: $table.scoreB, builder: (column) => column);

  GeneratedColumn<DateTime> get matchDate =>
      $composableBuilder(column: $table.matchDate, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$SquadsTableAnnotationComposer get squadAId {
    final $$SquadsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.squadAId,
      referencedTable: $db.squads,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SquadsTableAnnotationComposer(
            $db: $db,
            $table: $db.squads,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SquadsTableAnnotationComposer get squadBId {
    final $$SquadsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.squadBId,
      referencedTable: $db.squads,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SquadsTableAnnotationComposer(
            $db: $db,
            $table: $db.squads,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> matchPlayerStatsRefs<T extends Object>(
    Expression<T> Function($$MatchPlayerStatsTableAnnotationComposer a) f,
  ) {
    final $$MatchPlayerStatsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.matchPlayerStats,
      getReferencedColumn: (t) => t.matchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MatchPlayerStatsTableAnnotationComposer(
            $db: $db,
            $table: $db.matchPlayerStats,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MatchesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MatchesTable,
          Matche,
          $$MatchesTableFilterComposer,
          $$MatchesTableOrderingComposer,
          $$MatchesTableAnnotationComposer,
          $$MatchesTableCreateCompanionBuilder,
          $$MatchesTableUpdateCompanionBuilder,
          (Matche, $$MatchesTableReferences),
          Matche,
          PrefetchHooks Function({
            bool squadAId,
            bool squadBId,
            bool matchPlayerStatsRefs,
          })
        > {
  $$MatchesTableTableManager(_$AppDatabase db, $MatchesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MatchesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MatchesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MatchesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> squadAId = const Value.absent(),
                Value<int?> squadBId = const Value.absent(),
                Value<String> squadAName = const Value.absent(),
                Value<String> squadBName = const Value.absent(),
                Value<int> scoreA = const Value.absent(),
                Value<int> scoreB = const Value.absent(),
                Value<DateTime> matchDate = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => MatchesCompanion(
                id: id,
                squadAId: squadAId,
                squadBId: squadBId,
                squadAName: squadAName,
                squadBName: squadBName,
                scoreA: scoreA,
                scoreB: scoreB,
                matchDate: matchDate,
                notes: notes,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> squadAId = const Value.absent(),
                Value<int?> squadBId = const Value.absent(),
                Value<String> squadAName = const Value.absent(),
                Value<String> squadBName = const Value.absent(),
                Value<int> scoreA = const Value.absent(),
                Value<int> scoreB = const Value.absent(),
                required DateTime matchDate,
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => MatchesCompanion.insert(
                id: id,
                squadAId: squadAId,
                squadBId: squadBId,
                squadAName: squadAName,
                squadBName: squadBName,
                scoreA: scoreA,
                scoreB: scoreB,
                matchDate: matchDate,
                notes: notes,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$MatchesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                squadAId = false,
                squadBId = false,
                matchPlayerStatsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (matchPlayerStatsRefs) db.matchPlayerStats,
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
                        if (squadAId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.squadAId,
                                    referencedTable: $$MatchesTableReferences
                                        ._squadAIdTable(db),
                                    referencedColumn: $$MatchesTableReferences
                                        ._squadAIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }
                        if (squadBId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.squadBId,
                                    referencedTable: $$MatchesTableReferences
                                        ._squadBIdTable(db),
                                    referencedColumn: $$MatchesTableReferences
                                        ._squadBIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (matchPlayerStatsRefs)
                        await $_getPrefetchedData<
                          Matche,
                          $MatchesTable,
                          MatchPlayerStat
                        >(
                          currentTable: table,
                          referencedTable: $$MatchesTableReferences
                              ._matchPlayerStatsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MatchesTableReferences(
                                db,
                                table,
                                p0,
                              ).matchPlayerStatsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.matchId == item.id,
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

typedef $$MatchesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MatchesTable,
      Matche,
      $$MatchesTableFilterComposer,
      $$MatchesTableOrderingComposer,
      $$MatchesTableAnnotationComposer,
      $$MatchesTableCreateCompanionBuilder,
      $$MatchesTableUpdateCompanionBuilder,
      (Matche, $$MatchesTableReferences),
      Matche,
      PrefetchHooks Function({
        bool squadAId,
        bool squadBId,
        bool matchPlayerStatsRefs,
      })
    >;
typedef $$MatchPlayerStatsTableCreateCompanionBuilder =
    MatchPlayerStatsCompanion Function({
      Value<int> id,
      required int matchId,
      required int playerId,
      Value<int> goals,
      Value<int> assists,
      Value<double> rating,
    });
typedef $$MatchPlayerStatsTableUpdateCompanionBuilder =
    MatchPlayerStatsCompanion Function({
      Value<int> id,
      Value<int> matchId,
      Value<int> playerId,
      Value<int> goals,
      Value<int> assists,
      Value<double> rating,
    });

final class $$MatchPlayerStatsTableReferences
    extends
        BaseReferences<_$AppDatabase, $MatchPlayerStatsTable, MatchPlayerStat> {
  $$MatchPlayerStatsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $MatchesTable _matchIdTable(_$AppDatabase db) =>
      db.matches.createAlias(
        $_aliasNameGenerator(db.matchPlayerStats.matchId, db.matches.id),
      );

  $$MatchesTableProcessedTableManager get matchId {
    final $_column = $_itemColumn<int>('match_id')!;

    final manager = $$MatchesTableTableManager(
      $_db,
      $_db.matches,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_matchIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PlayersTable _playerIdTable(_$AppDatabase db) =>
      db.players.createAlias(
        $_aliasNameGenerator(db.matchPlayerStats.playerId, db.players.id),
      );

  $$PlayersTableProcessedTableManager get playerId {
    final $_column = $_itemColumn<int>('player_id')!;

    final manager = $$PlayersTableTableManager(
      $_db,
      $_db.players,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_playerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MatchPlayerStatsTableFilterComposer
    extends Composer<_$AppDatabase, $MatchPlayerStatsTable> {
  $$MatchPlayerStatsTableFilterComposer({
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

  ColumnFilters<int> get goals => $composableBuilder(
    column: $table.goals,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get assists => $composableBuilder(
    column: $table.assists,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnFilters(column),
  );

  $$MatchesTableFilterComposer get matchId {
    final $$MatchesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.matchId,
      referencedTable: $db.matches,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MatchesTableFilterComposer(
            $db: $db,
            $table: $db.matches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PlayersTableFilterComposer get playerId {
    final $$PlayersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.playerId,
      referencedTable: $db.players,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlayersTableFilterComposer(
            $db: $db,
            $table: $db.players,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MatchPlayerStatsTableOrderingComposer
    extends Composer<_$AppDatabase, $MatchPlayerStatsTable> {
  $$MatchPlayerStatsTableOrderingComposer({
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

  ColumnOrderings<int> get goals => $composableBuilder(
    column: $table.goals,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get assists => $composableBuilder(
    column: $table.assists,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnOrderings(column),
  );

  $$MatchesTableOrderingComposer get matchId {
    final $$MatchesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.matchId,
      referencedTable: $db.matches,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MatchesTableOrderingComposer(
            $db: $db,
            $table: $db.matches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PlayersTableOrderingComposer get playerId {
    final $$PlayersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.playerId,
      referencedTable: $db.players,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlayersTableOrderingComposer(
            $db: $db,
            $table: $db.players,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MatchPlayerStatsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MatchPlayerStatsTable> {
  $$MatchPlayerStatsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get goals =>
      $composableBuilder(column: $table.goals, builder: (column) => column);

  GeneratedColumn<int> get assists =>
      $composableBuilder(column: $table.assists, builder: (column) => column);

  GeneratedColumn<double> get rating =>
      $composableBuilder(column: $table.rating, builder: (column) => column);

  $$MatchesTableAnnotationComposer get matchId {
    final $$MatchesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.matchId,
      referencedTable: $db.matches,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MatchesTableAnnotationComposer(
            $db: $db,
            $table: $db.matches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PlayersTableAnnotationComposer get playerId {
    final $$PlayersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.playerId,
      referencedTable: $db.players,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlayersTableAnnotationComposer(
            $db: $db,
            $table: $db.players,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MatchPlayerStatsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MatchPlayerStatsTable,
          MatchPlayerStat,
          $$MatchPlayerStatsTableFilterComposer,
          $$MatchPlayerStatsTableOrderingComposer,
          $$MatchPlayerStatsTableAnnotationComposer,
          $$MatchPlayerStatsTableCreateCompanionBuilder,
          $$MatchPlayerStatsTableUpdateCompanionBuilder,
          (MatchPlayerStat, $$MatchPlayerStatsTableReferences),
          MatchPlayerStat,
          PrefetchHooks Function({bool matchId, bool playerId})
        > {
  $$MatchPlayerStatsTableTableManager(
    _$AppDatabase db,
    $MatchPlayerStatsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MatchPlayerStatsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MatchPlayerStatsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MatchPlayerStatsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> matchId = const Value.absent(),
                Value<int> playerId = const Value.absent(),
                Value<int> goals = const Value.absent(),
                Value<int> assists = const Value.absent(),
                Value<double> rating = const Value.absent(),
              }) => MatchPlayerStatsCompanion(
                id: id,
                matchId: matchId,
                playerId: playerId,
                goals: goals,
                assists: assists,
                rating: rating,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int matchId,
                required int playerId,
                Value<int> goals = const Value.absent(),
                Value<int> assists = const Value.absent(),
                Value<double> rating = const Value.absent(),
              }) => MatchPlayerStatsCompanion.insert(
                id: id,
                matchId: matchId,
                playerId: playerId,
                goals: goals,
                assists: assists,
                rating: rating,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$MatchPlayerStatsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({matchId = false, playerId = false}) {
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
                    if (matchId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.matchId,
                                referencedTable:
                                    $$MatchPlayerStatsTableReferences
                                        ._matchIdTable(db),
                                referencedColumn:
                                    $$MatchPlayerStatsTableReferences
                                        ._matchIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (playerId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.playerId,
                                referencedTable:
                                    $$MatchPlayerStatsTableReferences
                                        ._playerIdTable(db),
                                referencedColumn:
                                    $$MatchPlayerStatsTableReferences
                                        ._playerIdTable(db)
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

typedef $$MatchPlayerStatsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MatchPlayerStatsTable,
      MatchPlayerStat,
      $$MatchPlayerStatsTableFilterComposer,
      $$MatchPlayerStatsTableOrderingComposer,
      $$MatchPlayerStatsTableAnnotationComposer,
      $$MatchPlayerStatsTableCreateCompanionBuilder,
      $$MatchPlayerStatsTableUpdateCompanionBuilder,
      (MatchPlayerStat, $$MatchPlayerStatsTableReferences),
      MatchPlayerStat,
      PrefetchHooks Function({bool matchId, bool playerId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$PlayersTableTableManager get players =>
      $$PlayersTableTableManager(_db, _db.players);
  $$SquadsTableTableManager get squads =>
      $$SquadsTableTableManager(_db, _db.squads);
  $$SquadPlayersTableTableManager get squadPlayers =>
      $$SquadPlayersTableTableManager(_db, _db.squadPlayers);
  $$MatchesTableTableManager get matches =>
      $$MatchesTableTableManager(_db, _db.matches);
  $$MatchPlayerStatsTableTableManager get matchPlayerStats =>
      $$MatchPlayerStatsTableTableManager(_db, _db.matchPlayerStats);
}
