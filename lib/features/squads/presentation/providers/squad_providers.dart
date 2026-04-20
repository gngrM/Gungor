// Squad providers - list stream and editor state management
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/formation_data.dart';
import '../../../../core/providers/database_provider.dart';
import '../../../players/domain/player_model.dart';
import '../../domain/squad_model.dart';

/// Streams all squads from database
final squadListProvider = StreamProvider<List<SquadModel>>((ref) {
  return ref.watch(squadRepositoryProvider).watchAll();
});

/// Editor state for creating/editing squads
class SquadEditorState {
  final int? squadId;
  final String squadName;
  final PitchFormat selectedFormat;
  final FormationTemplate selectedFormation;
  final Color teamColor;
  final List<EditorSlot> slots; // one per formation position
  final bool isSaving;

  const SquadEditorState({
    this.squadId,
    this.squadName = 'Yeni Kadro',
    this.selectedFormat = PitchFormat.fiveASide,
    required this.selectedFormation,
    this.teamColor = const Color(0xFFD32F2F),
    this.slots = const [],
    this.isSaving = false,
  });

  SquadEditorState copyWith({
    int? squadId,
    String? squadName,
    PitchFormat? selectedFormat,
    FormationTemplate? selectedFormation,
    Color? teamColor,
    List<EditorSlot>? slots,
    bool? isSaving,
  }) {
    return SquadEditorState(
      squadId: squadId ?? this.squadId,
      squadName: squadName ?? this.squadName,
      selectedFormat: selectedFormat ?? this.selectedFormat,
      selectedFormation: selectedFormation ?? this.selectedFormation,
      teamColor: teamColor ?? this.teamColor,
      slots: slots ?? this.slots,
      isSaving: isSaving ?? this.isSaving,
    );
  }
}

/// Represents a slot on the pitch - may or may not have a player
class EditorSlot {
  final PositionSlot positionSlot;
  final PlayerModel? player;
  final double x;
  final double y;

  const EditorSlot({
    required this.positionSlot,
    this.player,
    required this.x,
    required this.y,
  });

  EditorSlot copyWith({
    PositionSlot? positionSlot,
    PlayerModel? player,
    double? x,
    double? y,
    bool clearPlayer = false,
  }) {
    return EditorSlot(
      positionSlot: positionSlot ?? this.positionSlot,
      player: clearPlayer ? null : (player ?? this.player),
      x: x ?? this.x,
      y: y ?? this.y,
    );
  }

  bool get isEmpty => player == null;
}

class SquadEditorNotifier extends Notifier<SquadEditorState> {
  @override
  SquadEditorState build() {
    final defaultFormation = getDefaultFormation(PitchFormat.fiveASide);
    return SquadEditorState(
      selectedFormation: defaultFormation,
      slots: _buildSlotsFromFormation(defaultFormation),
    );
  }

  /// Initialize editor for new squad or load existing
  Future<void> initialize(int? squadId) async {
    if (squadId == null) {
      // New squad - use defaults
      final defaultFormation = getDefaultFormation(PitchFormat.fiveASide);
      state = SquadEditorState(
        selectedFormation: defaultFormation,
        slots: _buildSlotsFromFormation(defaultFormation),
      );
      return;
    }

    // Load existing squad
    final repo = ref.read(squadRepositoryProvider);
    final squad = await repo.getWithPlayers(squadId);
    if (squad == null) return;

    final format = PitchFormat.fromInt(squad.pitchFormat);
    final formations = allFormations[format] ?? [];
    final formation = formations.firstWhere(
      (f) => f.name == squad.formationType,
      orElse: () => formations.first,
    );

    // Build slots with assigned players
    final slots = formation.slots.map((posSlot) {
      final matchingPlayer = squad.players.where(
        (sp) =>
            (sp.positionX - posSlot.defaultX).abs() < 0.15 &&
            (sp.positionY - posSlot.defaultY).abs() < 0.15,
      );

      if (matchingPlayer.isNotEmpty) {
        final sp = matchingPlayer.first;
        return EditorSlot(
          positionSlot: posSlot,
          player: sp.player,
          x: sp.positionX,
          y: sp.positionY,
        );
      }

      return EditorSlot(
        positionSlot: posSlot,
        x: posSlot.defaultX,
        y: posSlot.defaultY,
      );
    }).toList();

    // Handle players that didn't match any slot by position
    for (final sp in squad.players) {
      final alreadyAssigned =
          slots.any((s) => s.player?.id == sp.playerId);
      if (!alreadyAssigned && sp.player != null) {
        // Find first empty slot
        final emptyIdx = slots.indexWhere((s) => s.isEmpty);
        if (emptyIdx >= 0) {
          slots[emptyIdx] = slots[emptyIdx].copyWith(
            player: sp.player,
            x: sp.positionX,
            y: sp.positionY,
          );
        }
      }
    }

    state = SquadEditorState(
      squadId: squad.id,
      squadName: squad.name,
      selectedFormat: format,
      selectedFormation: formation,
      teamColor: Color(squad.teamColorValue),
      slots: slots,
    );
  }

  void setName(String name) {
    state = state.copyWith(squadName: name);
  }

  void setFormat(PitchFormat format) {
    final formations = allFormations[format] ?? [];
    final formation = formations.first;
    final oldPlayers =
        state.slots.where((s) => !s.isEmpty).map((s) => s.player!).toList();

    final newSlots = _buildSlotsFromFormation(formation);

    // Try to preserve assigned players
    for (var i = 0; i < newSlots.length && i < oldPlayers.length; i++) {
      if (i < oldPlayers.length) {
        newSlots[i] = newSlots[i].copyWith(player: oldPlayers[i]);
      }
    }

    state = state.copyWith(
      selectedFormat: format,
      selectedFormation: formation,
      slots: newSlots,
    );
  }

  void setFormation(FormationTemplate formation) {
    final oldPlayers =
        state.slots.where((s) => !s.isEmpty).map((s) => s.player!).toList();
    final newSlots = _buildSlotsFromFormation(formation);

    // Preserve players
    for (var i = 0; i < newSlots.length && i < oldPlayers.length; i++) {
      newSlots[i] = newSlots[i].copyWith(player: oldPlayers[i]);
    }

    state = state.copyWith(
      selectedFormation: formation,
      slots: newSlots,
    );
  }

  void setTeamColor(Color color) {
    state = state.copyWith(teamColor: color);
  }

  void assignPlayer(int slotIndex, PlayerModel player) {
    // Remove player from any other slot first
    final slots = state.slots.map((s) {
      if (s.player?.id == player.id) {
        return s.copyWith(clearPlayer: true);
      }
      return s;
    }).toList();

    slots[slotIndex] = slots[slotIndex].copyWith(player: player);
    state = state.copyWith(slots: slots);
  }

  void removePlayer(int slotIndex) {
    final slots = List<EditorSlot>.from(state.slots);
    slots[slotIndex] = slots[slotIndex].copyWith(clearPlayer: true);
    state = state.copyWith(slots: slots);
  }

  void updatePlayerPosition(int slotIndex, double x, double y) {
    final slots = List<EditorSlot>.from(state.slots);
    slots[slotIndex] = slots[slotIndex].copyWith(x: x, y: y);
    state = state.copyWith(slots: slots);
  }

  void swapPlayers(int index1, int index2) {
    final slots = List<EditorSlot>.from(state.slots);
    final player1 = slots[index1].player;
    final player2 = slots[index2].player;
    slots[index1] = slots[index1].copyWith(
      player: player2,
      clearPlayer: player2 == null,
    );
    slots[index2] = slots[index2].copyWith(
      player: player1,
      clearPlayer: player1 == null,
    );
    state = state.copyWith(slots: slots);
  }

  /// Returns list of player IDs already assigned
  List<int> get assignedPlayerIds {
    return state.slots
        .where((s) => !s.isEmpty)
        .map((s) => s.player!.id)
        .toList();
  }

  Future<int> save() async {
    state = state.copyWith(isSaving: true);
    try {
      final repo = ref.read(squadRepositoryProvider);

      int squadId;
      if (state.squadId != null) {
        squadId = state.squadId!;
        // Update existing
        final squad = SquadModel(
          id: squadId,
          name: state.squadName,
          formationType: state.selectedFormation.name,
          pitchFormat: state.selectedFormat.playerCount,
          teamColorValue: state.teamColor.toARGB32(),
          players: _buildSquadPlayers(squadId),
        );
        await repo.saveWithPlayers(squad);
      } else {
        // Create new
        squadId = await repo.create(
          name: state.squadName,
          formationType: state.selectedFormation.name,
          pitchFormat: state.selectedFormat.playerCount,
          teamColorValue: state.teamColor.toARGB32(),
        );
        // Save players
        final squad = SquadModel(
          id: squadId,
          name: state.squadName,
          formationType: state.selectedFormation.name,
          pitchFormat: state.selectedFormat.playerCount,
          teamColorValue: state.teamColor.toARGB32(),
          players: _buildSquadPlayers(squadId),
        );
        await repo.saveWithPlayers(squad);
      }
      return squadId;
    } finally {
      state = state.copyWith(isSaving: false);
    }
  }

  List<SquadPlayerModel> _buildSquadPlayers(int squadId) {
    return state.slots
        .where((s) => !s.isEmpty)
        .map((s) => SquadPlayerModel(
              id: 0,
              squadId: squadId,
              playerId: s.player!.id,
              positionX: s.x,
              positionY: s.y,
              assignedPosition: s.positionSlot.positionType.code,
              player: s.player,
            ))
        .toList();
  }

  List<EditorSlot> _buildSlotsFromFormation(FormationTemplate formation) {
    return formation.slots.map((posSlot) {
      return EditorSlot(
        positionSlot: posSlot,
        x: posSlot.defaultX,
        y: posSlot.defaultY,
      );
    }).toList();
  }
}

final squadEditorProvider =
    NotifierProvider<SquadEditorNotifier, SquadEditorState>(
        SquadEditorNotifier.new);
