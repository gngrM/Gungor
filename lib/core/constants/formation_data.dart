// Formation templates for 5v5, 6v6, 7v7 with normalized coordinates
// y=0.0 is own goal side, y=1.0 is opponent goal side
// GK is always at (0.5, 0.05)

enum PitchFormat {
  fiveASide(5, '5v5'),
  sixASide(6, '6v6'),
  sevenASide(7, '7v7');

  final int playerCount;
  final String label;
  const PitchFormat(this.playerCount, this.label);

  static PitchFormat fromInt(int value) {
    return switch (value) {
      5 => PitchFormat.fiveASide,
      6 => PitchFormat.sixASide,
      7 => PitchFormat.sevenASide,
      _ => PitchFormat.fiveASide,
    };
  }
}

enum PlayerPosition {
  gk('GK', 'Kaleci'),
  def_('DEF', 'Defans'),
  mid('MID', 'Orta Saha'),
  fwd('FWD', 'Forvet'),
  any('ANY', 'Fark Etmez');

  final String code;
  final String label;
  const PlayerPosition(this.code, this.label);

  static PlayerPosition fromCode(String code) {
    return PlayerPosition.values.firstWhere(
      (p) => p.code == code,
      orElse: () => PlayerPosition.any,
    );
  }
}

class PositionSlot {
  final String label;
  final double defaultX;
  final double defaultY;
  final PlayerPosition positionType;

  const PositionSlot({
    required this.label,
    required this.defaultX,
    required this.defaultY,
    required this.positionType,
  });
}

class FormationTemplate {
  final String name;
  final PitchFormat pitchFormat;
  final List<PositionSlot> slots; // includes GK

  const FormationTemplate({
    required this.name,
    required this.pitchFormat,
    required this.slots,
  });

  int get fieldPlayerCount => slots.length - 1; // exclude GK
}

const _gk = PositionSlot(
  label: 'GK',
  defaultX: 0.5,
  defaultY: 0.05,
  positionType: PlayerPosition.gk,
);

// Helper to distribute players evenly across a row
List<double> _distributeX(int count) {
  if (count == 1) return [0.5];
  if (count == 2) return [0.3, 0.7];
  if (count == 3) return [0.2, 0.5, 0.8];
  if (count == 4) return [0.15, 0.38, 0.62, 0.85];
  return List.generate(count, (i) => (i + 1) / (count + 1));
}

List<PositionSlot> _buildSlots(List<List<PlayerPosition>> rows) {
  final slots = <PositionSlot>[_gk];
  final rowCount = rows.length;

  for (var r = 0; r < rowCount; r++) {
    final row = rows[r];
    final y = 0.15 + (r * (0.75 / rowCount));
    final xPositions = _distributeX(row.length);

    for (var i = 0; i < row.length; i++) {
      final pos = row[i];
      final label = pos.code;
      slots.add(PositionSlot(
        label: label,
        defaultX: xPositions[i],
        defaultY: y,
        positionType: pos,
      ));
    }
  }
  return slots;
}

// 5v5 formations (4 field players + GK)
final formations5v5 = <FormationTemplate>[
  FormationTemplate(
    name: '2-1-1',
    pitchFormat: PitchFormat.fiveASide,
    slots: _buildSlots([
      [PlayerPosition.def_, PlayerPosition.def_],
      [PlayerPosition.mid],
      [PlayerPosition.fwd],
    ]),
  ),
  FormationTemplate(
    name: '1-2-1',
    pitchFormat: PitchFormat.fiveASide,
    slots: _buildSlots([
      [PlayerPosition.def_],
      [PlayerPosition.mid, PlayerPosition.mid],
      [PlayerPosition.fwd],
    ]),
  ),
  FormationTemplate(
    name: '2-2',
    pitchFormat: PitchFormat.fiveASide,
    slots: _buildSlots([
      [PlayerPosition.def_, PlayerPosition.def_],
      [PlayerPosition.fwd, PlayerPosition.fwd],
    ]),
  ),
  FormationTemplate(
    name: '1-1-2',
    pitchFormat: PitchFormat.fiveASide,
    slots: _buildSlots([
      [PlayerPosition.def_],
      [PlayerPosition.mid],
      [PlayerPosition.fwd, PlayerPosition.fwd],
    ]),
  ),
  FormationTemplate(
    name: '3-1',
    pitchFormat: PitchFormat.fiveASide,
    slots: _buildSlots([
      [PlayerPosition.def_, PlayerPosition.def_, PlayerPosition.def_],
      [PlayerPosition.fwd],
    ]),
  ),
];

// 6v6 formations (5 field players + GK)
final formations6v6 = <FormationTemplate>[
  FormationTemplate(
    name: '2-2-1',
    pitchFormat: PitchFormat.sixASide,
    slots: _buildSlots([
      [PlayerPosition.def_, PlayerPosition.def_],
      [PlayerPosition.mid, PlayerPosition.mid],
      [PlayerPosition.fwd],
    ]),
  ),
  FormationTemplate(
    name: '3-1-1',
    pitchFormat: PitchFormat.sixASide,
    slots: _buildSlots([
      [PlayerPosition.def_, PlayerPosition.def_, PlayerPosition.def_],
      [PlayerPosition.mid],
      [PlayerPosition.fwd],
    ]),
  ),
  FormationTemplate(
    name: '1-3-1',
    pitchFormat: PitchFormat.sixASide,
    slots: _buildSlots([
      [PlayerPosition.def_],
      [PlayerPosition.mid, PlayerPosition.mid, PlayerPosition.mid],
      [PlayerPosition.fwd],
    ]),
  ),
  FormationTemplate(
    name: '2-1-2',
    pitchFormat: PitchFormat.sixASide,
    slots: _buildSlots([
      [PlayerPosition.def_, PlayerPosition.def_],
      [PlayerPosition.mid],
      [PlayerPosition.fwd, PlayerPosition.fwd],
    ]),
  ),
  FormationTemplate(
    name: '3-2',
    pitchFormat: PitchFormat.sixASide,
    slots: _buildSlots([
      [PlayerPosition.def_, PlayerPosition.def_, PlayerPosition.def_],
      [PlayerPosition.fwd, PlayerPosition.fwd],
    ]),
  ),
];

// 7v7 formations (6 field players + GK)
final formations7v7 = <FormationTemplate>[
  FormationTemplate(
    name: '3-2-1',
    pitchFormat: PitchFormat.sevenASide,
    slots: _buildSlots([
      [PlayerPosition.def_, PlayerPosition.def_, PlayerPosition.def_],
      [PlayerPosition.mid, PlayerPosition.mid],
      [PlayerPosition.fwd],
    ]),
  ),
  FormationTemplate(
    name: '2-3-1',
    pitchFormat: PitchFormat.sevenASide,
    slots: _buildSlots([
      [PlayerPosition.def_, PlayerPosition.def_],
      [PlayerPosition.mid, PlayerPosition.mid, PlayerPosition.mid],
      [PlayerPosition.fwd],
    ]),
  ),
  FormationTemplate(
    name: '3-1-2',
    pitchFormat: PitchFormat.sevenASide,
    slots: _buildSlots([
      [PlayerPosition.def_, PlayerPosition.def_, PlayerPosition.def_],
      [PlayerPosition.mid],
      [PlayerPosition.fwd, PlayerPosition.fwd],
    ]),
  ),
  FormationTemplate(
    name: '2-2-2',
    pitchFormat: PitchFormat.sevenASide,
    slots: _buildSlots([
      [PlayerPosition.def_, PlayerPosition.def_],
      [PlayerPosition.mid, PlayerPosition.mid],
      [PlayerPosition.fwd, PlayerPosition.fwd],
    ]),
  ),
  FormationTemplate(
    name: '1-3-2',
    pitchFormat: PitchFormat.sevenASide,
    slots: _buildSlots([
      [PlayerPosition.def_],
      [PlayerPosition.mid, PlayerPosition.mid, PlayerPosition.mid],
      [PlayerPosition.fwd, PlayerPosition.fwd],
    ]),
  ),
];

// All formations grouped by pitch format
final Map<PitchFormat, List<FormationTemplate>> allFormations = {
  PitchFormat.fiveASide: formations5v5,
  PitchFormat.sixASide: formations6v6,
  PitchFormat.sevenASide: formations7v7,
};

FormationTemplate getDefaultFormation(PitchFormat format) {
  return allFormations[format]!.first;
}
