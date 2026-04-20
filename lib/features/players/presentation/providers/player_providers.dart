// Riverpod providers for player list, search, and filtering
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/database_provider.dart';
import '../../domain/player_model.dart';

/// Streams all players from the database, auto-updates on changes
final playerListProvider = StreamProvider<List<PlayerModel>>((ref) {
  final repository = ref.watch(playerRepositoryProvider);
  return repository.watchAll();
});

/// Current search query for filtering players
class SearchQueryNotifier extends Notifier<String> {
  @override
  String build() => '';

  void set(String value) => state = value;
  void clear() => state = '';
}

final playerSearchQueryProvider =
    NotifierProvider<SearchQueryNotifier, String>(SearchQueryNotifier.new);

/// Current position filter (null = all positions)
class PositionFilterNotifier extends Notifier<String?> {
  @override
  String? build() => null;

  void set(String? value) => state = value;
}

final playerPositionFilterProvider =
    NotifierProvider<PositionFilterNotifier, String?>(
        PositionFilterNotifier.new);

/// Filtered player list based on search query and position filter
final filteredPlayersProvider =
    Provider<AsyncValue<List<PlayerModel>>>((ref) {
  final playersAsync = ref.watch(playerListProvider);
  final searchQuery =
      ref.watch(playerSearchQueryProvider).toLowerCase().trim();
  final positionFilter = ref.watch(playerPositionFilterProvider);

  return playersAsync.whenData((players) {
    var filtered = players;

    // Apply search filter
    if (searchQuery.isNotEmpty) {
      filtered = filtered.where((player) {
        return player.name.toLowerCase().contains(searchQuery) ||
            (player.phone?.contains(searchQuery) ?? false) ||
            (player.jerseyNumber?.toString().contains(searchQuery) ?? false);
      }).toList();
    }

    // Apply position filter
    if (positionFilter != null) {
      filtered = filtered.where((player) {
        return player.preferredPosition == positionFilter;
      }).toList();
    }

    return filtered;
  });
});
