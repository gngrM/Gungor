// Match repository - bridges DAO and domain model
import 'package:drift/drift.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/daos/match_dao.dart';
import '../../players/domain/player_model.dart';
import '../domain/match_model.dart';

class MatchRepository {
  final MatchDao _dao;

  MatchRepository(this._dao);

  Stream<List<MatchModel>> watchAll() {
    return _dao.watchAllMatches().map(
          (rows) => rows.map((r) => _toModel(r, [])).toList(),
        );
  }

  Future<MatchModel?> getWithStats(int id) async {
    final match = await _dao.getMatchById(id);
    if (match == null) return null;

    final statRows = await _dao.getMatchStats(id);
    return _toModel(match, statRows);
  }

  Future<int> create({
    int? squadAId,
    int? squadBId,
    required String squadAName,
    required String squadBName,
    required DateTime matchDate,
    int scoreA = 0,
    int scoreB = 0,
    String? notes,
  }) {
    return _dao.insertMatch(
      MatchesCompanion.insert(
        squadAId: Value(squadAId),
        squadBId: Value(squadBId),
        squadAName: Value(squadAName),
        squadBName: Value(squadBName),
        matchDate: matchDate,
        scoreA: Value(scoreA),
        scoreB: Value(scoreB),
        notes: Value(notes),
      ),
    );
  }

  Future<void> update(MatchModel match) async {
    await _dao.updateMatch(
      MatchesCompanion(
        id: Value(match.id),
        squadAId: Value(match.squadAId),
        squadBId: Value(match.squadBId),
        squadAName: Value(match.squadAName),
        squadBName: Value(match.squadBName),
        scoreA: Value(match.scoreA),
        scoreB: Value(match.scoreB),
        matchDate: Value(match.matchDate),
        notes: Value(match.notes),
      ),
    );
  }

  Future<void> savePlayerStats(
      int matchId, List<MatchPlayerStatModel> stats) async {
    final companions = stats.map((s) {
      return MatchPlayerStatsCompanion.insert(
        matchId: matchId,
        playerId: s.playerId,
        goals: Value(s.goals),
        assists: Value(s.assists),
        rating: Value(s.rating),
      );
    }).toList();

    await _dao.saveMatchStats(matchId, companions);
  }

  Future<void> delete(int id) async {
    await _dao.deleteMatchById(id);
  }

  MatchModel _toModel(Matche row, List<MatchPlayerStatWithPlayer> statRows) {
    return MatchModel(
      id: row.id,
      squadAId: row.squadAId,
      squadBId: row.squadBId,
      squadAName: row.squadAName,
      squadBName: row.squadBName,
      scoreA: row.scoreA,
      scoreB: row.scoreB,
      matchDate: row.matchDate,
      notes: row.notes,
      createdAt: row.createdAt,
      playerStats: statRows.map((sp) {
        return MatchPlayerStatModel(
          id: sp.stat.id,
          matchId: sp.stat.matchId,
          playerId: sp.stat.playerId,
          goals: sp.stat.goals,
          assists: sp.stat.assists,
          rating: sp.stat.rating,
          player: PlayerModel(
            id: sp.player.id,
            name: sp.player.name,
            jerseyNumber: sp.player.jerseyNumber,
            preferredPosition: sp.player.preferredPosition,
            overallRating: sp.player.overallRating,
            totalMatches: sp.player.totalMatches,
            totalGoals: sp.player.totalGoals,
            totalAssists: sp.player.totalAssists,
          ),
        );
      }).toList(),
    );
  }
}
