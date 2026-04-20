// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stat_summary_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StatSummaryModel {

 int get totalPlayers; int get totalMatches; int get totalGoals; double get avgRating; List<PlayerModel> get topScorers; List<PlayerModel> get topAssists; List<PlayerModel> get topRated;
/// Create a copy of StatSummaryModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatSummaryModelCopyWith<StatSummaryModel> get copyWith => _$StatSummaryModelCopyWithImpl<StatSummaryModel>(this as StatSummaryModel, _$identity);

  /// Serializes this StatSummaryModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatSummaryModel&&(identical(other.totalPlayers, totalPlayers) || other.totalPlayers == totalPlayers)&&(identical(other.totalMatches, totalMatches) || other.totalMatches == totalMatches)&&(identical(other.totalGoals, totalGoals) || other.totalGoals == totalGoals)&&(identical(other.avgRating, avgRating) || other.avgRating == avgRating)&&const DeepCollectionEquality().equals(other.topScorers, topScorers)&&const DeepCollectionEquality().equals(other.topAssists, topAssists)&&const DeepCollectionEquality().equals(other.topRated, topRated));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,totalPlayers,totalMatches,totalGoals,avgRating,const DeepCollectionEquality().hash(topScorers),const DeepCollectionEquality().hash(topAssists),const DeepCollectionEquality().hash(topRated));

@override
String toString() {
  return 'StatSummaryModel(totalPlayers: $totalPlayers, totalMatches: $totalMatches, totalGoals: $totalGoals, avgRating: $avgRating, topScorers: $topScorers, topAssists: $topAssists, topRated: $topRated)';
}


}

/// @nodoc
abstract mixin class $StatSummaryModelCopyWith<$Res>  {
  factory $StatSummaryModelCopyWith(StatSummaryModel value, $Res Function(StatSummaryModel) _then) = _$StatSummaryModelCopyWithImpl;
@useResult
$Res call({
 int totalPlayers, int totalMatches, int totalGoals, double avgRating, List<PlayerModel> topScorers, List<PlayerModel> topAssists, List<PlayerModel> topRated
});




}
/// @nodoc
class _$StatSummaryModelCopyWithImpl<$Res>
    implements $StatSummaryModelCopyWith<$Res> {
  _$StatSummaryModelCopyWithImpl(this._self, this._then);

  final StatSummaryModel _self;
  final $Res Function(StatSummaryModel) _then;

/// Create a copy of StatSummaryModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalPlayers = null,Object? totalMatches = null,Object? totalGoals = null,Object? avgRating = null,Object? topScorers = null,Object? topAssists = null,Object? topRated = null,}) {
  return _then(_self.copyWith(
totalPlayers: null == totalPlayers ? _self.totalPlayers : totalPlayers // ignore: cast_nullable_to_non_nullable
as int,totalMatches: null == totalMatches ? _self.totalMatches : totalMatches // ignore: cast_nullable_to_non_nullable
as int,totalGoals: null == totalGoals ? _self.totalGoals : totalGoals // ignore: cast_nullable_to_non_nullable
as int,avgRating: null == avgRating ? _self.avgRating : avgRating // ignore: cast_nullable_to_non_nullable
as double,topScorers: null == topScorers ? _self.topScorers : topScorers // ignore: cast_nullable_to_non_nullable
as List<PlayerModel>,topAssists: null == topAssists ? _self.topAssists : topAssists // ignore: cast_nullable_to_non_nullable
as List<PlayerModel>,topRated: null == topRated ? _self.topRated : topRated // ignore: cast_nullable_to_non_nullable
as List<PlayerModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [StatSummaryModel].
extension StatSummaryModelPatterns on StatSummaryModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatSummaryModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatSummaryModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatSummaryModel value)  $default,){
final _that = this;
switch (_that) {
case _StatSummaryModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatSummaryModel value)?  $default,){
final _that = this;
switch (_that) {
case _StatSummaryModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int totalPlayers,  int totalMatches,  int totalGoals,  double avgRating,  List<PlayerModel> topScorers,  List<PlayerModel> topAssists,  List<PlayerModel> topRated)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatSummaryModel() when $default != null:
return $default(_that.totalPlayers,_that.totalMatches,_that.totalGoals,_that.avgRating,_that.topScorers,_that.topAssists,_that.topRated);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int totalPlayers,  int totalMatches,  int totalGoals,  double avgRating,  List<PlayerModel> topScorers,  List<PlayerModel> topAssists,  List<PlayerModel> topRated)  $default,) {final _that = this;
switch (_that) {
case _StatSummaryModel():
return $default(_that.totalPlayers,_that.totalMatches,_that.totalGoals,_that.avgRating,_that.topScorers,_that.topAssists,_that.topRated);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int totalPlayers,  int totalMatches,  int totalGoals,  double avgRating,  List<PlayerModel> topScorers,  List<PlayerModel> topAssists,  List<PlayerModel> topRated)?  $default,) {final _that = this;
switch (_that) {
case _StatSummaryModel() when $default != null:
return $default(_that.totalPlayers,_that.totalMatches,_that.totalGoals,_that.avgRating,_that.topScorers,_that.topAssists,_that.topRated);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StatSummaryModel implements StatSummaryModel {
  const _StatSummaryModel({this.totalPlayers = 0, this.totalMatches = 0, this.totalGoals = 0, this.avgRating = 0.0, final  List<PlayerModel> topScorers = const [], final  List<PlayerModel> topAssists = const [], final  List<PlayerModel> topRated = const []}): _topScorers = topScorers,_topAssists = topAssists,_topRated = topRated;
  factory _StatSummaryModel.fromJson(Map<String, dynamic> json) => _$StatSummaryModelFromJson(json);

@override@JsonKey() final  int totalPlayers;
@override@JsonKey() final  int totalMatches;
@override@JsonKey() final  int totalGoals;
@override@JsonKey() final  double avgRating;
 final  List<PlayerModel> _topScorers;
@override@JsonKey() List<PlayerModel> get topScorers {
  if (_topScorers is EqualUnmodifiableListView) return _topScorers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_topScorers);
}

 final  List<PlayerModel> _topAssists;
@override@JsonKey() List<PlayerModel> get topAssists {
  if (_topAssists is EqualUnmodifiableListView) return _topAssists;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_topAssists);
}

 final  List<PlayerModel> _topRated;
@override@JsonKey() List<PlayerModel> get topRated {
  if (_topRated is EqualUnmodifiableListView) return _topRated;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_topRated);
}


/// Create a copy of StatSummaryModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatSummaryModelCopyWith<_StatSummaryModel> get copyWith => __$StatSummaryModelCopyWithImpl<_StatSummaryModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StatSummaryModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatSummaryModel&&(identical(other.totalPlayers, totalPlayers) || other.totalPlayers == totalPlayers)&&(identical(other.totalMatches, totalMatches) || other.totalMatches == totalMatches)&&(identical(other.totalGoals, totalGoals) || other.totalGoals == totalGoals)&&(identical(other.avgRating, avgRating) || other.avgRating == avgRating)&&const DeepCollectionEquality().equals(other._topScorers, _topScorers)&&const DeepCollectionEquality().equals(other._topAssists, _topAssists)&&const DeepCollectionEquality().equals(other._topRated, _topRated));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,totalPlayers,totalMatches,totalGoals,avgRating,const DeepCollectionEquality().hash(_topScorers),const DeepCollectionEquality().hash(_topAssists),const DeepCollectionEquality().hash(_topRated));

@override
String toString() {
  return 'StatSummaryModel(totalPlayers: $totalPlayers, totalMatches: $totalMatches, totalGoals: $totalGoals, avgRating: $avgRating, topScorers: $topScorers, topAssists: $topAssists, topRated: $topRated)';
}


}

/// @nodoc
abstract mixin class _$StatSummaryModelCopyWith<$Res> implements $StatSummaryModelCopyWith<$Res> {
  factory _$StatSummaryModelCopyWith(_StatSummaryModel value, $Res Function(_StatSummaryModel) _then) = __$StatSummaryModelCopyWithImpl;
@override @useResult
$Res call({
 int totalPlayers, int totalMatches, int totalGoals, double avgRating, List<PlayerModel> topScorers, List<PlayerModel> topAssists, List<PlayerModel> topRated
});




}
/// @nodoc
class __$StatSummaryModelCopyWithImpl<$Res>
    implements _$StatSummaryModelCopyWith<$Res> {
  __$StatSummaryModelCopyWithImpl(this._self, this._then);

  final _StatSummaryModel _self;
  final $Res Function(_StatSummaryModel) _then;

/// Create a copy of StatSummaryModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalPlayers = null,Object? totalMatches = null,Object? totalGoals = null,Object? avgRating = null,Object? topScorers = null,Object? topAssists = null,Object? topRated = null,}) {
  return _then(_StatSummaryModel(
totalPlayers: null == totalPlayers ? _self.totalPlayers : totalPlayers // ignore: cast_nullable_to_non_nullable
as int,totalMatches: null == totalMatches ? _self.totalMatches : totalMatches // ignore: cast_nullable_to_non_nullable
as int,totalGoals: null == totalGoals ? _self.totalGoals : totalGoals // ignore: cast_nullable_to_non_nullable
as int,avgRating: null == avgRating ? _self.avgRating : avgRating // ignore: cast_nullable_to_non_nullable
as double,topScorers: null == topScorers ? _self._topScorers : topScorers // ignore: cast_nullable_to_non_nullable
as List<PlayerModel>,topAssists: null == topAssists ? _self._topAssists : topAssists // ignore: cast_nullable_to_non_nullable
as List<PlayerModel>,topRated: null == topRated ? _self._topRated : topRated // ignore: cast_nullable_to_non_nullable
as List<PlayerModel>,
  ));
}


}

// dart format on
