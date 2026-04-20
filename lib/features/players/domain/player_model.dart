// Freezed player domain model
import 'package:freezed_annotation/freezed_annotation.dart';

part 'player_model.freezed.dart';
part 'player_model.g.dart';

@freezed
abstract class PlayerModel with _$PlayerModel {
  const factory PlayerModel({
    required int id,
    required String name,
    int? jerseyNumber,
    @Default('ANY') String preferredPosition,
    String? phone,
    @Default(5.0) double overallRating,
    @Default(0) int totalMatches,
    @Default(0) int totalGoals,
    @Default(0) int totalAssists,
    DateTime? createdAt,
  }) = _PlayerModel;

  factory PlayerModel.fromJson(Map<String, dynamic> json) =>
      _$PlayerModelFromJson(json);
}
