// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'squad_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SquadModel {

 int get id; String get name; String get formationType; int get pitchFormat; int get teamColorValue; List<SquadPlayerModel> get players; DateTime? get createdAt; DateTime? get updatedAt;
/// Create a copy of SquadModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SquadModelCopyWith<SquadModel> get copyWith => _$SquadModelCopyWithImpl<SquadModel>(this as SquadModel, _$identity);

  /// Serializes this SquadModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SquadModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.formationType, formationType) || other.formationType == formationType)&&(identical(other.pitchFormat, pitchFormat) || other.pitchFormat == pitchFormat)&&(identical(other.teamColorValue, teamColorValue) || other.teamColorValue == teamColorValue)&&const DeepCollectionEquality().equals(other.players, players)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,formationType,pitchFormat,teamColorValue,const DeepCollectionEquality().hash(players),createdAt,updatedAt);

@override
String toString() {
  return 'SquadModel(id: $id, name: $name, formationType: $formationType, pitchFormat: $pitchFormat, teamColorValue: $teamColorValue, players: $players, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $SquadModelCopyWith<$Res>  {
  factory $SquadModelCopyWith(SquadModel value, $Res Function(SquadModel) _then) = _$SquadModelCopyWithImpl;
@useResult
$Res call({
 int id, String name, String formationType, int pitchFormat, int teamColorValue, List<SquadPlayerModel> players, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class _$SquadModelCopyWithImpl<$Res>
    implements $SquadModelCopyWith<$Res> {
  _$SquadModelCopyWithImpl(this._self, this._then);

  final SquadModel _self;
  final $Res Function(SquadModel) _then;

/// Create a copy of SquadModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? formationType = null,Object? pitchFormat = null,Object? teamColorValue = null,Object? players = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,formationType: null == formationType ? _self.formationType : formationType // ignore: cast_nullable_to_non_nullable
as String,pitchFormat: null == pitchFormat ? _self.pitchFormat : pitchFormat // ignore: cast_nullable_to_non_nullable
as int,teamColorValue: null == teamColorValue ? _self.teamColorValue : teamColorValue // ignore: cast_nullable_to_non_nullable
as int,players: null == players ? _self.players : players // ignore: cast_nullable_to_non_nullable
as List<SquadPlayerModel>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [SquadModel].
extension SquadModelPatterns on SquadModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SquadModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SquadModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SquadModel value)  $default,){
final _that = this;
switch (_that) {
case _SquadModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SquadModel value)?  $default,){
final _that = this;
switch (_that) {
case _SquadModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String formationType,  int pitchFormat,  int teamColorValue,  List<SquadPlayerModel> players,  DateTime? createdAt,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SquadModel() when $default != null:
return $default(_that.id,_that.name,_that.formationType,_that.pitchFormat,_that.teamColorValue,_that.players,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String formationType,  int pitchFormat,  int teamColorValue,  List<SquadPlayerModel> players,  DateTime? createdAt,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _SquadModel():
return $default(_that.id,_that.name,_that.formationType,_that.pitchFormat,_that.teamColorValue,_that.players,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String formationType,  int pitchFormat,  int teamColorValue,  List<SquadPlayerModel> players,  DateTime? createdAt,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _SquadModel() when $default != null:
return $default(_that.id,_that.name,_that.formationType,_that.pitchFormat,_that.teamColorValue,_that.players,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SquadModel implements SquadModel {
  const _SquadModel({required this.id, required this.name, required this.formationType, required this.pitchFormat, required this.teamColorValue, final  List<SquadPlayerModel> players = const [], this.createdAt, this.updatedAt}): _players = players;
  factory _SquadModel.fromJson(Map<String, dynamic> json) => _$SquadModelFromJson(json);

@override final  int id;
@override final  String name;
@override final  String formationType;
@override final  int pitchFormat;
@override final  int teamColorValue;
 final  List<SquadPlayerModel> _players;
@override@JsonKey() List<SquadPlayerModel> get players {
  if (_players is EqualUnmodifiableListView) return _players;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_players);
}

@override final  DateTime? createdAt;
@override final  DateTime? updatedAt;

/// Create a copy of SquadModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SquadModelCopyWith<_SquadModel> get copyWith => __$SquadModelCopyWithImpl<_SquadModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SquadModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SquadModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.formationType, formationType) || other.formationType == formationType)&&(identical(other.pitchFormat, pitchFormat) || other.pitchFormat == pitchFormat)&&(identical(other.teamColorValue, teamColorValue) || other.teamColorValue == teamColorValue)&&const DeepCollectionEquality().equals(other._players, _players)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,formationType,pitchFormat,teamColorValue,const DeepCollectionEquality().hash(_players),createdAt,updatedAt);

@override
String toString() {
  return 'SquadModel(id: $id, name: $name, formationType: $formationType, pitchFormat: $pitchFormat, teamColorValue: $teamColorValue, players: $players, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$SquadModelCopyWith<$Res> implements $SquadModelCopyWith<$Res> {
  factory _$SquadModelCopyWith(_SquadModel value, $Res Function(_SquadModel) _then) = __$SquadModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String formationType, int pitchFormat, int teamColorValue, List<SquadPlayerModel> players, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class __$SquadModelCopyWithImpl<$Res>
    implements _$SquadModelCopyWith<$Res> {
  __$SquadModelCopyWithImpl(this._self, this._then);

  final _SquadModel _self;
  final $Res Function(_SquadModel) _then;

/// Create a copy of SquadModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? formationType = null,Object? pitchFormat = null,Object? teamColorValue = null,Object? players = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_SquadModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,formationType: null == formationType ? _self.formationType : formationType // ignore: cast_nullable_to_non_nullable
as String,pitchFormat: null == pitchFormat ? _self.pitchFormat : pitchFormat // ignore: cast_nullable_to_non_nullable
as int,teamColorValue: null == teamColorValue ? _self.teamColorValue : teamColorValue // ignore: cast_nullable_to_non_nullable
as int,players: null == players ? _self._players : players // ignore: cast_nullable_to_non_nullable
as List<SquadPlayerModel>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$SquadPlayerModel {

 int get id; int get squadId; int get playerId; double get positionX; double get positionY; String get assignedPosition; PlayerModel? get player;
/// Create a copy of SquadPlayerModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SquadPlayerModelCopyWith<SquadPlayerModel> get copyWith => _$SquadPlayerModelCopyWithImpl<SquadPlayerModel>(this as SquadPlayerModel, _$identity);

  /// Serializes this SquadPlayerModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SquadPlayerModel&&(identical(other.id, id) || other.id == id)&&(identical(other.squadId, squadId) || other.squadId == squadId)&&(identical(other.playerId, playerId) || other.playerId == playerId)&&(identical(other.positionX, positionX) || other.positionX == positionX)&&(identical(other.positionY, positionY) || other.positionY == positionY)&&(identical(other.assignedPosition, assignedPosition) || other.assignedPosition == assignedPosition)&&(identical(other.player, player) || other.player == player));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,squadId,playerId,positionX,positionY,assignedPosition,player);

@override
String toString() {
  return 'SquadPlayerModel(id: $id, squadId: $squadId, playerId: $playerId, positionX: $positionX, positionY: $positionY, assignedPosition: $assignedPosition, player: $player)';
}


}

/// @nodoc
abstract mixin class $SquadPlayerModelCopyWith<$Res>  {
  factory $SquadPlayerModelCopyWith(SquadPlayerModel value, $Res Function(SquadPlayerModel) _then) = _$SquadPlayerModelCopyWithImpl;
@useResult
$Res call({
 int id, int squadId, int playerId, double positionX, double positionY, String assignedPosition, PlayerModel? player
});


$PlayerModelCopyWith<$Res>? get player;

}
/// @nodoc
class _$SquadPlayerModelCopyWithImpl<$Res>
    implements $SquadPlayerModelCopyWith<$Res> {
  _$SquadPlayerModelCopyWithImpl(this._self, this._then);

  final SquadPlayerModel _self;
  final $Res Function(SquadPlayerModel) _then;

/// Create a copy of SquadPlayerModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? squadId = null,Object? playerId = null,Object? positionX = null,Object? positionY = null,Object? assignedPosition = null,Object? player = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,squadId: null == squadId ? _self.squadId : squadId // ignore: cast_nullable_to_non_nullable
as int,playerId: null == playerId ? _self.playerId : playerId // ignore: cast_nullable_to_non_nullable
as int,positionX: null == positionX ? _self.positionX : positionX // ignore: cast_nullable_to_non_nullable
as double,positionY: null == positionY ? _self.positionY : positionY // ignore: cast_nullable_to_non_nullable
as double,assignedPosition: null == assignedPosition ? _self.assignedPosition : assignedPosition // ignore: cast_nullable_to_non_nullable
as String,player: freezed == player ? _self.player : player // ignore: cast_nullable_to_non_nullable
as PlayerModel?,
  ));
}
/// Create a copy of SquadPlayerModel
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


/// Adds pattern-matching-related methods to [SquadPlayerModel].
extension SquadPlayerModelPatterns on SquadPlayerModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SquadPlayerModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SquadPlayerModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SquadPlayerModel value)  $default,){
final _that = this;
switch (_that) {
case _SquadPlayerModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SquadPlayerModel value)?  $default,){
final _that = this;
switch (_that) {
case _SquadPlayerModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int squadId,  int playerId,  double positionX,  double positionY,  String assignedPosition,  PlayerModel? player)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SquadPlayerModel() when $default != null:
return $default(_that.id,_that.squadId,_that.playerId,_that.positionX,_that.positionY,_that.assignedPosition,_that.player);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int squadId,  int playerId,  double positionX,  double positionY,  String assignedPosition,  PlayerModel? player)  $default,) {final _that = this;
switch (_that) {
case _SquadPlayerModel():
return $default(_that.id,_that.squadId,_that.playerId,_that.positionX,_that.positionY,_that.assignedPosition,_that.player);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int squadId,  int playerId,  double positionX,  double positionY,  String assignedPosition,  PlayerModel? player)?  $default,) {final _that = this;
switch (_that) {
case _SquadPlayerModel() when $default != null:
return $default(_that.id,_that.squadId,_that.playerId,_that.positionX,_that.positionY,_that.assignedPosition,_that.player);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SquadPlayerModel implements SquadPlayerModel {
  const _SquadPlayerModel({required this.id, required this.squadId, required this.playerId, required this.positionX, required this.positionY, required this.assignedPosition, this.player});
  factory _SquadPlayerModel.fromJson(Map<String, dynamic> json) => _$SquadPlayerModelFromJson(json);

@override final  int id;
@override final  int squadId;
@override final  int playerId;
@override final  double positionX;
@override final  double positionY;
@override final  String assignedPosition;
@override final  PlayerModel? player;

/// Create a copy of SquadPlayerModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SquadPlayerModelCopyWith<_SquadPlayerModel> get copyWith => __$SquadPlayerModelCopyWithImpl<_SquadPlayerModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SquadPlayerModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SquadPlayerModel&&(identical(other.id, id) || other.id == id)&&(identical(other.squadId, squadId) || other.squadId == squadId)&&(identical(other.playerId, playerId) || other.playerId == playerId)&&(identical(other.positionX, positionX) || other.positionX == positionX)&&(identical(other.positionY, positionY) || other.positionY == positionY)&&(identical(other.assignedPosition, assignedPosition) || other.assignedPosition == assignedPosition)&&(identical(other.player, player) || other.player == player));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,squadId,playerId,positionX,positionY,assignedPosition,player);

@override
String toString() {
  return 'SquadPlayerModel(id: $id, squadId: $squadId, playerId: $playerId, positionX: $positionX, positionY: $positionY, assignedPosition: $assignedPosition, player: $player)';
}


}

/// @nodoc
abstract mixin class _$SquadPlayerModelCopyWith<$Res> implements $SquadPlayerModelCopyWith<$Res> {
  factory _$SquadPlayerModelCopyWith(_SquadPlayerModel value, $Res Function(_SquadPlayerModel) _then) = __$SquadPlayerModelCopyWithImpl;
@override @useResult
$Res call({
 int id, int squadId, int playerId, double positionX, double positionY, String assignedPosition, PlayerModel? player
});


@override $PlayerModelCopyWith<$Res>? get player;

}
/// @nodoc
class __$SquadPlayerModelCopyWithImpl<$Res>
    implements _$SquadPlayerModelCopyWith<$Res> {
  __$SquadPlayerModelCopyWithImpl(this._self, this._then);

  final _SquadPlayerModel _self;
  final $Res Function(_SquadPlayerModel) _then;

/// Create a copy of SquadPlayerModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? squadId = null,Object? playerId = null,Object? positionX = null,Object? positionY = null,Object? assignedPosition = null,Object? player = freezed,}) {
  return _then(_SquadPlayerModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,squadId: null == squadId ? _self.squadId : squadId // ignore: cast_nullable_to_non_nullable
as int,playerId: null == playerId ? _self.playerId : playerId // ignore: cast_nullable_to_non_nullable
as int,positionX: null == positionX ? _self.positionX : positionX // ignore: cast_nullable_to_non_nullable
as double,positionY: null == positionY ? _self.positionY : positionY // ignore: cast_nullable_to_non_nullable
as double,assignedPosition: null == assignedPosition ? _self.assignedPosition : assignedPosition // ignore: cast_nullable_to_non_nullable
as String,player: freezed == player ? _self.player : player // ignore: cast_nullable_to_non_nullable
as PlayerModel?,
  ));
}

/// Create a copy of SquadPlayerModel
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
