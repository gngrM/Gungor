// Squad list screen - shows saved squads with name, formation, player count
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/widgets/confirmation_dialog.dart';
import '../../../../core/widgets/empty_state_widget.dart';
import '../../../../core/providers/database_provider.dart';
import '../providers/squad_providers.dart';

@RoutePage()
class SquadListScreen extends ConsumerWidget {
  const SquadListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final squadsAsync = ref.watch(squadListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.squads),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: AppStrings.newSquad,
            onPressed: () => context.router.push(SquadEditorRoute()),
          ),
        ],
      ),
      body: squadsAsync.when(
        data: (squads) {
          if (squads.isEmpty) {
            return EmptyStateWidget(
              icon: Icons.groups_outlined,
              title: AppStrings.noSquadsYet,
              subtitle: AppStrings.noSquadsDesc,
              actionLabel: AppStrings.newSquad,
              onAction: () => context.router.push(SquadEditorRoute()),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: squads.length,
            itemBuilder: (context, index) {
              final squad = squads[index];
              return _SquadListTile(
                name: squad.name,
                formationType: squad.formationType,
                pitchFormat: squad.pitchFormat,
                teamColorValue: squad.teamColorValue,
                playerCount: squad.players.length,
                onTap: () =>
                    context.router.push(SquadDetailRoute(squadId: squad.id)),
                onEdit: () =>
                    context.router.push(SquadEditorRoute(squadId: squad.id)),
                onDelete: () async {
                  final confirmed = await showConfirmationDialog(
                    context,
                    title: AppStrings.areYouSure,
                    message: AppStrings.deleteSquadConfirm,
                  );
                  if (confirmed && context.mounted) {
                    await ref.read(squadRepositoryProvider).delete(squad.id);
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(AppStrings.squadDeleted),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    }
                  }
                },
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
                onPressed: () => ref.invalidate(squadListProvider),
                child: const Text(AppStrings.retry),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.router.push(SquadEditorRoute()),
        icon: const Icon(Icons.add),
        label: const Text(AppStrings.newSquad),
      ),
    );
  }
}

class _SquadListTile extends StatelessWidget {
  final String name;
  final String formationType;
  final int pitchFormat;
  final int teamColorValue;
  final int playerCount;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _SquadListTile({
    required this.name,
    required this.formationType,
    required this.pitchFormat,
    required this.teamColorValue,
    required this.playerCount,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final teamColor = Color(teamColorValue);

    return Dismissible(
      key: ValueKey('squad_$name'),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24),
        color: Colors.red,
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      confirmDismiss: (_) async {
        onDelete();
        return false; // Don't dismiss - onDelete handles it
      },
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // Team color circle
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: teamColor,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: teamColor.computeLuminance() > 0.6
                          ? Colors.grey.withAlpha(100)
                          : Colors.transparent,
                      width: 1,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: teamColor.withAlpha(60),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      formationType,
                      style: TextStyle(
                        color: teamColor.computeLuminance() > 0.5
                            ? Colors.black87
                            : Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 16),

                // Squad info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          _InfoChip(
                            icon: Icons.sports_soccer,
                            label: '${pitchFormat}v$pitchFormat',
                          ),
                          const SizedBox(width: 12),
                          _InfoChip(
                            icon: Icons.person,
                            label: '$playerCount oyuncu',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Edit button
                IconButton(
                  icon: const Icon(Icons.edit_outlined, size: 20),
                  onPressed: onEdit,
                  tooltip: AppStrings.edit,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _InfoChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: theme.colorScheme.onSurfaceVariant),
        const SizedBox(width: 4),
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
