// Match form screen - create/edit match with date, teams, score, player stats
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/providers/database_provider.dart';
import '../../../players/domain/player_model.dart';
import '../../../players/presentation/providers/player_providers.dart';
import '../../domain/match_model.dart';
import '../widgets/score_input_widget.dart';
import '../widgets/player_rating_row.dart';

@RoutePage()
class MatchFormScreen extends ConsumerStatefulWidget {
  final int? matchId;
  const MatchFormScreen({super.key, this.matchId});

  @override
  ConsumerState<MatchFormScreen> createState() => _MatchFormScreenState();
}

class _MatchFormScreenState extends ConsumerState<MatchFormScreen> {
  final _teamAController = TextEditingController(text: AppStrings.teamA);
  final _teamBController = TextEditingController(text: AppStrings.teamB);
  final _notesController = TextEditingController();

  DateTime _matchDate = DateTime.now();
  int _scoreA = 0;
  int _scoreB = 0;
  bool _isSaving = false;
  bool _initialized = false;

  // Player stats tracking
  List<PlayerMatchStat> _playerStats = [];
  List<PlayerModel> _availablePlayers = [];
  final Set<int> _selectedPlayerIds = {};

  @override
  void dispose() {
    _teamAController.dispose();
    _teamBController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _initializeForm() {
    if (_initialized) return;
    _initialized = true;

    if (widget.matchId != null) {
      Future.microtask(() async {
        final repo = ref.read(matchRepositoryProvider);
        final match = await repo.getWithStats(widget.matchId!);
        if (match != null && mounted) {
          setState(() {
            _teamAController.text = match.squadAName;
            _teamBController.text = match.squadBName;
            _notesController.text = match.notes ?? '';
            _matchDate = match.matchDate;
            _scoreA = match.scoreA;
            _scoreB = match.scoreB;
            _playerStats = match.playerStats.map((ps) {
              return PlayerMatchStat(
                player: ps.player ??
                    PlayerModel(id: ps.playerId, name: 'Oyuncu #${ps.playerId}'),
                goals: ps.goals,
                assists: ps.assists,
                rating: ps.rating,
              );
            }).toList();
            _selectedPlayerIds
                .addAll(_playerStats.map((ps) => ps.player.id));
          });
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    _initializeForm();

    final theme = Theme.of(context);
    final dateFormat = DateFormat('dd MMMM yyyy', 'tr');

    // Watch available players
    final playersAsync = ref.watch(playerListProvider);
    playersAsync.whenData((players) {
      _availablePlayers = players;
    });

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.matchId != null ? AppStrings.editMatch : AppStrings.newMatch,
        ),
        actions: [
          TextButton.icon(
            onPressed: _isSaving ? null : () => _save(context),
            icon: _isSaving
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.check),
            label: const Text(AppStrings.save),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Match date picker
            Card(
              child: ListTile(
                leading: const Icon(Icons.calendar_today),
                title: Text(dateFormat.format(_matchDate)),
                subtitle: const Text(AppStrings.matchDate),
                trailing: const Icon(Icons.edit_calendar),
                onTap: () => _pickDate(context),
              ),
            ),

            const SizedBox(height: 16),

            // Team names
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _teamAController,
                    decoration: const InputDecoration(
                      labelText: AppStrings.teamA,
                      border: OutlineInputBorder(),
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextField(
                    controller: _teamBController,
                    decoration: const InputDecoration(
                      labelText: AppStrings.teamB,
                      border: OutlineInputBorder(),
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Score input
            ScoreInputWidget(
              teamAName: _teamAController.text,
              teamBName: _teamBController.text,
              scoreA: _scoreA,
              scoreB: _scoreB,
              onScoreAChanged: (v) => setState(() => _scoreA = v),
              onScoreBChanged: (v) => setState(() => _scoreB = v),
            ),

            const SizedBox(height: 16),

            // Notes
            TextField(
              controller: _notesController,
              decoration: const InputDecoration(
                labelText: AppStrings.notes,
                border: OutlineInputBorder(),
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              ),
              maxLines: 2,
            ),

            const SizedBox(height: 24),

            // Player stats section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Oyuncu Istatistikleri',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                TextButton.icon(
                  onPressed: () => _showPlayerSelector(context),
                  icon: const Icon(Icons.person_add, size: 18),
                  label: const Text('Oyuncu Ekle'),
                ),
              ],
            ),
            const SizedBox(height: 8),

            if (_playerStats.isEmpty)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Center(
                    child: Column(
                      children: [
                        Icon(
                          Icons.people_outline,
                          size: 36,
                          color: theme.colorScheme.onSurfaceVariant
                              .withAlpha(120),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Maca katilan oyunculari ekleyin',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            else
              ..._playerStats.map((stat) {
                return Dismissible(
                  key: ValueKey('stat_${stat.player.id}'),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 16),
                    child: const Icon(Icons.delete, color: Colors.red),
                  ),
                  onDismissed: (_) {
                    setState(() {
                      _selectedPlayerIds.remove(stat.player.id);
                      _playerStats.removeWhere(
                          (ps) => ps.player.id == stat.player.id);
                    });
                  },
                  child: PlayerRatingRow(
                    stat: stat,
                    onChanged: (updatedStat) {
                      setState(() {});
                    },
                  ),
                );
              }),

            const SizedBox(height: 80), // Space for FAB
          ],
        ),
      ),
    );
  }

  Future<void> _pickDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _matchDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      locale: const Locale('tr'),
    );
    if (picked != null) {
      setState(() => _matchDate = picked);
    }
  }

  void _showPlayerSelector(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return DraggableScrollableSheet(
          initialChildSize: 0.6,
          maxChildSize: 0.85,
          minChildSize: 0.3,
          expand: false,
          builder: (_, scrollController) {
            return Column(
              children: [
                Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(top: 8, bottom: 12),
                  decoration: BoxDecoration(
                    color: Theme.of(ctx)
                        .colorScheme
                        .onSurfaceVariant
                        .withAlpha(80),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Text(
                  AppStrings.selectPlayer,
                  style: Theme.of(ctx).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: _availablePlayers.isEmpty
                      ? const Center(child: Text(AppStrings.noPlayersYet))
                      : ListView.builder(
                          controller: scrollController,
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          itemCount: _availablePlayers.length,
                          itemBuilder: (_, index) {
                            final player = _availablePlayers[index];
                            final isAdded =
                                _selectedPlayerIds.contains(player.id);

                            return ListTile(
                              leading: CircleAvatar(
                                backgroundColor: isAdded
                                    ? Colors.grey.withAlpha(100)
                                    : Theme.of(ctx)
                                        .colorScheme
                                        .primaryContainer,
                                child: Text(
                                  player.jerseyNumber?.toString() ?? '?',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: isAdded
                                        ? Colors.grey
                                        : Theme.of(ctx)
                                            .colorScheme
                                            .onPrimaryContainer,
                                  ),
                                ),
                              ),
                              title: Text(
                                player.name,
                                style: TextStyle(
                                  color: isAdded ? Colors.grey : null,
                                ),
                              ),
                              subtitle: Text(player.preferredPosition),
                              trailing: isAdded
                                  ? const Icon(Icons.check,
                                      color: Colors.grey, size: 18)
                                  : const Icon(Icons.add, size: 18),
                              onTap: isAdded
                                  ? null
                                  : () {
                                      setState(() {
                                        _selectedPlayerIds.add(player.id);
                                        _playerStats.add(
                                          PlayerMatchStat(player: player),
                                        );
                                      });
                                      Navigator.of(ctx).pop();
                                    },
                            );
                          },
                        ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Future<void> _save(BuildContext context) async {
    final teamAName = _teamAController.text.trim();
    final teamBName = _teamBController.text.trim();

    if (teamAName.isEmpty || teamBName.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Takim isimlerini giriniz')),
      );
      return;
    }

    setState(() => _isSaving = true);

    try {
      final repo = ref.read(matchRepositoryProvider);
      int matchId;

      if (widget.matchId != null) {
        matchId = widget.matchId!;
        await repo.update(MatchModel(
          id: matchId,
          squadAName: teamAName,
          squadBName: teamBName,
          scoreA: _scoreA,
          scoreB: _scoreB,
          matchDate: _matchDate,
          notes: _notesController.text.trim().isNotEmpty
              ? _notesController.text.trim()
              : null,
        ));
      } else {
        matchId = await repo.create(
          squadAName: teamAName,
          squadBName: teamBName,
          scoreA: _scoreA,
          scoreB: _scoreB,
          matchDate: _matchDate,
          notes: _notesController.text.trim().isNotEmpty
              ? _notesController.text.trim()
              : null,
        );
      }

      // Save player stats
      if (_playerStats.isNotEmpty) {
        final stats = _playerStats.map((ps) {
          return MatchPlayerStatModel(
            id: 0,
            matchId: matchId,
            playerId: ps.player.id,
            goals: ps.goals,
            assists: ps.assists,
            rating: ps.rating,
          );
        }).toList();
        await repo.savePlayerStats(matchId, stats);
      }

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(AppStrings.matchSaved),
            duration: Duration(seconds: 2),
          ),
        );
        context.router.maybePop();
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${AppStrings.error}: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }
}
