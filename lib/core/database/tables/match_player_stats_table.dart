// Match player statistics table
import 'package:drift/drift.dart';
import 'matches_table.dart';
import 'players_table.dart';

class MatchPlayerStats extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get matchId => integer().references(Matches, #id)();
  IntColumn get playerId => integer().references(Players, #id)();
  IntColumn get goals => integer().withDefault(const Constant(0))();
  IntColumn get assists => integer().withDefault(const Constant(0))();
  RealColumn get rating => real().withDefault(const Constant(5.0))(); // 1-10
}
