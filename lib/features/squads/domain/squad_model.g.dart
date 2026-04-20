// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'squad_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SquadModel _$SquadModelFromJson(Map<String, dynamic> json) => _SquadModel(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  formationType: json['formationType'] as String,
  pitchFormat: (json['pitchFormat'] as num).toInt(),
  teamColorValue: (json['teamColorValue'] as num).toInt(),
  players:
      (json['players'] as List<dynamic>?)
          ?.map((e) => SquadPlayerModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$SquadModelToJson(_SquadModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'formationType': instance.formationType,
      'pitchFormat': instance.pitchFormat,
      'teamColorValue': instance.teamColorValue,
      'players': instance.players,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

_SquadPlayerModel _$SquadPlayerModelFromJson(Map<String, dynamic> json) =>
    _SquadPlayerModel(
      id: (json['id'] as num).toInt(),
      squadId: (json['squadId'] as num).toInt(),
      playerId: (json['playerId'] as num).toInt(),
      positionX: (json['positionX'] as num).toDouble(),
      positionY: (json['positionY'] as num).toDouble(),
      assignedPosition: json['assignedPosition'] as String,
      player: json['player'] == null
          ? null
          : PlayerModel.fromJson(json['player'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SquadPlayerModelToJson(_SquadPlayerModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'squadId': instance.squadId,
      'playerId': instance.playerId,
      'positionX': instance.positionX,
      'positionY': instance.positionY,
      'assignedPosition': instance.assignedPosition,
      'player': instance.player,
    };
