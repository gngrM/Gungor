// Random team generator providers - player selection, team generation, serpentine draft
import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../players/domain/player_model.dart';

/// Number of teams to generate (2-4)
class TeamCountNotifier extends Notifier<int> {
  @override
  int build() => 2;
  void set(int value) => state = value.clamp(2, 4);
}

final teamCountProvider =
    NotifierProvider<TeamCountNotifier, int>(TeamCountNotifier.new);

/// Whether to balance teams by rating
class BalanceByRatingNotifier extends Notifier<bool> {
  @override
  bool build() => true;
  void set(bool value) => state = value;
}

final balanceByRatingProvider =
    NotifierProvider<BalanceByRatingNotifier, bool>(BalanceByRatingNotifier.new);

/// Generated teams result
class GeneratedTeamsNotifier extends Notifier<List<List<PlayerModel>>> {
  @override
  List<List<PlayerModel>> build() => [];

  /// Generate teams from selected players using serpentine draft
  void generate(List<PlayerModel> players, int teamCount, bool balanced) {
    if (players.isEmpty || teamCount < 2) {
      state = [];
      return;
    }

    final shuffled = List<PlayerModel>.from(players);

    if (balanced) {
      // Sort by rating descending for serpentine draft
      shuffled.sort((a, b) => b.overallRating.compareTo(a.overallRating));
    } else {
      // Pure random shuffle
      shuffled.shuffle(Random());
    }

    // Initialize teams
    final teams = List.generate(teamCount, (_) => <PlayerModel>[]);

    if (balanced) {
      // Serpentine draft: alternating direction each round
      // Round 1: Team 0, 1, 2, ...
      // Round 2: ... 2, 1, 0
      // Round 3: Team 0, 1, 2, ...
      for (var i = 0; i < shuffled.length; i++) {
        final round = i ~/ teamCount;
        final posInRound = i % teamCount;
        final teamIndex = round.isEven ? posInRound : (teamCount - 1 - posInRound);
        teams[teamIndex].add(shuffled[i]);
      }
    } else {
      // Round-robin distribution
      for (var i = 0; i < shuffled.length; i++) {
        teams[i % teamCount].add(shuffled[i]);
      }
    }

    state = teams;
  }

  void clear() => state = [];
}

final generatedTeamsProvider =
    NotifierProvider<GeneratedTeamsNotifier, List<List<PlayerModel>>>(
        GeneratedTeamsNotifier.new);
