// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stat_summary_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StatSummaryModel _$StatSummaryModelFromJson(Map<String, dynamic> json) =>
    _StatSummaryModel(
      totalPlayers: (json['totalPlayers'] as num?)?.toInt() ?? 0,
      totalMatches: (json['totalMatches'] as num?)?.toInt() ?? 0,
      totalGoals: (json['totalGoals'] as num?)?.toInt() ?? 0,
      avgRating: (json['avgRating'] as num?)?.toDouble() ?? 0.0,
      topScorers:
          (json['topScorers'] as List<dynamic>?)
              ?.map((e) => PlayerModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      topAssists:
          (json['topAssists'] as List<dynamic>?)
              ?.map((e) => PlayerModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      topRated:
          (json['topRated'] as List<dynamic>?)
              ?.map((e) => PlayerModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$StatSummaryModelToJson(_StatSummaryModel instance) =>
    <String, dynamic>{
      'totalPlayers': instance.totalPlayers,
      'totalMatches': instance.totalMatches,
      'totalGoals': instance.totalGoals,
      'avgRating': instance.avgRating,
      'topScorers': instance.topScorers,
      'topAssists': instance.topAssists,
      'topRated': instance.topRated,
    };
