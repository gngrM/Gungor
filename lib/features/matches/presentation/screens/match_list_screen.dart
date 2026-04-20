// Match list screen - shows match history with date, teams, score
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/widgets/empty_state_widget.dart';
import '../../../../core/providers/database_provider.dart';
import '../../../../core/widgets/confirmation_dialog.dart';
import '../providers/match_providers.dart';
import '../widgets/match_list_tile.dart';

@RoutePage()
class MatchListScreen extends ConsumerWidget {
  const MatchListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final matchesAsync = ref.watch(matchListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.matches),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: AppStrings.newMatch,
            onPressed: () => context.router.push(MatchFormRoute()),
          ),
        ],
      ),
      body: matchesAsync.when(
        data: (matches) {
          if (matches.isEmpty) {
            return EmptyStateWidget(
              icon: Icons.sports_soccer_outlined,
              title: AppStrings.noMatchesYet,
              subtitle: AppStrings.noMatchesDesc,
              actionLabel: AppStrings.newMatch,
              onAction: () => context.router.push(MatchFormRoute()),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: matches.length,
            itemBuilder: (context, index) {
              final match = matches[index];
              return Dismissible(
                key: ValueKey('match_${match.id}'),
                direction: DismissDirection.endToStart,
                background: Container(
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 24),
                  color: Colors.red,
                  child: const Icon(Icons.delete, color: Colors.white),
                ),
                confirmDismiss: (_) async {
                  final confirmed = await showConfirmationDialog(
                    context,
                    title: AppStrings.areYouSure,
                    message: AppStrings.deleteMatchConfirm,
                  );
                  if (confirmed) {
                    await ref.read(matchRepositoryProvider).delete(match.id);
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(AppStrings.matchDeleted),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    }
                  }
                  return false;
                },
                child: MatchListTile(
                  match: match,
                  onTap: () =>
                      context.router.push(MatchDetailRoute(matchId: match.id)),
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.red),
              const SizedBox(height: 16),
              Text(AppStrings.error,
                  style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () => ref.invalidate(matchListProvider),
                child: const Text(AppStrings.retry),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.router.push(MatchFormRoute()),
        icon: const Icon(Icons.add),
        label: const Text(AppStrings.newMatch),
      ),
    );
  }
}
