// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'player_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PlayerModel {

 int get id; String get name; int? get jerseyNumber; String get preferredPosition; String? get phone; double get overallRating; int get totalMatches; int get totalGoals; int get totalAssists; DateTime? get createdAt;
/// Create a copy of PlayerModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlayerModelCopyWith<PlayerModel> get copyWith => _$PlayerModelCopyWithImpl<PlayerModel>(this as PlayerModel, _$identity);

  /// Serializes this PlayerModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlayerModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.jerseyNumber, jerseyNumber) || other.jerseyNumber == jerseyNumber)&&(identical(other.preferredPosition, preferredPosition) || other.preferredPosition == preferredPosition)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.overallRating, overallRating) || other.overallRating == overallRating)&&(identical(other.totalMatches, totalMatches) || other.totalMatches == totalMatches)&&(identical(other.totalGoals, totalGoals) || other.totalGoals == totalGoals)&&(identical(other.totalAssists, totalAssists) || other.totalAssists == totalAssists)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,jerseyNumber,preferredPosition,phone,overallRating,totalMatches,totalGoals,totalAssists,createdAt);

@override
String toString() {
  return 'PlayerModel(id: $id, name: $name, jerseyNumber: $jerseyNumber, preferredPosition: $preferredPosition, phone: $phone, overallRating: $overallRating, totalMatches: $totalMatches, totalGoals: $totalGoals, totalAssists: $totalAssists, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $PlayerModelCopyWith<$Res>  {
  factory $PlayerModelCopyWith(PlayerModel value, $Res Function(PlayerModel) _then) = _$PlayerModelCopyWithImpl;
@useResult
$Res call({
 int id, String name, int? jerseyNumber, String preferredPosition, String? phone, double overallRating, int totalMatches, int totalGoals, int totalAssists, DateTime? createdAt
});




}
/// @nodoc
class _$PlayerModelCopyWithImpl<$Res>
    implements $PlayerModelCopyWith<$Res> {
  _$PlayerModelCopyWithImpl(this._self, this._then);

  final PlayerModel _self;
  final $Res Function(PlayerModel) _then;

/// Create a copy of PlayerModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? jerseyNumber = freezed,Object? preferredPosition = null,Object? phone = freezed,Object? overallRating = null,Object? totalMatches = null,Object? totalGoals = null,Object? totalAssists = null,Object? createdAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,jerseyNumber: freezed == jerseyNumber ? _self.jerseyNumber : jerseyNumber // ignore: cast_nullable_to_non_nullable
as int?,preferredPosition: null == preferredPosition ? _self.preferredPosition : preferredPosition // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,overallRating: null == overallRating ? _self.overallRating : overallRating // ignore: cast_nullable_to_non_nullable
as double,totalMatches: null == totalMatches ? _self.totalMatches : totalMatches // ignore: cast_nullable_to_non_nullable
as int,totalGoals: null == totalGoals ? _self.totalGoals : totalGoals // ignore: cast_nullable_to_non_nullable
as int,totalAssists: null == totalAssists ? _self.totalAssists : totalAssists // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [PlayerModel].
extension PlayerModelPatterns on PlayerModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlayerModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlayerModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlayerModel value)  $default,){
final _that = this;
switch (_that) {
case _PlayerModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlayerModel value)?  $default,){
final _that = this;
switch (_that) {
case _PlayerModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  int? jerseyNumber,  String preferredPosition,  String? phone,  double overallRating,  int totalMatches,  int totalGoals,  int totalAssists,  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlayerModel() when $default != null:
return $default(_that.id,_that.name,_that.jerseyNumber,_that.preferredPosition,_that.phone,_that.overallRating,_that.totalMatches,_that.totalGoals,_that.totalAssists,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  int? jerseyNumber,  String preferredPosition,  String? phone,  double overallRating,  int totalMatches,  int totalGoals,  int totalAssists,  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _PlayerModel():
return $default(_that.id,_that.name,_that.jerseyNumber,_that.preferredPosition,_that.phone,_that.overallRating,_that.totalMatches,_that.totalGoals,_that.totalAssists,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  int? jerseyNumber,  String preferredPosition,  String? phone,  double overallRating,  int totalMatches,  int totalGoals,  int totalAssists,  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _PlayerModel() when $default != null:
return $default(_that.id,_that.name,_that.jerseyNumber,_that.preferredPosition,_that.phone,_that.overallRating,_that.totalMatches,_that.totalGoals,_that.totalAssists,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlayerModel implements PlayerModel {
  const _PlayerModel({required this.id, required this.name, this.jerseyNumber, this.preferredPosition = 'ANY', this.phone, this.overallRating = 5.0, this.totalMatches = 0, this.totalGoals = 0, this.totalAssists = 0, this.createdAt});
  factory _PlayerModel.fromJson(Map<String, dynamic> json) => _$PlayerModelFromJson(json);

@override final  int id;
@override final  String name;
@override final  int? jerseyNumber;
@override@JsonKey() final  String preferredPosition;
@override final  String? phone;
@override@JsonKey() final  double overallRating;
@override@JsonKey() final  int totalMatches;
@override@JsonKey() final  int totalGoals;
@override@JsonKey() final  int totalAssists;
@override final  DateTime? createdAt;

/// Create a copy of PlayerModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlayerModelCopyWith<_PlayerModel> get copyWith => __$PlayerModelCopyWithImpl<_PlayerModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlayerModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlayerModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.jerseyNumber, jerseyNumber) || other.jerseyNumber == jerseyNumber)&&(identical(other.preferredPosition, preferredPosition) || other.preferredPosition == preferredPosition)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.overallRating, overallRating) || other.overallRating == overallRating)&&(identical(other.totalMatches, totalMatches) || other.totalMatches == totalMatches)&&(identical(other.totalGoals, totalGoals) || other.totalGoals == totalGoals)&&(identical(other.totalAssists, totalAssists) || other.totalAssists == totalAssists)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,jerseyNumber,preferredPosition,phone,overallRating,totalMatches,totalGoals,totalAssists,createdAt);

@override
String toString() {
  return 'PlayerModel(id: $id, name: $name, jerseyNumber: $jerseyNumber, preferredPosition: $preferredPosition, phone: $phone, overallRating: $overallRating, totalMatches: $totalMatches, totalGoals: $totalGoals, totalAssists: $totalAssists, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$PlayerModelCopyWith<$Res> implements $PlayerModelCopyWith<$Res> {
  factory _$PlayerModelCopyWith(_PlayerModel value, $Res Function(_PlayerModel) _then) = __$PlayerModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, int? jerseyNumber, String preferredPosition, String? phone, double overallRating, int totalMatches, int totalGoals, int totalAssists, DateTime? createdAt
});




}
/// @nodoc
class __$PlayerModelCopyWithImpl<$Res>
    implements _$PlayerModelCopyWith<$Res> {
  __$PlayerModelCopyWithImpl(this._self, this._then);

  final _PlayerModel _self;
  final $Res Function(_PlayerModel) _then;

/// Create a copy of PlayerModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? jerseyNumber = freezed,Object? preferredPosition = null,Object? phone = freezed,Object? overallRating = null,Object? totalMatches = null,Object? totalGoals = null,Object? totalAssists = null,Object? createdAt = freezed,}) {
  return _then(_PlayerModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,jerseyNumber: freezed == jerseyNumber ? _self.jerseyNumber : jerseyNumber // ignore: cast_nullable_to_non_nullable
as int?,preferredPosition: null == preferredPosition ? _self.preferredPosition : preferredPosition // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,overallRating: null == overallRating ? _self.overallRating : overallRating // ignore: cast_nullable_to_non_nullable
as double,totalMatches: null == totalMatches ? _self.totalMatches : totalMatches // ignore: cast_nullable_to_non_nullable
as int,totalGoals: null == totalGoals ? _self.totalGoals : totalGoals // ignore: cast_nullable_to_non_nullable
as int,totalAssists: null == totalAssists ? _self.totalAssists : totalAssists // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
