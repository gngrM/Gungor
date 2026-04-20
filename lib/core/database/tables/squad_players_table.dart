// Squad-Player junction table with position data
import 'package:drift/drift.dart';
import 'players_table.dart';
import 'squads_table.dart';

class SquadPlayers extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get squadId => integer().references(Squads, #id)();
  IntColumn get playerId => integer().references(Players, #id)();
  RealColumn get positionX => real()(); // 0.0 - 1.0 normalized
  RealColumn get positionY => real()(); // 0.0 - 1.0 normalized
  TextColumn get assignedPosition => text()(); // GK, DEF, MID, FWD
}
