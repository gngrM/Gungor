// Match providers - list stream, form state management
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/database_provider.dart';
import '../../domain/match_model.dart';

/// Streams all matches from database, ordered by date descending
final matchListProvider = StreamProvider<List<MatchModel>>((ref) {
  return ref.watch(matchRepositoryProvider).watchAll();
});

/// Match detail provider - loads a specific match with player stats
final matchDetailProvider =
    FutureProvider.family<MatchModel?, int>((ref, matchId) async {
  return ref.watch(matchRepositoryProvider).getWithStats(matchId);
});
