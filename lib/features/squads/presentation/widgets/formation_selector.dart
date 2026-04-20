// Formasyon secici widget'i
// Ust kisimda SegmentedButton ile saha formati (5v5, 6v6, 7v7) secimi
// Alt kisimda yatay scroll ile formasyon chip listesi (orn: "3-2-1")
import 'package:flutter/material.dart';

import '../../../../core/constants/formation_data.dart';

/// Saha formati ve formasyon secici widget.
///
/// Iki katmanli yapida calisir:
/// 1. [SegmentedButton] ile saha formati secimi (5v5 / 6v6 / 7v7)
/// 2. Yatay kaydirilan [ChoiceChip] listesi ile formasyon secimi
///
/// [onFormatChanged] - saha formati degistiginde cagrilir
/// [onFormationSelected] - formasyon secildiginde cagrilir
class FormationSelector extends StatelessWidget {
  /// Secili saha formati (5v5, 6v6, 7v7)
  final PitchFormat selectedFormat;

  /// Secili formasyon sablonu
  final FormationTemplate selectedFormation;

  /// Saha formati degistiginde cagrilir
  final ValueChanged<PitchFormat> onFormatChanged;

  /// Formasyon secildiginde cagrilir
  final ValueChanged<FormationTemplate> onFormationSelected;

  const FormationSelector({
    super.key,
    required this.selectedFormat,
    required this.selectedFormation,
    required this.onFormatChanged,
    required this.onFormationSelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final formations = allFormations[selectedFormat] ?? [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // --- Saha Formati Secimi (SegmentedButton) ---
        _buildFormatSelector(theme),

        const SizedBox(height: 12),

        // --- Formasyon Chip Listesi ---
        _buildFormationChips(theme, formations),
      ],
    );
  }

  /// SegmentedButton ile 5v5 / 6v6 / 7v7 secimi
  Widget _buildFormatSelector(ThemeData theme) {
    return Center(
      child: SegmentedButton<PitchFormat>(
        segments: PitchFormat.values.map((format) {
          return ButtonSegment<PitchFormat>(
            value: format,
            label: Text(format.label),
            icon: Icon(
              _formatIcon(format),
              size: 18,
            ),
          );
        }).toList(),
        selected: {selectedFormat},
        onSelectionChanged: (selection) {
          if (selection.isNotEmpty) {
            onFormatChanged(selection.first);
          }
        },
        showSelectedIcon: false,
        style: ButtonStyle(
          visualDensity: VisualDensity.compact,
          textStyle: WidgetStatePropertyAll(
            theme.textTheme.labelLarge,
          ),
        ),
      ),
    );
  }

  /// Yatay kaydirilan formasyon chip listesi
  Widget _buildFormationChips(ThemeData theme, List<FormationTemplate> formations) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 4),
        itemCount: formations.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final formation = formations[index];
          final isSelected = formation.name == selectedFormation.name;

          return ChoiceChip(
            label: Text(
              formation.name,
              style: TextStyle(
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected
                    ? theme.colorScheme.onPrimary
                    : theme.colorScheme.onSurfaceVariant,
              ),
            ),
            selected: isSelected,
            onSelected: (_) => onFormationSelected(formation),
            selectedColor: theme.colorScheme.primary,
            backgroundColor: theme.colorScheme.surfaceContainerHighest,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            side: isSelected
                ? BorderSide.none
                : BorderSide(
                    color: theme.colorScheme.outlineVariant,
                    width: 1,
                  ),
            elevation: isSelected ? 2 : 0,
            pressElevation: 1,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            visualDensity: VisualDensity.compact,
          );
        },
      ),
    );
  }

  /// Saha formatina uygun ikon
  IconData _formatIcon(PitchFormat format) {
    return switch (format) {
      PitchFormat.fiveASide => Icons.looks_5_outlined,
      PitchFormat.sixASide => Icons.looks_6_outlined,
      PitchFormat.sevenASide => Icons.filter_7_outlined,
    };
  }
}
