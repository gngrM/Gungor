// Main Drift database class
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'tables/players_table.dart';
import 'tables/squads_table.dart';
import 'tables/squad_players_table.dart';
import 'tables/matches_table.dart';
import 'tables/match_player_stats_table.dart';
import 'daos/player_dao.dart';
import 'daos/squad_dao.dart';
import 'daos/match_dao.dart';
import 'daos/stats_dao.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [Players, Squads, SquadPlayers, Matches, MatchPlayerStats],
  daos: [PlayerDao, SquadDao, MatchDao, StatsDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
      },
    );
  }

  static QueryExecutor _openConnection() {
    return driftDatabase(name: 'hali_saha');
  }
}
