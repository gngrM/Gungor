// Share card builder - constructs a shareable card widget with header, pitch, player list, branding
import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/formation_data.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../squads/domain/squad_model.dart';
import '../../../squads/presentation/widgets/pitch_widget.dart';
import '../../../squads/presentation/widgets/player_token_widget.dart';
import '../../../squads/presentation/widgets/draggable_player_token.dart';

/// Builds a shareable card widget for a squad.
/// Designed for 1080x1350px (Instagram-compatible 4:5 aspect ratio).
class ShareCardBuilder extends StatelessWidget {
  final SquadModel squad;
  final GlobalKey? repaintKey;

  const ShareCardBuilder({
    super.key,
    required this.squad,
    this.repaintKey,
  });

  @override
  Widget build(BuildContext context) {
    final teamColor = Color(squad.teamColorValue);
    final format = PitchFormat.fromInt(squad.pitchFormat);
    final formations = allFormations[format] ?? [];
    final formation = formations.firstWhere(
      (f) => f.name == squad.formationType,
      orElse: () => formations.first,
    );

    return RepaintBoundary(
      key: repaintKey,
      child: Container(
        width: 1080,
        height: 1350,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.primaryGreen,
              AppColors.primaryGreenLight,
              AppColors.primaryGreen.withAlpha(220),
            ],
          ),
        ),
        child: Column(
          children: [
            // Header
            _buildHeader(teamColor),

            // Pitch
            Expanded(
              flex: 5,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: _buildPitch(squad, teamColor, formation),
              ),
            ),

            // Player list
            Expanded(
              flex: 2,
              child: _buildPlayerList(squad, teamColor),
            ),

            // Branding footer
            _buildFooter(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(Color teamColor) {
    return Container(
      padding: const EdgeInsets.fromLTRB(32, 40, 32, 16),
      child: Row(
        children: [
          // Team color badge
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: teamColor,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 3),
            ),
          ),
          const SizedBox(width: 20),
          // Squad name + formation
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  squad.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${squad.formationType} - ${PitchFormat.fromInt(squad.pitchFormat).label}',
                  style: TextStyle(
                    color: Colors.white.withAlpha(200),
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),
        ],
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

    return PitchWidget(
      teamColor: teamColor,
      overlayChildren: overlayChildren,
    );
  }

  Widget _buildPlayerList(SquadModel squad, Color teamColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${AppStrings.players} (${squad.players.length})',
            style: TextStyle(
              color: Colors.white.withAlpha(200),
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: Wrap(
              spacing: 16,
              runSpacing: 4,
              children: squad.players.map((sp) {
                if (sp.player == null) return const SizedBox.shrink();
                return Text(
                  '#${sp.player!.jerseyNumber ?? "?"} ${sp.player!.name}',
                  style: TextStyle(
                    color: Colors.white.withAlpha(230),
                    fontSize: 14,
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.fromLTRB(32, 8, 32, 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.sports_soccer,
            color: Colors.white.withAlpha(120),
            size: 16,
          ),
          const SizedBox(width: 8),
          Text(
            AppStrings.shareWatermark,
            style: TextStyle(
              color: Colors.white.withAlpha(120),
              fontSize: 12,
              letterSpacing: 1,
            ),
          ),
        ],
      ),
    );
  }
}
