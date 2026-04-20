// Match data access object
import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/matches_table.dart';
import '../tables/match_player_stats_table.dart';
import '../tables/players_table.dart';

part 'match_dao.g.dart';

@DriftAccessor(tables: [Matches, MatchPlayerStats, Players])
class MatchDao extends DatabaseAccessor<AppDatabase> with _$MatchDaoMixin {
  MatchDao(super.db);

  Stream<List<Matche>> watchAllMatches() =>
      (select(matches)..orderBy([(t) => OrderingTerm.desc(t.matchDate)]))
          .watch();

  Future<List<Matche>> getAllMatches() =>
      (select(matches)..orderBy([(t) => OrderingTerm.desc(t.matchDate)])).get();

  Future<Matche?> getMatchById(int id) =>
      (select(matches)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<List<MatchPlayerStatWithPlayer>> getMatchStats(int matchId) async {
    final query = select(matchPlayerStats).join([
      innerJoin(players, players.id.equalsExp(matchPlayerStats.playerId)),
    ])
      ..where(matchPlayerStats.matchId.equals(matchId));

    final rows = await query.get();
    return rows.map((row) {
      return MatchPlayerStatWithPlayer(
        stat: row.readTable(matchPlayerStats),
        player: row.readTable(players),
      );
    }).toList();
  }

  Future<int> insertMatch(MatchesCompanion entry) =>
      into(matches).insert(entry);

  Future<bool> updateMatch(MatchesCompanion entry) =>
      update(matches).replace(entry);

  Future<int> deleteMatchById(int id) async {
    // Get affected player IDs before deleting
    final stats = await (select(matchPlayerStats)
          ..where((t) => t.matchId.equals(id)))
        .get();
    final playerIds = stats.map((s) => s.playerId).toSet();

    await (delete(matchPlayerStats)..where((t) => t.matchId.equals(id))).go();
    final result = await (delete(matches)..where((t) => t.id.equals(id))).go();

    // Update affected players' aggregate stats
    for (final playerId in playerIds) {
      await db.playerDao.updatePlayerStats(playerId);
    }

    return result;
  }

  Future<void> saveMatchStats(
    int matchId,
    List<MatchPlayerStatsCompanion> stats,
  ) async {
    await db.transaction(() async {
      await (delete(matchPlayerStats)
            ..where((t) => t.matchId.equals(matchId)))
          .go();
      final playerIds = <int>{};
      for (final stat in stats) {
        await into(matchPlayerStats).insert(stat);
        if (stat.playerId.value case final id) {
          playerIds.add(id);
        }
      }
      // Update each player's aggregate stats
      for (final playerId in playerIds) {
        await db.playerDao.updatePlayerStats(playerId);
      }
    });
  }
}

class MatchPlayerStatWithPlayer {
  final MatchPlayerStat stat;
  final Player player;

  MatchPlayerStatWithPlayer({required this.stat, required this.player});
}
