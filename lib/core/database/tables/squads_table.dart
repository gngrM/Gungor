// Squads database table definition
import 'package:drift/drift.dart';

class Squads extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 100)();
  TextColumn get formationType => text()(); // "3-2-1", "2-3-1" etc.
  IntColumn get pitchFormat => integer()(); // 5, 6, or 7
  IntColumn get teamColorValue => integer()(); // Color.value
  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt =>
      dateTime().withDefault(currentDateAndTime)();
}
