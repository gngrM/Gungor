// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'player_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PlayerModel _$PlayerModelFromJson(Map<String, dynamic> json) => _PlayerModel(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  jerseyNumber: (json['jerseyNumber'] as num?)?.toInt(),
  preferredPosition: json['preferredPosition'] as String? ?? 'ANY',
  phone: json['phone'] as String?,
  overallRating: (json['overallRating'] as num?)?.toDouble() ?? 5.0,
  totalMatches: (json['totalMatches'] as num?)?.toInt() ?? 0,
  totalGoals: (json['totalGoals'] as num?)?.toInt() ?? 0,
  totalAssists: (json['totalAssists'] as num?)?.toInt() ?? 0,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$PlayerModelToJson(_PlayerModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'jerseyNumber': instance.jerseyNumber,
      'preferredPosition': instance.preferredPosition,
      'phone': instance.phone,
      'overallRating': instance.overallRating,
      'totalMatches': instance.totalMatches,
      'totalGoals': instance.totalGoals,
      'totalAssists': instance.totalAssists,
      'createdAt': instance.createdAt?.toIso8601String(),
    };
