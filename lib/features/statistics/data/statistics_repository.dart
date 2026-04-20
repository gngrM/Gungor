// Statistics repository - aggregate data queries
import '../../../core/database/daos/stats_dao.dart';
import '../../players/domain/player_model.dart';
import '../domain/stat_summary_model.dart';

class StatisticsRepository {
  final StatsDao _dao;

  StatisticsRepository(this._dao);

  Future<StatSummaryModel> getSummary() async {
    final overall = await _dao.getOverallStats();
    final topScorers = await _dao.getTopScorers(limit: 10);
    final topAssists = await _dao.getTopAssistProviders(limit: 10);
    final topRated = await _dao.getTopRatedPlayers(limit: 10);

    return StatSummaryModel(
      totalPlayers: overall.totalPlayers,
      totalMatches: overall.totalMatches,
      totalGoals: overall.totalGoals,
      avgRating: overall.avgRating,
      topScorers: topScorers.map(_playerToModel).toList(),
      topAssists: topAssists.map(_playerToModel).toList(),
      topRated: topRated.map(_playerToModel).toList(),
    );
  }

  Future<List<MatchRatingEntry>> getPlayerMatchHistory(int playerId) async {
    final stats = await _dao.getPlayerMatchHistory(playerId);
    return stats.map((s) => MatchRatingEntry(
      matchId: s.matchId,
      rating: s.rating,
      goals: s.goals,
      assists: s.assists,
    )).toList();
  }

  PlayerModel _playerToModel(dynamic row) {
    return PlayerModel(
      id: row.id,
      name: row.name,
      jerseyNumber: row.jerseyNumber,
      preferredPosition: row.preferredPosition,
      overallRating: row.overallRating,
      totalMatches: row.totalMatches,
      totalGoals: row.totalGoals,
      totalAssists: row.totalAssists,
    );
  }
}

class MatchRatingEntry {
  final int matchId;
  final double rating;
  final int goals;
  final int assists;

  MatchRatingEntry({
    required this.matchId,
    required this.rating,
    required this.goals,
    required this.assists,
  });
}
