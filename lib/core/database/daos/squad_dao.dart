// Squad data access object
import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/squads_table.dart';
import '../tables/squad_players_table.dart';
import '../tables/players_table.dart';

part 'squad_dao.g.dart';

@DriftAccessor(tables: [Squads, SquadPlayers, Players])
class SquadDao extends DatabaseAccessor<AppDatabase> with _$SquadDaoMixin {
  SquadDao(super.db);

  Stream<List<Squad>> watchAllSquads() =>
      (select(squads)..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]))
          .watch();

  Future<List<Squad>> getAllSquads() =>
      (select(squads)..orderBy([(t) => OrderingTerm.desc(t.updatedAt)])).get();

  Future<Squad?> getSquadById(int id) =>
      (select(squads)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<List<SquadPlayerWithInfo>> getSquadPlayers(int squadId) async {
    final query = select(squadPlayers).join([
      innerJoin(players, players.id.equalsExp(squadPlayers.playerId)),
    ])
      ..where(squadPlayers.squadId.equals(squadId));

    final rows = await query.get();
    return rows.map((row) {
      return SquadPlayerWithInfo(
        squadPlayer: row.readTable(squadPlayers),
        player: row.readTable(players),
      );
    }).toList();
  }

  Future<int> insertSquad(SquadsCompanion entry) =>
      into(squads).insert(entry);

  Future<bool> updateSquad(SquadsCompanion entry) =>
      update(squads).replace(entry);

  Future<int> deleteSquadById(int id) async {
    await (delete(squadPlayers)..where((t) => t.squadId.equals(id))).go();
    return (delete(squads)..where((t) => t.id.equals(id))).go();
  }

  Future<void> replaceSquadPlayers(
    int squadId,
    List<SquadPlayersCompanion> newPlayers,
  ) async {
    await db.transaction(() async {
      await (delete(squadPlayers)..where((t) => t.squadId.equals(squadId)))
          .go();
      for (final player in newPlayers) {
        await into(squadPlayers).insert(player);
      }
      await (update(squads)..where((t) => t.id.equals(squadId))).write(
        SquadsCompanion(updatedAt: Value(DateTime.now())),
      );
    });
  }

  Future<int> getSquadPlayerCount(int squadId) async {
    final count = countAll();
    final query = selectOnly(squadPlayers)
      ..addColumns([count])
      ..where(squadPlayers.squadId.equals(squadId));
    final result = await query.getSingle();
    return result.read(count) ?? 0;
  }
}

class SquadPlayerWithInfo {
  final SquadPlayer squadPlayer;
  final Player player;

  SquadPlayerWithInfo({required this.squadPlayer, required this.player});
}
