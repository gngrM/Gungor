// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'match_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MatchModel {

 int get id; int? get squadAId; int? get squadBId; String get squadAName; String get squadBName; int get scoreA; int get scoreB; DateTime get matchDate; String? get notes; List<MatchPlayerStatModel> get playerStats; DateTime? get createdAt;
/// Create a copy of MatchModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MatchModelCopyWith<MatchModel> get copyWith => _$MatchModelCopyWithImpl<MatchModel>(this as MatchModel, _$identity);

  /// Serializes this MatchModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MatchModel&&(identical(other.id, id) || other.id == id)&&(identical(other.squadAId, squadAId) || other.squadAId == squadAId)&&(identical(other.squadBId, squadBId) || other.squadBId == squadBId)&&(identical(other.squadAName, squadAName) || other.squadAName == squadAName)&&(identical(other.squadBName, squadBName) || other.squadBName == squadBName)&&(identical(other.scoreA, scoreA) || other.scoreA == scoreA)&&(identical(other.scoreB, scoreB) || other.scoreB == scoreB)&&(identical(other.matchDate, matchDate) || other.matchDate == matchDate)&&(identical(other.notes, notes) || other.notes == notes)&&const DeepCollectionEquality().equals(other.playerStats, playerStats)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,squadAId,squadBId,squadAName,squadBName,scoreA,scoreB,matchDate,notes,const DeepCollectionEquality().hash(playerStats),createdAt);

@override
String toString() {
  return 'MatchModel(id: $id, squadAId: $squadAId, squadBId: $squadBId, squadAName: $squadAName, squadBName: $squadBName, scoreA: $scoreA, scoreB: $scoreB, matchDate: $matchDate, notes: $notes, playerStats: $playerStats, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $MatchModelCopyWith<$Res>  {
  factory $MatchModelCopyWith(MatchModel value, $Res Function(MatchModel) _then) = _$MatchModelCopyWithImpl;
@useResult
$Res call({
 int id, int? squadAId, int? squadBId, String squadAName, String squadBName, int scoreA, int scoreB, DateTime matchDate, String? notes, List<MatchPlayerStatModel> playerStats, DateTime? createdAt
});




}
/// @nodoc
class _$MatchModelCopyWithImpl<$Res>
    implements $MatchModelCopyWith<$Res> {
  _$MatchModelCopyWithImpl(this._self, this._then);

  final MatchModel _self;
  final $Res Function(MatchModel) _then;

/// Create a copy of MatchModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? squadAId = freezed,Object? squadBId = freezed,Object? squadAName = null,Object? squadBName = null,Object? scoreA = null,Object? scoreB = null,Object? matchDate = null,Object? notes = freezed,Object? playerStats = null,Object? createdAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,squadAId: freezed == squadAId ? _self.squadAId : squadAId // ignore: cast_nullable_to_non_nullable
as int?,squadBId: freezed == squadBId ? _self.squadBId : squadBId // ignore: cast_nullable_to_non_nullable
as int?,squadAName: null == squadAName ? _self.squadAName : squadAName // ignore: cast_nullable_to_non_nullable
as String,squadBName: null == squadBName ? _self.squadBName : squadBName // ignore: cast_nullable_to_non_nullable
as String,scoreA: null == scoreA ? _self.scoreA : scoreA // ignore: cast_nullable_to_non_nullable
as int,scoreB: null == scoreB ? _self.scoreB : scoreB // ignore: cast_nullable_to_non_nullable
as int,matchDate: null == matchDate ? _self.matchDate : matchDate // ignore: cast_nullable_to_non_nullable
as DateTime,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,playerStats: null == playerStats ? _self.playerStats : playerStats // ignore: cast_nullable_to_non_nullable
as List<MatchPlayerStatModel>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [MatchModel].
extension MatchModelPatterns on MatchModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MatchModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MatchModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MatchModel value)  $default,){
final _that = this;
switch (_that) {
case _MatchModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MatchModel value)?  $default,){
final _that = this;
switch (_that) {
case _MatchModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int? squadAId,  int? squadBId,  String squadAName,  String squadBName,  int scoreA,  int scoreB,  DateTime matchDate,  String? notes,  List<MatchPlayerStatModel> playerStats,  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MatchModel() when $default != null:
return $default(_that.id,_that.squadAId,_that.squadBId,_that.squadAName,_that.squadBName,_that.scoreA,_that.scoreB,_that.matchDate,_that.notes,_that.playerStats,_that.createdAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int? squadAId,  int? squadBId,  String squadAName,  String squadBName,  int scoreA,  int scoreB,  DateTime matchDate,  String? notes,  List<MatchPlayerStatModel> playerStats,  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _MatchModel():
return $default(_that.id,_that.squadAId,_that.squadBId,_that.squadAName,_that.squadBName,_that.scoreA,_that.scoreB,_that.matchDate,_that.notes,_that.playerStats,_that.createdAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int? squadAId,  int? squadBId,  String squadAName,  String squadBName,  int scoreA,  int scoreB,  DateTime matchDate,  String? notes,  List<MatchPlayerStatModel> playerStats,  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _MatchModel() when $default != null:
return $default(_that.id,_that.squadAId,_that.squadBId,_that.squadAName,_that.squadBName,_that.scoreA,_that.scoreB,_that.matchDate,_that.notes,_that.playerStats,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MatchModel implements MatchModel {
  const _MatchModel({required this.id, this.squadAId, this.squadBId, this.squadAName = 'Takim A', this.squadBName = 'Takim B', this.scoreA = 0, this.scoreB = 0, required this.matchDate, this.notes, final  List<MatchPlayerStatModel> playerStats = const [], this.createdAt}): _playerStats = playerStats;
  factory _MatchModel.fromJson(Map<String, dynamic> json) => _$MatchModelFromJson(json);

@override final  int id;
@override final  int? squadAId;
@override final  int? squadBId;
@override@JsonKey() final  String squadAName;
@override@JsonKey() final  String squadBName;
@override@JsonKey() final  int scoreA;
@override@JsonKey() final  int scoreB;
@override final  DateTime matchDate;
@override final  String? notes;
 final  List<MatchPlayerStatModel> _playerStats;
@override@JsonKey() List<MatchPlayerStatModel> get playerStats {
  if (_playerStats is EqualUnmodifiableListView) return _playerStats;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_playerStats);
}

@override final  DateTime? createdAt;

/// Create a copy of MatchModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MatchModelCopyWith<_MatchModel> get copyWith => __$MatchModelCopyWithImpl<_MatchModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MatchModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MatchModel&&(identical(other.id, id) || other.id == id)&&(identical(other.squadAId, squadAId) || other.squadAId == squadAId)&&(identical(other.squadBId, squadBId) || other.squadBId == squadBId)&&(identical(other.squadAName, squadAName) || other.squadAName == squadAName)&&(identical(other.squadBName, squadBName) || other.squadBName == squadBName)&&(identical(other.scoreA, scoreA) || other.scoreA == scoreA)&&(identical(other.scoreB, scoreB) || other.scoreB == scoreB)&&(identical(other.matchDate, matchDate) || other.matchDate == matchDate)&&(identical(other.notes, notes) || other.notes == notes)&&const DeepCollectionEquality().equals(other._playerStats, _playerStats)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,squadAId,squadBId,squadAName,squadBName,scoreA,scoreB,matchDate,notes,const DeepCollectionEquality().hash(_playerStats),createdAt);

@override
String toString() {
  return 'MatchModel(id: $id, squadAId: $squadAId, squadBId: $squadBId, squadAName: $squadAName, squadBName: $squadBName, scoreA: $scoreA, scoreB: $scoreB, matchDate: $matchDate, notes: $notes, playerStats: $playerStats, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$MatchModelCopyWith<$Res> implements $MatchModelCopyWith<$Res> {
  factory _$MatchModelCopyWith(_MatchModel value, $Res Function(_MatchModel) _then) = __$MatchModelCopyWithImpl;
@override @useResult
$Res call({
 int id, int? squadAId, int? squadBId, String squadAName, String squadBName, int scoreA, int scoreB, DateTime matchDate, String? notes, List<MatchPlayerStatModel> playerStats, DateTime? createdAt
});




}
/// @nodoc
class __$MatchModelCopyWithImpl<$Res>
    implements _$MatchModelCopyWith<$Res> {
  __$MatchModelCopyWithImpl(this._self, this._then);

  final _MatchModel _self;
  final $Res Function(_MatchModel) _then;

/// Create a copy of MatchModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? squadAId = freezed,Object? squadBId = freezed,Object? squadAName = null,Object? squadBName = null,Object? scoreA = null,Object? scoreB = null,Object? matchDate = null,Object? notes = freezed,Object? playerStats = null,Object? createdAt = freezed,}) {
  return _then(_MatchModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,squadAId: freezed == squadAId ? _self.squadAId : squadAId // ignore: cast_nullable_to_non_nullable
as int?,squadBId: freezed == squadBId ? _self.squadBId : squadBId // ignore: cast_nullable_to_non_nullable
as int?,squadAName: null == squadAName ? _self.squadAName : squadAName // ignore: cast_nullable_to_non_nullable
as String,squadBName: null == squadBName ? _self.squadBName : squadBName // ignore: cast_nullable_to_non_nullable
as String,scoreA: null == scoreA ? _self.scoreA : scoreA // ignore: cast_nullable_to_non_nullable
as int,scoreB: null == scoreB ? _self.scoreB : scoreB // ignore: cast_nullable_to_non_nullable
as int,matchDate: null == matchDate ? _self.matchDate : matchDate // ignore: cast_nullable_to_non_nullable
as DateTime,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,playerStats: null == playerStats ? _self._playerStats : playerStats // ignore: cast_nullable_to_non_nullable
as List<MatchPlayerStatModel>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$MatchPlayerStatModel {

 int get id; int get matchId; int get playerId; int get goals; int get assists; double get rating; PlayerModel? get player;
/// Create a copy of MatchPlayerStatModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MatchPlayerStatModelCopyWith<MatchPlayerStatModel> get copyWith => _$MatchPlayerStatModelCopyWithImpl<MatchPlayerStatModel>(this as MatchPlayerStatModel, _$identity);

  /// Serializes this MatchPlayerStatModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MatchPlayerStatModel&&(identical(other.id, id) || other.id == id)&&(identical(other.matchId, matchId) || other.matchId == matchId)&&(identical(other.playerId, playerId) || other.playerId == playerId)&&(identical(other.goals, goals) || other.goals == goals)&&(identical(other.assists, assists) || other.assists == assists)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.player, player) || other.player == player));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,matchId,playerId,goals,assists,rating,player);

@override
String toString() {
  return 'MatchPlayerStatModel(id: $id, matchId: $matchId, playerId: $playerId, goals: $goals, assists: $assists, rating: $rating, player: $player)';
}


}

/// @nodoc
abstract mixin class $MatchPlayerStatModelCopyWith<$Res>  {
  factory $MatchPlayerStatModelCopyWith(MatchPlayerStatModel value, $Res Function(MatchPlayerStatModel) _then) = _$MatchPlayerStatModelCopyWithImpl;
@useResult
$Res call({
 int id, int matchId, int playerId, int goals, int assists, double rating, PlayerModel? player
});


$PlayerModelCopyWith<$Res>? get player;

}
/// @nodoc
class _$MatchPlayerStatModelCopyWithImpl<$Res>
    implements $MatchPlayerStatModelCopyWith<$Res> {
  _$MatchPlayerStatModelCopyWithImpl(this._self, this._then);

  final MatchPlayerStatModel _self;
  final $Res Function(MatchPlayerStatModel) _then;

/// Create a copy of MatchPlayerStatModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? matchId = null,Object? playerId = null,Object? goals = null,Object? assists = null,Object? rating = null,Object? player = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,matchId: null == matchId ? _self.matchId : matchId // ignore: cast_nullable_to_non_nullable
as int,playerId: null == playerId ? _self.playerId : playerId // ignore: cast_nullable_to_non_nullable
as int,goals: null == goals ? _self.goals : goals // ignore: cast_nullable_to_non_nullable
as int,assists: null == assists ? _self.assists : assists // ignore: cast_nullable_to_non_nullable
as int,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,player: freezed == player ? _self.player : player // ignore: cast_nullable_to_non_nullable
as PlayerModel?,
  ));
}
/// Create a copy of MatchPlayerStatModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlayerModelCopyWith<$Res>? get player {
    if (_self.player == null) {
    return null;
  }

  return $PlayerModelCopyWith<$Res>(_self.player!, (value) {
    return _then(_self.copyWith(player: value));
  });
}
}


/// Adds pattern-matching-related methods to [MatchPlayerStatModel].
extension MatchPlayerStatModelPatterns on MatchPlayerStatModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MatchPlayerStatModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MatchPlayerStatModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MatchPlayerStatModel value)  $default,){
final _that = this;
switch (_that) {
case _MatchPlayerStatModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MatchPlayerStatModel value)?  $default,){
final _that = this;
switch (_that) {
case _MatchPlayerStatModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int matchId,  int playerId,  int goals,  int assists,  double rating,  PlayerModel? player)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MatchPlayerStatModel() when $default != null:
return $default(_that.id,_that.matchId,_that.playerId,_that.goals,_that.assists,_that.rating,_that.player);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int matchId,  int playerId,  int goals,  int assists,  double rating,  PlayerModel? player)  $default,) {final _that = this;
switch (_that) {
case _MatchPlayerStatModel():
return $default(_that.id,_that.matchId,_that.playerId,_that.goals,_that.assists,_that.rating,_that.player);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int matchId,  int playerId,  int goals,  int assists,  double rating,  PlayerModel? player)?  $default,) {final _that = this;
switch (_that) {
case _MatchPlayerStatModel() when $default != null:
return $default(_that.id,_that.matchId,_that.playerId,_that.goals,_that.assists,_that.rating,_that.player);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MatchPlayerStatModel implements MatchPlayerStatModel {
  const _MatchPlayerStatModel({required this.id, required this.matchId, required this.playerId, this.goals = 0, this.assists = 0, this.rating = 5.0, this.player});
  factory _MatchPlayerStatModel.fromJson(Map<String, dynamic> json) => _$MatchPlayerStatModelFromJson(json);

@override final  int id;
@override final  int matchId;
@override final  int playerId;
@override@JsonKey() final  int goals;
@override@JsonKey() final  int assists;
@override@JsonKey() final  double rating;
@override final  PlayerModel? player;

/// Create a copy of MatchPlayerStatModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MatchPlayerStatModelCopyWith<_MatchPlayerStatModel> get copyWith => __$MatchPlayerStatModelCopyWithImpl<_MatchPlayerStatModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MatchPlayerStatModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MatchPlayerStatModel&&(identical(other.id, id) || other.id == id)&&(identical(other.matchId, matchId) || other.matchId == matchId)&&(identical(other.playerId, playerId) || other.playerId == playerId)&&(identical(other.goals, goals) || other.goals == goals)&&(identical(other.assists, assists) || other.assists == assists)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.player, player) || other.player == player));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,matchId,playerId,goals,assists,rating,player);

@override
String toString() {
  return 'MatchPlayerStatModel(id: $id, matchId: $matchId, playerId: $playerId, goals: $goals, assists: $assists, rating: $rating, player: $player)';
}


}

/// @nodoc
abstract mixin class _$MatchPlayerStatModelCopyWith<$Res> implements $MatchPlayerStatModelCopyWith<$Res> {
  factory _$MatchPlayerStatModelCopyWith(_MatchPlayerStatModel value, $Res Function(_MatchPlayerStatModel) _then) = __$MatchPlayerStatModelCopyWithImpl;
@override @useResult
$Res call({
 int id, int matchId, int playerId, int goals, int assists, double rating, PlayerModel? player
});


@override $PlayerModelCopyWith<$Res>? get player;

}
/// @nodoc
class __$MatchPlayerStatModelCopyWithImpl<$Res>
    implements _$MatchPlayerStatModelCopyWith<$Res> {
  __$MatchPlayerStatModelCopyWithImpl(this._self, this._then);

  final _MatchPlayerStatModel _self;
  final $Res Function(_MatchPlayerStatModel) _then;

/// Create a copy of MatchPlayerStatModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? matchId = null,Object? playerId = null,Object? goals = null,Object? assists = null,Object? rating = null,Object? player = freezed,}) {
  return _then(_MatchPlayerStatModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,matchId: null == matchId ? _self.matchId : matchId // ignore: cast_nullable_to_non_nullable
as int,playerId: null == playerId ? _self.playerId : playerId // ignore: cast_nullable_to_non_nullable
as int,goals: null == goals ? _self.goals : goals // ignore: cast_nullable_to_non_nullable
as int,assists: null == assists ? _self.assists : assists // ignore: cast_nullable_to_non_nullable
as int,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,player: freezed == player ? _self.player : player // ignore: cast_nullable_to_non_nullable
as PlayerModel?,
  ));
}

/// Create a copy of MatchPlayerStatModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlayerModelCopyWith<$Res>? get player {
    if (_self.player == null) {
    return null;
  }

  return $PlayerModelCopyWith<$Res>(_self.player!, (value) {
    return _then(_self.copyWith(player: value));
  });
}
}

// dart format on
