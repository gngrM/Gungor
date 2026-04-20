// Squad editor screen - main editor for creating/editing squads
// Includes formation selector, pitch with draggable tokens, player assignment, color picker
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../players/domain/player_model.dart';
import '../../../players/presentation/providers/player_providers.dart';
import '../providers/squad_providers.dart';
import '../widgets/draggable_player_token.dart';
import '../widgets/formation_selector.dart';
import '../widgets/pitch_widget.dart';
import '../widgets/player_token_widget.dart';
import '../widgets/team_color_picker.dart';

@RoutePage()
class SquadEditorScreen extends ConsumerStatefulWidget {
  final int? squadId;
  const SquadEditorScreen({super.key, this.squadId});

  @override
  ConsumerState<SquadEditorScreen> createState() => _SquadEditorScreenState();
}

class _SquadEditorScreenState extends ConsumerState<SquadEditorScreen> {
  late TextEditingController _nameController;
  bool _initialized = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _initializeEditor() {
    if (_initialized) return;
    _initialized = true;
    // Initialize the editor notifier
    Future.microtask(() async {
      await ref.read(squadEditorProvider.notifier).initialize(widget.squadId);
      final state = ref.read(squadEditorProvider);
      _nameController.text = state.squadName;
    });
  }

  @override
  Widget build(BuildContext context) {
    _initializeEditor();

    final editorState = ref.watch(squadEditorProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.squadId != null ? AppStrings.editSquad : AppStrings.newSquad,
        ),
        actions: [
          // Color picker button
          IconButton(
            icon: Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: editorState.teamColor,
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withAlpha(180),
                  width: 2,
                ),
              ),
            ),
            tooltip: AppStrings.teamColor,
            onPressed: () => _showColorPicker(context, editorState),
          ),
          // Save button
          IconButton(
            icon: editorState.isSaving
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.check),
            tooltip: AppStrings.save,
            onPressed: editorState.isSaving ? null : () => _save(context),
          ),
        ],
      ),
      body: Column(
        children: [
          // Squad name input
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: AppStrings.squadName,
                border: const OutlineInputBorder(),
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear, size: 18),
                  onPressed: () {
                    _nameController.clear();
                    ref.read(squadEditorProvider.notifier).setName('');
                  },
                ),
              ),
              onChanged: (value) {
                ref.read(squadEditorProvider.notifier).setName(value);
              },
            ),
          ),

          // Formation selector
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: FormationSelector(
              selectedFormat: editorState.selectedFormat,
              selectedFormation: editorState.selectedFormation,
              onFormatChanged: (format) {
                ref.read(squadEditorProvider.notifier).setFormat(format);
              },
              onFormationSelected: (formation) {
                ref.read(squadEditorProvider.notifier).setFormation(formation);
              },
            ),
          ),

          const SizedBox(height: 8),

          // Pitch with player tokens
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: _buildPitch(editorState, theme),
            ),
          ),

          const SizedBox(height: 8),

          // Bottom info / assigned count
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: _buildBottomInfo(editorState, theme),
          ),
        ],
      ),
    );
  }

  Widget _buildPitch(SquadEditorState editorState, ThemeData theme) {
    final overlayChildren = <Widget>[];

    for (var i = 0; i < editorState.slots.length; i++) {
      final slot = editorState.slots[i];
      final hasPlayer = !slot.isEmpty;

      overlayChildren.add(
        PositionedPlayerToken(
          normalizedX: slot.x,
          normalizedY: slot.y,
          data: PlayerTokenData(
            jerseyNumber: hasPlayer ? slot.player!.jerseyNumber : null,
            playerName: hasPlayer ? slot.player!.name : slot.positionSlot.label,
            jerseyColor: editorState.teamColor,
          ),
          isEmpty: !hasPlayer,
          onTap: () => _onSlotTap(i, slot),
          onPositionChanged: hasPlayer
              ? (x, y) {
                  ref
                      .read(squadEditorProvider.notifier)
                      .updatePlayerPosition(i, x, y);
                }
              : null,
        ),
      );
    }

    return PitchWidget(
      teamColor: editorState.teamColor,
      overlayChildren: overlayChildren,
    );
  }

  Widget _buildBottomInfo(SquadEditorState editorState, ThemeData theme) {
    final assignedCount =
        editorState.slots.where((s) => !s.isEmpty).length;
    final totalSlots = editorState.slots.length;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.person,
          size: 18,
          color: theme.colorScheme.onSurfaceVariant,
        ),
        const SizedBox(width: 6),
        Text(
          '$assignedCount / $totalSlots oyuncu atandi',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(width: 16),
        Text(
          editorState.selectedFormation.name,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  void _onSlotTap(int slotIndex, EditorSlot slot) {
    if (slot.isEmpty) {
      // Show player picker bottom sheet
      _showPlayerPicker(slotIndex);
    } else {
      // Show options: remove or swap
      _showSlotOptions(slotIndex, slot);
    }
  }

  void _showPlayerPicker(int slotIndex) {
    final playersAsync = ref.read(playerListProvider);
    final assignedIds = ref.read(squadEditorProvider.notifier).assignedPlayerIds;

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
                // Handle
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
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    AppStrings.selectPlayer,
                    style: Theme.of(ctx).textTheme.titleMedium,
                  ),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: playersAsync.when(
                    data: (players) {
                      if (players.isEmpty) {
                        return const Center(
                          child: Text(AppStrings.noPlayersYet),
                        );
                      }

                      // Sort: unassigned first, then assigned
                      final sorted = List<PlayerModel>.from(players)
                        ..sort((a, b) {
                          final aAssigned = assignedIds.contains(a.id);
                          final bAssigned = assignedIds.contains(b.id);
                          if (aAssigned && !bAssigned) return 1;
                          if (!aAssigned && bAssigned) return -1;
                          return a.name.compareTo(b.name);
                        });

                      return ListView.builder(
                        controller: scrollController,
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        itemCount: sorted.length,
                        itemBuilder: (_, index) {
                          final player = sorted[index];
                          final isAssigned = assignedIds.contains(player.id);

                          return ListTile(
                            leading: CircleAvatar(
                              backgroundColor: isAssigned
                                  ? Colors.grey.withAlpha(100)
                                  : Theme.of(ctx).colorScheme.primaryContainer,
                              child: Text(
                                player.jerseyNumber?.toString() ?? '?',
                                style: TextStyle(
                                  color: isAssigned
                                      ? Colors.grey
                                      : Theme.of(ctx)
                                          .colorScheme
                                          .onPrimaryContainer,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            title: Text(
                              player.name,
                              style: TextStyle(
                                color:
                                    isAssigned ? Colors.grey : null,
                                decoration: isAssigned
                                    ? TextDecoration.lineThrough
                                    : null,
                              ),
                            ),
                            subtitle: Text(
                              player.preferredPosition,
                              style: TextStyle(
                                color: isAssigned ? Colors.grey : null,
                              ),
                            ),
                            trailing: isAssigned
                                ? const Icon(Icons.check,
                                    color: Colors.grey, size: 18)
                                : null,
                            onTap: () {
                              ref
                                  .read(squadEditorProvider.notifier)
                                  .assignPlayer(slotIndex, player);
                              Navigator.of(ctx).pop();
                            },
                          );
                        },
                      );
                    },
                    loading: () =>
                        const Center(child: CircularProgressIndicator()),
                    error: (_, _) =>
                        const Center(child: Text(AppStrings.error)),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showSlotOptions(int slotIndex, EditorSlot slot) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Handle
                Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: Theme.of(ctx)
                        .colorScheme
                        .onSurfaceVariant
                        .withAlpha(80),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                // Player info
                Text(
                  slot.player!.name,
                  style: Theme.of(ctx).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  '#${slot.player!.jerseyNumber ?? "?"} - ${slot.positionSlot.label}',
                  style: Theme.of(ctx).textTheme.bodySmall?.copyWith(
                        color: Theme.of(ctx).colorScheme.onSurfaceVariant,
                      ),
                ),
                const SizedBox(height: 16),
                // Change player
                ListTile(
                  leading: const Icon(Icons.swap_horiz),
                  title: const Text(AppStrings.change),
                  subtitle: const Text('Baska bir oyuncu ata'),
                  onTap: () {
                    Navigator.of(ctx).pop();
                    _showPlayerPicker(slotIndex);
                  },
                ),
                // Remove player
                ListTile(
                  leading: const Icon(Icons.person_remove, color: Colors.red),
                  title: const Text(
                    AppStrings.remove,
                    style: TextStyle(color: Colors.red),
                  ),
                  subtitle: const Text('Oyuncuyu pozisyondan cikar'),
                  onTap: () {
                    ref
                        .read(squadEditorProvider.notifier)
                        .removePlayer(slotIndex);
                    Navigator.of(ctx).pop();
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showColorPicker(
      BuildContext context, SquadEditorState editorState) async {
    final color = await TeamColorPicker.showAsBottomSheet(
      context,
      currentColor: editorState.teamColor,
    );
    if (color != null) {
      ref.read(squadEditorProvider.notifier).setTeamColor(color);
    }
  }

  Future<void> _save(BuildContext context) async {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Kadro adi giriniz')),
      );
      return;
    }

    ref.read(squadEditorProvider.notifier).setName(name);

    try {
      await ref.read(squadEditorProvider.notifier).save();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(AppStrings.squadSaved),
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
    }
  }
}
