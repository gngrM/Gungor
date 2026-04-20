// Squad repository - bridges DAO and domain model
import 'package:drift/drift.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/daos/squad_dao.dart';
import '../../players/domain/player_model.dart';
import '../domain/squad_model.dart';

class SquadRepository {
  final SquadDao _dao;

  SquadRepository(this._dao);

  Stream<List<SquadModel>> watchAll() {
    return _dao.watchAllSquads().map(
          (rows) => rows.map((r) => _toModel(r, [])).toList(),
        );
  }

  Future<SquadModel?> getWithPlayers(int id) async {
    final squad = await _dao.getSquadById(id);
    if (squad == null) return null;

    final playerRows = await _dao.getSquadPlayers(id);
    return _toModel(squad, playerRows);
  }

  Future<int> create({
    required String name,
    required String formationType,
    required int pitchFormat,
    required int teamColorValue,
  }) {
    return _dao.insertSquad(
      SquadsCompanion.insert(
        name: name,
        formationType: formationType,
        pitchFormat: pitchFormat,
        teamColorValue: teamColorValue,
      ),
    );
  }

  Future<void> update(SquadModel squad) async {
    await _dao.updateSquad(
      SquadsCompanion(
        id: Value(squad.id),
        name: Value(squad.name),
        formationType: Value(squad.formationType),
        pitchFormat: Value(squad.pitchFormat),
        teamColorValue: Value(squad.teamColorValue),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> saveWithPlayers(SquadModel squad) async {
    // Update squad info
    await update(squad);

    // Replace all squad players
    final playerCompanions = squad.players.map((p) {
      return SquadPlayersCompanion.insert(
        squadId: squad.id,
        playerId: p.playerId,
        positionX: p.positionX,
        positionY: p.positionY,
        assignedPosition: p.assignedPosition,
      );
    }).toList();

    await _dao.replaceSquadPlayers(squad.id, playerCompanions);
  }

  Future<void> delete(int id) async {
    await _dao.deleteSquadById(id);
  }

  Future<int> getPlayerCount(int squadId) async {
    return _dao.getSquadPlayerCount(squadId);
  }

  SquadModel _toModel(Squad row, List<SquadPlayerWithInfo> playerRows) {
    return SquadModel(
      id: row.id,
      name: row.name,
      formationType: row.formationType,
      pitchFormat: row.pitchFormat,
      teamColorValue: row.teamColorValue,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
      players: playerRows.map((sp) {
        return SquadPlayerModel(
          id: sp.squadPlayer.id,
          squadId: sp.squadPlayer.squadId,
          playerId: sp.squadPlayer.playerId,
          positionX: sp.squadPlayer.positionX,
          positionY: sp.squadPlayer.positionY,
          assignedPosition: sp.squadPlayer.assignedPosition,
          player: PlayerModel(
            id: sp.player.id,
            name: sp.player.name,
            jerseyNumber: sp.player.jerseyNumber,
            preferredPosition: sp.player.preferredPosition,
            phone: sp.player.phone,
            overallRating: sp.player.overallRating,
            totalMatches: sp.player.totalMatches,
            totalGoals: sp.player.totalGoals,
            totalAssists: sp.player.totalAssists,
            createdAt: sp.player.createdAt,
          ),
        );
      }).toList(),
    );
  }
}
