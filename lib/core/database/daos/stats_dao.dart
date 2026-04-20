// Statistics data access object for aggregate queries
import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/players_table.dart';
import '../tables/match_player_stats_table.dart';
import '../tables/matches_table.dart';

part 'stats_dao.g.dart';

@DriftAccessor(tables: [Players, MatchPlayerStats, Matches])
class StatsDao extends DatabaseAccessor<AppDatabase> with _$StatsDaoMixin {
  StatsDao(super.db);

  Future<PlayerAggregateStats?> getPlayerAggregateStats(int playerId) async {
    final matchCount = countAll();
    final totalGoals = matchPlayerStats.goals.sum();
    final totalAssists = matchPlayerStats.assists.sum();
    final avgRating = matchPlayerStats.rating.avg();

    final query = selectOnly(matchPlayerStats)
      ..addColumns([matchCount, totalGoals, totalAssists, avgRating])
      ..where(matchPlayerStats.playerId.equals(playerId));

    final result = await query.getSingleOrNull();
    if (result == null) return null;

    final count = result.read(matchCount) ?? 0;
    if (count == 0) return null;

    return PlayerAggregateStats(
      matchCount: count,
      totalGoals: result.read(totalGoals) ?? 0,
      totalAssists: result.read(totalAssists) ?? 0,
      avgRating: result.read(avgRating) ?? 5.0,
    );
  }

  Future<List<Player>> getTopScorers({int limit = 10}) => (select(players)
        ..orderBy([(t) => OrderingTerm.desc(t.totalGoals)])
        ..where((t) => t.totalGoals.isBiggerThanValue(0))
        ..limit(limit))
      .get();

  Future<List<Player>> getTopAssistProviders({int limit = 10}) =>
      (select(players)
            ..orderBy([(t) => OrderingTerm.desc(t.totalAssists)])
            ..where((t) => t.totalAssists.isBiggerThanValue(0))
            ..limit(limit))
          .get();

  Future<List<Player>> getTopRatedPlayers({int limit = 10}) => (select(players)
        ..orderBy([(t) => OrderingTerm.desc(t.overallRating)])
        ..where((t) => t.totalMatches.isBiggerThanValue(0))
        ..limit(limit))
      .get();

  Future<List<MatchPlayerStat>> getPlayerMatchHistory(int playerId) =>
      (select(matchPlayerStats)
            ..where((t) => t.playerId.equals(playerId))
            ..orderBy([(t) => OrderingTerm.desc(t.matchId)]))
          .get();

  Future<OverallStats> getOverallStats() async {
    final playerCount = await (selectOnly(players)
          ..addColumns([countAll()]))
        .map((row) => row.read(countAll()) ?? 0)
        .getSingle();

    final matchCountExpr = countAll();
    final matchCount = await (selectOnly(matches)
          ..addColumns([matchCountExpr]))
        .map((row) => row.read(matchCountExpr) ?? 0)
        .getSingle();

    final goalsExpr = matchPlayerStats.goals.sum();
    final totalGoals = await (selectOnly(matchPlayerStats)
          ..addColumns([goalsExpr]))
        .map((row) => row.read(goalsExpr) ?? 0)
        .getSingle();

    final ratingExpr = matchPlayerStats.rating.avg();
    final avgRating = await (selectOnly(matchPlayerStats)
          ..addColumns([ratingExpr]))
        .map((row) => row.read(ratingExpr) ?? 0.0)
        .getSingle();

    return OverallStats(
      totalPlayers: playerCount,
      totalMatches: matchCount,
      totalGoals: totalGoals,
      avgRating: avgRating,
    );
  }
}

class PlayerAggregateStats {
  final int matchCount;
  final int totalGoals;
  final int totalAssists;
  final double avgRating;

  PlayerAggregateStats({
    required this.matchCount,
    required this.totalGoals,
    required this.totalAssists,
    required this.avgRating,
  });
}

class OverallStats {
  final int totalPlayers;
  final int totalMatches;
  final int totalGoals;
  final double avgRating;

  OverallStats({
    required this.totalPlayers,
    required this.totalMatches,
    required this.totalGoals,
    required this.avgRating,
  });
}
