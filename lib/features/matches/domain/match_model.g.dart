// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'match_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MatchModel _$MatchModelFromJson(Map<String, dynamic> json) => _MatchModel(
  id: (json['id'] as num).toInt(),
  squadAId: (json['squadAId'] as num?)?.toInt(),
  squadBId: (json['squadBId'] as num?)?.toInt(),
  squadAName: json['squadAName'] as String? ?? 'Takim A',
  squadBName: json['squadBName'] as String? ?? 'Takim B',
  scoreA: (json['scoreA'] as num?)?.toInt() ?? 0,
  scoreB: (json['scoreB'] as num?)?.toInt() ?? 0,
  matchDate: DateTime.parse(json['matchDate'] as String),
  notes: json['notes'] as String?,
  playerStats:
      (json['playerStats'] as List<dynamic>?)
          ?.map((e) => MatchPlayerStatModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$MatchModelToJson(_MatchModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'squadAId': instance.squadAId,
      'squadBId': instance.squadBId,
      'squadAName': instance.squadAName,
      'squadBName': instance.squadBName,
      'scoreA': instance.scoreA,
      'scoreB': instance.scoreB,
      'matchDate': instance.matchDate.toIso8601String(),
      'notes': instance.notes,
      'playerStats': instance.playerStats,
      'createdAt': instance.createdAt?.toIso8601String(),
    };

_MatchPlayerStatModel _$MatchPlayerStatModelFromJson(
  Map<String, dynamic> json,
) => _MatchPlayerStatModel(
  id: (json['id'] as num).toInt(),
  matchId: (json['matchId'] as num).toInt(),
  playerId: (json['playerId'] as num).toInt(),
  goals: (json['goals'] as num?)?.toInt() ?? 0,
  assists: (json['assists'] as num?)?.toInt() ?? 0,
  rating: (json['rating'] as num?)?.toDouble() ?? 5.0,
  player: json['player'] == null
      ? null
      : PlayerModel.fromJson(json['player'] as Map<String, dynamic>),
);

Map<String, dynamic> _$MatchPlayerStatModelToJson(
  _MatchPlayerStatModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'matchId': instance.matchId,
  'playerId': instance.playerId,
  'goals': instance.goals,
  'assists': instance.assists,
  'rating': instance.rating,
  'player': instance.player,
};
