// Player repository - bridges DAO and domain model
import 'package:drift/drift.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/daos/player_dao.dart';
import '../domain/player_model.dart';

class PlayerRepository {
  final PlayerDao _dao;

  PlayerRepository(this._dao);

  Stream<List<PlayerModel>> watchAll() {
    return _dao.watchAllPlayers().map(
          (rows) => rows.map(_toModel).toList(),
        );
  }

  Future<List<PlayerModel>> getAll() async {
    final rows = await _dao.getAllPlayers();
    return rows.map(_toModel).toList();
  }

  Future<PlayerModel?> getById(int id) async {
    final row = await _dao.getPlayerById(id);
    return row != null ? _toModel(row) : null;
  }

  Future<List<PlayerModel>> search(String query) async {
    final rows = await _dao.searchPlayers(query);
    return rows.map(_toModel).toList();
  }

  Future<int> create({
    required String name,
    int? jerseyNumber,
    String preferredPosition = 'ANY',
    String? phone,
  }) {
    return _dao.insertPlayer(
      PlayersCompanion.insert(
        name: name,
        jerseyNumber: Value(jerseyNumber),
        preferredPosition: Value(preferredPosition),
        phone: Value(phone),
      ),
    );
  }

  Future<void> update(PlayerModel player) async {
    await _dao.updatePlayer(
      PlayersCompanion(
        id: Value(player.id),
        name: Value(player.name),
        jerseyNumber: Value(player.jerseyNumber),
        preferredPosition: Value(player.preferredPosition),
        phone: Value(player.phone),
        overallRating: Value(player.overallRating),
        totalMatches: Value(player.totalMatches),
        totalGoals: Value(player.totalGoals),
        totalAssists: Value(player.totalAssists),
      ),
    );
  }

  Future<void> delete(int id) async {
    await _dao.deletePlayerById(id);
  }

  PlayerModel _toModel(Player row) {
    return PlayerModel(
      id: row.id,
      name: row.name,
      jerseyNumber: row.jerseyNumber,
      preferredPosition: row.preferredPosition,
      phone: row.phone,
      overallRating: row.overallRating,
      totalMatches: row.totalMatches,
      totalGoals: row.totalGoals,
      totalAssists: row.totalAssists,
      createdAt: row.createdAt,
    );
  }
}
