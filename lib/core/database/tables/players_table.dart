// Players database table definition
import 'package:drift/drift.dart';

class Players extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 50)();
  IntColumn get jerseyNumber => integer().nullable()();
  TextColumn get preferredPosition =>
      text().withDefault(const Constant('ANY'))(); // GK, DEF, MID, FWD, ANY
  TextColumn get phone => text().nullable()();
  RealColumn get overallRating => real().withDefault(const Constant(5.0))();
  IntColumn get totalMatches => integer().withDefault(const Constant(0))();
  IntColumn get totalGoals => integer().withDefault(const Constant(0))();
  IntColumn get totalAssists => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
}
