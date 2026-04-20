// Riverpod providers for database, DAOs, and repositories
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../database/app_database.dart';
import '../../features/players/data/player_repository.dart';
import '../../features/squads/data/squad_repository.dart';
import '../../features/matches/data/match_repository.dart';
import '../../features/statistics/data/statistics_repository.dart';

// Singleton database instance
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(() => db.close());
  return db;
});

// DAO providers
final playerDaoProvider = Provider((ref) {
  return ref.watch(appDatabaseProvider).playerDao;
});

final squadDaoProvider = Provider((ref) {
  return ref.watch(appDatabaseProvider).squadDao;
});

final matchDaoProvider = Provider((ref) {
  return ref.watch(appDatabaseProvider).matchDao;
});

final statsDaoProvider = Provider((ref) {
  return ref.watch(appDatabaseProvider).statsDao;
});

// Repository providers
final playerRepositoryProvider = Provider((ref) {
  return PlayerRepository(ref.watch(playerDaoProvider));
});

final squadRepositoryProvider = Provider((ref) {
  return SquadRepository(ref.watch(squadDaoProvider));
});

final matchRepositoryProvider = Provider((ref) {
  return MatchRepository(ref.watch(matchDaoProvider));
});

final statisticsRepositoryProvider = Provider((ref) {
  return StatisticsRepository(ref.watch(statsDaoProvider));
});
