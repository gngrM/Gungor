// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stats_dao.dart';

// ignore_for_file: type=lint
mixin _$StatsDaoMixin on DatabaseAccessor<AppDatabase> {
  $PlayersTable get players => attachedDatabase.players;
  $SquadsTable get squads => attachedDatabase.squads;
  $MatchesTable get matches => attachedDatabase.matches;
  $MatchPlayerStatsTable get matchPlayerStats =>
      attachedDatabase.matchPlayerStats;
  StatsDaoManager get managers => StatsDaoManager(this);
}

class StatsDaoManager {
  final _$StatsDaoMixin _db;
  StatsDaoManager(this._db);
  $$PlayersTableTableManager get players =>
      $$PlayersTableTableManager(_db.attachedDatabase, _db.players);
  $$SquadsTableTableManager get squads =>
      $$SquadsTableTableManager(_db.attachedDatabase, _db.squads);
  $$MatchesTableTableManager get matches =>
      $$MatchesTableTableManager(_db.attachedDatabase, _db.matches);
  $$MatchPlayerStatsTableTableManager get matchPlayerStats =>
      $$MatchPlayerStatsTableTableManager(
        _db.attachedDatabase,
        _db.matchPlayerStats,
      );
}
