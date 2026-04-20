// Random team generator screen - player selection, team count, balance toggle, generate
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../players/domain/player_model.dart';
import '../../../players/presentation/providers/player_providers.dart';
import '../providers/random_team_providers.dart';
import '../widgets/team_display_widget.dart';

@RoutePage()
class RandomTeamScreen extends ConsumerStatefulWidget {
  const RandomTeamScreen({super.key});

  @override
  ConsumerState<RandomTeamScreen> createState() => _RandomTeamScreenState();
}

class _RandomTeamScreenState extends ConsumerState<RandomTeamScreen> {
  final Set<int> _selectedPlayerIds = {};
  bool _showResults = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final playersAsync = ref.watch(playerListProvider);
    final teamCount = ref.watch(teamCountProvider);
    final balanced = ref.watch(balanceByRatingProvider);
    final generatedTeams = ref.watch(generatedTeamsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.randomTeams),
      ),
      body: playersAsync.when(
        data: (allPlayers) {
          if (allPlayers.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.people_outline,
                    size: 64,
                    color: theme.colorScheme.onSurfaceVariant.withAlpha(120),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    AppStrings.noPlayersYet,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Rastgele takim olusturmak icin once oyuncu ekleyin.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (!_showResults) ...[
                  // Settings
                  _buildSettings(theme, teamCount, balanced),
                  const SizedBox(height: 16),

                  // Player selection
                  _buildPlayerSelection(theme, allPlayers),
                  const SizedBox(height: 16),

                  // Generate button
                  _buildGenerateButton(theme, allPlayers, teamCount, balanced),
                ] else ...[
                  // Back to selection
                  _buildResultsHeader(theme),
                  const SizedBox(height: 12),

                  // Generated teams
                  ...generatedTeams.asMap().entries.map((entry) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: TeamDisplayWidget(
                        teamIndex: entry.key,
                        players: entry.value,
                      ),
                    );
                  }),
                  const SizedBox(height: 16),

                  // Reshuffle + back buttons
                  _buildActionButtons(theme, allPlayers, teamCount, balanced),
                ],

                const SizedBox(height: 80),
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) => const Center(child: Text(AppStrings.error)),
      ),
    );
  }

  Widget _buildSettings(ThemeData theme, int teamCount, bool balanced) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Ayarlar',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            // Team count
            Row(
              children: [
                const Icon(Icons.groups, size: 20),
                const SizedBox(width: 8),
                Text(
                  AppStrings.teamCount,
                  style: theme.textTheme.bodyMedium,
                ),
                const Spacer(),
                SegmentedButton<int>(
                  segments: const [
                    ButtonSegment(value: 2, label: Text('2')),
                    ButtonSegment(value: 3, label: Text('3')),
                    ButtonSegment(value: 4, label: Text('4')),
                  ],
                  selected: {teamCount},
                  onSelectionChanged: (s) {
                    if (s.isNotEmpty) {
                      ref.read(teamCountProvider.notifier).set(s.first);
                    }
                  },
                  showSelectedIcon: false,
                  style: const ButtonStyle(
                    visualDensity: VisualDensity.compact,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            // Balance toggle
            SwitchListTile(
              dense: true,
              contentPadding: EdgeInsets.zero,
              secondary: const Icon(Icons.balance, size: 20),
              title: Text(
                AppStrings.balanceByRating,
                style: theme.textTheme.bodyMedium,
              ),
              value: balanced,
              onChanged: (v) =>
                  ref.read(balanceByRatingProvider.notifier).set(v),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlayerSelection(ThemeData theme, List<PlayerModel> allPlayers) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  '${AppStrings.selectPlayers} (${_selectedPlayerIds.length}/${allPlayers.length})',
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () {
                    setState(() {
                      if (_selectedPlayerIds.length == allPlayers.length) {
                        _selectedPlayerIds.clear();
                      } else {
                        _selectedPlayerIds
                            .addAll(allPlayers.map((p) => p.id));
                      }
                    });
                  },
                  child: Text(
                    _selectedPlayerIds.length == allPlayers.length
                        ? 'Temizle'
                        : AppStrings.selectAll,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            // Player checkboxes
            ...allPlayers.map((player) {
              final isSelected = _selectedPlayerIds.contains(player.id);
              return CheckboxListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                value: isSelected,
                onChanged: (v) {
                  setState(() {
                    if (v == true) {
                      _selectedPlayerIds.add(player.id);
                    } else {
                      _selectedPlayerIds.remove(player.id);
                    }
                  });
                },
                title: Row(
                  children: [
                    CircleAvatar(
                      radius: 14,
                      backgroundColor: theme.colorScheme.primaryContainer,
                      child: Text(
                        player.jerseyNumber?.toString() ?? '?',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: theme.colorScheme.onPrimaryContainer,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        player.name,
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.star, size: 12, color: Color(0xFFF9A825)),
                        const SizedBox(width: 2),
                        Text(
                          player.overallRating.toStringAsFixed(1),
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildGenerateButton(
    ThemeData theme,
    List<PlayerModel> allPlayers,
    int teamCount,
    bool balanced,
  ) {
    final selectedPlayers =
        allPlayers.where((p) => _selectedPlayerIds.contains(p.id)).toList();
    final hasEnough = selectedPlayers.length >= teamCount;

    return SizedBox(
      width: double.infinity,
      child: FilledButton.icon(
        onPressed: hasEnough
            ? () {
                ref.read(generatedTeamsProvider.notifier).generate(
                      selectedPlayers,
                      teamCount,
                      balanced,
                    );
                setState(() => _showResults = true);
              }
            : null,
        icon: const Icon(Icons.shuffle),
        label: Text(AppStrings.generateTeams),
        style: FilledButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
    );
  }

  Widget _buildResultsHeader(ThemeData theme) {
    return Row(
      children: [
        IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            setState(() => _showResults = false);
          },
        ),
        Text(
          'Olusturulan Takimlar',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons(
    ThemeData theme,
    List<PlayerModel> allPlayers,
    int teamCount,
    bool balanced,
  ) {
    final selectedPlayers =
        allPlayers.where((p) => _selectedPlayerIds.contains(p.id)).toList();

    return Row(
      children: [
        // Reshuffle
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () {
              ref.read(generatedTeamsProvider.notifier).generate(
                    selectedPlayers,
                    teamCount,
                    balanced,
                  );
            },
            icon: const Icon(Icons.shuffle),
            label: const Text(AppStrings.reshuffleTeams),
          ),
        ),
        const SizedBox(width: 12),
        // Back to selection
        Expanded(
          child: FilledButton.icon(
            onPressed: () {
              setState(() => _showResults = false);
            },
            icon: const Icon(Icons.edit),
            label: const Text('Oyunculari Degistir'),
          ),
        ),
      ],
    );
  }
}
