// Freezed squad domain model
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../players/domain/player_model.dart';

part 'squad_model.freezed.dart';
part 'squad_model.g.dart';

@freezed
abstract class SquadModel with _$SquadModel {
  const factory SquadModel({
    required int id,
    required String name,
    required String formationType,
    required int pitchFormat,
    required int teamColorValue,
    @Default([]) List<SquadPlayerModel> players,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _SquadModel;

  factory SquadModel.fromJson(Map<String, dynamic> json) =>
      _$SquadModelFromJson(json);
}

@freezed
abstract class SquadPlayerModel with _$SquadPlayerModel {
  const factory SquadPlayerModel({
    required int id,
    required int squadId,
    required int playerId,
    required double positionX,
    required double positionY,
    required String assignedPosition,
    PlayerModel? player,
  }) = _SquadPlayerModel;

  factory SquadPlayerModel.fromJson(Map<String, dynamic> json) =>
      _$SquadPlayerModelFromJson(json);
}
