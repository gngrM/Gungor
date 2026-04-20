// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'squad_dao.dart';

// ignore_for_file: type=lint
mixin _$SquadDaoMixin on DatabaseAccessor<AppDatabase> {
  $SquadsTable get squads => attachedDatabase.squads;
  $PlayersTable get players => attachedDatabase.players;
  $SquadPlayersTable get squadPlayers => attachedDatabase.squadPlayers;
  SquadDaoManager get managers => SquadDaoManager(this);
}

class SquadDaoManager {
  final _$SquadDaoMixin _db;
  SquadDaoManager(this._db);
  $$SquadsTableTableManager get squads =>
      $$SquadsTableTableManager(_db.attachedDatabase, _db.squads);
  $$PlayersTableTableManager get players =>
      $$PlayersTableTableManager(_db.attachedDatabase, _db.players);
  $$SquadPlayersTableTableManager get squadPlayers =>
      $$SquadPlayersTableTableManager(_db.attachedDatabase, _db.squadPlayers);
}
