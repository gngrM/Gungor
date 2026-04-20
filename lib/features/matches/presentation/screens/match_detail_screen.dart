// Match detail screen - shows match details with player stats table
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/providers/database_provider.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/widgets/confirmation_dialog.dart';
import '../../domain/match_model.dart';
import '../providers/match_providers.dart';

@RoutePage()
class MatchDetailScreen extends ConsumerWidget {
  final int matchId;
  const MatchDetailScreen({super.key, required this.matchId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final matchAsync = ref.watch(matchDetailProvider(matchId));
    final theme = Theme.of(context);
    final dateFormat = DateFormat('dd MMMM yyyy, EEEE', 'tr');

    return matchAsync.when(
      data: (match) {
        if (match == null) {
          return Scaffold(
            appBar: AppBar(title: const Text(AppStrings.matchDetail)),
            body: const Center(child: Text('Mac bulunamadi')),
          );
        }

        return Scaffold(
          appBar: AppBar(
            title: const Text(AppStrings.matchDetail),
            actions: [
              IconButton(
                icon: const Icon(Icons.edit),
                tooltip: AppStrings.edit,
                onPressed: () async {
                  await context.router
                      .push(MatchFormRoute(matchId: match.id));
                  ref.invalidate(matchDetailProvider(matchId));
                },
              ),
              IconButton(
                icon: const Icon(Icons.delete_outline),
                tooltip: AppStrings.delete,
                onPressed: () => _deleteMatch(context, ref, match),
              ),
            ],
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Date
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.calendar_today),
                    title: Text(dateFormat.format(match.matchDate)),
                  ),
                ),

                const SizedBox(height: 16),

                // Score card
                _buildScoreCard(theme, match),

                const SizedBox(height: 16),

                // Notes
                if (match.notes != null && match.notes!.isNotEmpty) ...[
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.notes),
                      title: Text(match.notes!),
                      subtitle: const Text(AppStrings.notes),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],

                // Player stats
                if (match.playerStats.isNotEmpty) ...[
                  Text(
                    'Oyuncu Istatistikleri',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _buildStatsTable(theme, match),
                ],
              ],
            ),
          ),
        );
      },
      loading: () => Scaffold(
        appBar: AppBar(title: const Text(AppStrings.matchDetail)),
        body: const Center(child: CircularProgressIndicator()),
      ),
      error: (_, _) => Scaffold(
        appBar: AppBar(title: const Text(AppStrings.matchDetail)),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.red),
              const SizedBox(height: 16),
              Text(AppStrings.error, style: theme.textTheme.titleMedium),
              TextButton(
                onPressed: () => ref.invalidate(matchDetailProvider(matchId)),
                child: const Text(AppStrings.retry),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildScoreCard(ThemeData theme, MatchModel match) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Row(
          children: [
            Expanded(
              child: Text(
                match.squadAName,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                color: theme.colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '${match.scoreA} - ${match.scoreB}',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.onPrimaryContainer,
                ),
              ),
            ),
            Expanded(
              child: Text(
                match.squadBName,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsTable(ThemeData theme, MatchModel match) {
    // Sort by rating descending
    final sortedStats = List<MatchPlayerStatModel>.from(match.playerStats)
      ..sort((a, b) => b.rating.compareTo(a.rating));

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Table(
          columnWidths: const {
            0: FlexColumnWidth(3), // Name
            1: FlexColumnWidth(1), // Goals
            2: FlexColumnWidth(1), // Assists
            3: FlexColumnWidth(1.2), // Rating
          },
          children: [
            // Header
            TableRow(
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: theme.colorScheme.outlineVariant,
                  ),
                ),
              ),
              children: [
                _tableHeader(theme, 'Oyuncu'),
                _tableHeader(theme, AppStrings.goals),
                _tableHeader(theme, AppStrings.assists),
                _tableHeader(theme, AppStrings.rating),
              ],
            ),
            // Data rows
            ...sortedStats.map((stat) {
              final ratingColor = _ratingColor(stat.rating);
              return TableRow(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 10, horizontal: 8),
                    child: Text(
                      stat.player?.name ?? 'Oyuncu #${stat.playerId}',
                      style: theme.textTheme.bodyMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Text(
                      '${stat.goals}',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight:
                            stat.goals > 0 ? FontWeight.bold : null,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Text(
                      '${stat.assists}',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight:
                            stat.assists > 0 ? FontWeight.bold : null,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: ratingColor.withAlpha(25),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        stat.rating.toStringAsFixed(1),
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: ratingColor,
                        ),
                      ),
                    ),
                  ),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _tableHeader(ThemeData theme, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      child: Text(
        text,
        style: theme.textTheme.labelMedium?.copyWith(
          fontWeight: FontWeight.w600,
          color: theme.colorScheme.onSurfaceVariant,
        ),
        textAlign: text == 'Oyuncu' ? TextAlign.left : TextAlign.center,
      ),
    );
  }

  Color _ratingColor(double r) {
    if (r >= 7.0) return const Color(0xFF2E7D32);
    if (r >= 5.0) return const Color(0xFFF9A825);
    return const Color(0xFFC62828);
  }

  Future<void> _deleteMatch(
      BuildContext context, WidgetRef ref, MatchModel match) async {
    final confirmed = await showConfirmationDialog(
      context,
      title: AppStrings.areYouSure,
      message: AppStrings.deleteMatchConfirm,
    );
    if (confirmed && context.mounted) {
      await ref.read(matchRepositoryProvider).delete(match.id);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text(AppStrings.matchDeleted)),
        );
        context.router.maybePop();
      }
    }
  }
}
