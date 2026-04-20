// Squad detail screen - read-only pitch view with squad info, edit/share/delete
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/formation_data.dart';
import '../../../../core/providers/database_provider.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/widgets/confirmation_dialog.dart';
import '../../domain/squad_model.dart';
import '../../../share/presentation/providers/share_providers.dart';
import '../widgets/pitch_widget.dart';
import '../widgets/player_token_widget.dart';
import '../widgets/draggable_player_token.dart';

@RoutePage()
class SquadDetailScreen extends ConsumerStatefulWidget {
  final int squadId;
  const SquadDetailScreen({super.key, required this.squadId});

  @override
  ConsumerState<SquadDetailScreen> createState() => _SquadDetailScreenState();
}

class _SquadDetailScreenState extends ConsumerState<SquadDetailScreen> {
  SquadModel? _squad;
  bool _loading = true;
  final GlobalKey _pitchKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _loadSquad();
  }

  Future<void> _loadSquad() async {
    final repo = ref.read(squadRepositoryProvider);
    final squad = await repo.getWithPlayers(widget.squadId);
    if (mounted) {
      setState(() {
        _squad = squad;
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (_loading) {
      return Scaffold(
        appBar: AppBar(title: const Text(AppStrings.squadDetail)),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (_squad == null) {
      return Scaffold(
        appBar: AppBar(title: const Text(AppStrings.squadDetail)),
        body: const Center(child: Text('Kadro bulunamadi')),
      );
    }

    final squad = _squad!;
    final teamColor = Color(squad.teamColorValue);
    final format = PitchFormat.fromInt(squad.pitchFormat);
    final formations = allFormations[format] ?? [];
    final formation = formations.firstWhere(
      (f) => f.name == squad.formationType,
      orElse: () => formations.first,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(squad.name),
        actions: [
          // Share button
          IconButton(
            icon: const Icon(Icons.share),
            tooltip: AppStrings.share,
            onPressed: () => _shareSquad(context, squad),
          ),
          // Edit button
          IconButton(
            icon: const Icon(Icons.edit),
            tooltip: AppStrings.edit,
            onPressed: () async {
              await context.router
                  .push(SquadEditorRoute(squadId: squad.id));
              // Reload after editing
              _loadSquad();
            },
          ),
          // Delete button
          IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: AppStrings.delete,
            onPressed: () => _deleteSquad(context, squad),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Squad info bar
            _buildInfoBar(theme, squad, format),

            const SizedBox(height: 16),

            // Pitch with players (read-only)
            RepaintBoundary(
              key: _pitchKey,
              child: _buildPitch(squad, teamColor, formation),
            ),

            const SizedBox(height: 16),

            // Player list
            _buildPlayerList(theme, squad, teamColor),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoBar(ThemeData theme, SquadModel squad, PitchFormat format) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // Team color
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Color(squad.teamColorValue),
                shape: BoxShape.circle,
                border: Border.all(
                  color: Color(squad.teamColorValue).computeLuminance() > 0.6
                      ? Colors.grey.withAlpha(100)
                      : Colors.transparent,
                ),
              ),
            ),
            const SizedBox(width: 16),
            // Info columns
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    squad.name,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      _DetailChip(
                        icon: Icons.sports_soccer,
                        label: format.label,
                      ),
                      const SizedBox(width: 12),
                      _DetailChip(
                        icon: Icons.schema_outlined,
                        label: squad.formationType,
                      ),
                      const SizedBox(width: 12),
                      _DetailChip(
                        icon: Icons.person,
                        label: '${squad.players.length}',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPitch(
      SquadModel squad, Color teamColor, FormationTemplate formation) {
    final overlayChildren = <Widget>[];

    for (final sp in squad.players) {
      if (sp.player == null) continue;

      overlayChildren.add(
        PositionedPlayerToken(
          normalizedX: sp.positionX,
          normalizedY: sp.positionY,
          data: PlayerTokenData(
            jerseyNumber: sp.player!.jerseyNumber,
            playerName: sp.player!.name,
            jerseyColor: teamColor,
          ),
        ),
      );
    }

    // Also show empty slots for unassigned positions
    for (final posSlot in formation.slots) {
      final hasPlayer = squad.players.any((sp) =>
          (sp.positionX - posSlot.defaultX).abs() < 0.15 &&
          (sp.positionY - posSlot.defaultY).abs() < 0.15);

      if (!hasPlayer) {
        overlayChildren.add(
          PositionedPlayerToken(
            normalizedX: posSlot.defaultX,
            normalizedY: posSlot.defaultY,
            data: PlayerTokenData(
              playerName: posSlot.label,
              jerseyColor: teamColor,
            ),
            isEmpty: true,
          ),
        );
      }
    }

    return PitchWidget(
      teamColor: teamColor,
      overlayChildren: overlayChildren,
    );
  }

  Widget _buildPlayerList(
      ThemeData theme, SquadModel squad, Color teamColor) {
    if (squad.players.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            'Bu kadroda oyuncu yok',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${AppStrings.players} (${squad.players.length})',
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        ...squad.players.map((sp) {
          if (sp.player == null) return const SizedBox.shrink();
          return Card(
            margin: const EdgeInsets.only(bottom: 4),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: teamColor,
                child: Text(
                  sp.player!.jerseyNumber?.toString() ?? '?',
                  style: TextStyle(
                    color: teamColor.computeLuminance() > 0.5
                        ? Colors.black87
                        : Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              title: Text(sp.player!.name),
              subtitle: Text(sp.assignedPosition),
              dense: true,
            ),
          );
        }),
      ],
    );
  }

  Future<void> _shareSquad(BuildContext context, SquadModel squad) async {
    try {
      final shareService = ref.read(shareServiceProvider);
      await shareService.shareSquad(context, _pitchKey, squad);
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Paylasim hatasi: $e')),
        );
      }
    }
  }

  Future<void> _deleteSquad(BuildContext context, SquadModel squad) async {
    final confirmed = await showConfirmationDialog(
      context,
      title: AppStrings.areYouSure,
      message: AppStrings.deleteSquadConfirm,
    );
    if (confirmed && context.mounted) {
      await ref.read(squadRepositoryProvider).delete(squad.id);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text(AppStrings.squadDeleted)),
        );
        context.router.maybePop();
      }
    }
  }
}

class _DetailChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _DetailChip({required this.icon, required this.label});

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
