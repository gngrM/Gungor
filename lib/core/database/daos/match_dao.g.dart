// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'match_dao.dart';

// ignore_for_file: type=lint
mixin _$MatchDaoMixin on DatabaseAccessor<AppDatabase> {
  $SquadsTable get squads => attachedDatabase.squads;
  $MatchesTable get matches => attachedDatabase.matches;
  $PlayersTable get players => attachedDatabase.players;
  $MatchPlayerStatsTable get matchPlayerStats =>
      attachedDatabase.matchPlayerStats;
  MatchDaoManager get managers => MatchDaoManager(this);
}

class MatchDaoManager {
  final _$MatchDaoMixin _db;
  MatchDaoManager(this._db);
  $$SquadsTableTableManager get squads =>
      $$SquadsTableTableManager(_db.attachedDatabase, _db.squads);
  $$MatchesTableTableManager get matches =>
      $$MatchesTableTableManager(_db.attachedDatabase, _db.matches);
  $$PlayersTableTableManager get players =>
      $$PlayersTableTableManager(_db.attachedDatabase, _db.players);
  $$MatchPlayerStatsTableTableManager get matchPlayerStats =>
      $$MatchPlayerStatsTableTableManager(
        _db.attachedDatabase,
        _db.matchPlayerStats,
      );
}
