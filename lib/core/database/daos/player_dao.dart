// Player data access object
import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/players_table.dart';

part 'player_dao.g.dart';

@DriftAccessor(tables: [Players])
class PlayerDao extends DatabaseAccessor<AppDatabase> with _$PlayerDaoMixin {
  PlayerDao(super.db);

  Stream<List<Player>> watchAllPlayers() =>
      (select(players)..orderBy([(t) => OrderingTerm.asc(t.name)])).watch();

  Future<List<Player>> getAllPlayers() =>
      (select(players)..orderBy([(t) => OrderingTerm.asc(t.name)])).get();

  Future<Player?> getPlayerById(int id) =>
      (select(players)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<List<Player>> searchPlayers(String query) => (select(players)
        ..where((t) => t.name.like('%$query%'))
        ..orderBy([(t) => OrderingTerm.asc(t.name)]))
      .get();

  Future<int> insertPlayer(PlayersCompanion entry) =>
      into(players).insert(entry);

  Future<bool> updatePlayer(PlayersCompanion entry) =>
      update(players).replace(entry);

  Future<int> deletePlayerById(int id) =>
      (delete(players)..where((t) => t.id.equals(id))).go();

  Future<void> updatePlayerStats(int playerId) async {
    final stats = await db.statsDao.getPlayerAggregateStats(playerId);
    if (stats != null) {
      await (update(players)..where((t) => t.id.equals(playerId))).write(
        PlayersCompanion(
          totalMatches: Value(stats.matchCount),
          totalGoals: Value(stats.totalGoals),
          totalAssists: Value(stats.totalAssists),
          overallRating: Value(stats.avgRating),
        ),
      );
    }
  }
}
