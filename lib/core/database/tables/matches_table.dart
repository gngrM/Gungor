// Matches database table definition
import 'package:drift/drift.dart';
import 'squads_table.dart';

class Matches extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get squadAId => integer().nullable().references(Squads, #id)();
  IntColumn get squadBId => integer().nullable().references(Squads, #id)();
  TextColumn get squadAName => text().withDefault(const Constant('Takim A'))();
  TextColumn get squadBName => text().withDefault(const Constant('Takim B'))();
  IntColumn get scoreA => integer().withDefault(const Constant(0))();
  IntColumn get scoreB => integer().withDefault(const Constant(0))();
  DateTimeColumn get matchDate => dateTime()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
}
