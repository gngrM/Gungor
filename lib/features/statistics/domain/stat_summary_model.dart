// Freezed statistics summary model
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../players/domain/player_model.dart';

part 'stat_summary_model.freezed.dart';
part 'stat_summary_model.g.dart';

@freezed
abstract class StatSummaryModel with _$StatSummaryModel {
  const factory StatSummaryModel({
    @Default(0) int totalPlayers,
    @Default(0) int totalMatches,
    @Default(0) int totalGoals,
    @Default(0.0) double avgRating,
    @Default([]) List<PlayerModel> topScorers,
    @Default([]) List<PlayerModel> topAssists,
    @Default([]) List<PlayerModel> topRated,
  }) = _StatSummaryModel;

  factory StatSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$StatSummaryModelFromJson(json);
}
