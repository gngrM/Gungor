// Freezed match domain model
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../players/domain/player_model.dart';

part 'match_model.freezed.dart';
part 'match_model.g.dart';

@freezed
abstract class MatchModel with _$MatchModel {
  const factory MatchModel({
    required int id,
    int? squadAId,
    int? squadBId,
    @Default('Takim A') String squadAName,
    @Default('Takim B') String squadBName,
    @Default(0) int scoreA,
    @Default(0) int scoreB,
    required DateTime matchDate,
    String? notes,
    @Default([]) List<MatchPlayerStatModel> playerStats,
    DateTime? createdAt,
  }) = _MatchModel;

  factory MatchModel.fromJson(Map<String, dynamic> json) =>
      _$MatchModelFromJson(json);
}

@freezed
abstract class MatchPlayerStatModel with _$MatchPlayerStatModel {
  const factory MatchPlayerStatModel({
    required int id,
    required int matchId,
    required int playerId,
    @Default(0) int goals,
    @Default(0) int assists,
    @Default(5.0) double rating,
    PlayerModel? player,
  }) = _MatchPlayerStatModel;

  factory MatchPlayerStatModel.fromJson(Map<String, dynamic> json) =>
      _$MatchPlayerStatModelFromJson(json);
}
