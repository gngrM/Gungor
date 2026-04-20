// Team display widget - shows generated team with players and avg rating
import 'package:flutter/material.dart';

import '../../../players/domain/player_model.dart';

class TeamDisplayWidget extends StatelessWidget {
  final int teamIndex;
  final List<PlayerModel> players;
  final Color? teamColor;

  const TeamDisplayWidget({
    super.key,
    required this.teamIndex,
    required this.players,
    this.teamColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = teamColor ?? _teamColors[teamIndex % _teamColors.length];

    // Calculate average rating
    final avgRating = players.isEmpty
        ? 0.0
        : players.fold<double>(0, (sum, p) => sum + p.overallRating) /
            players.length;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Team header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            color: color.withAlpha(30),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundColor: color,
                  child: Text(
                    '${teamIndex + 1}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: color.computeLuminance() > 0.5
                          ? Colors.black87
                          : Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Takim ${teamIndex + 1}',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                // Player count + avg rating
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '${players.length} oyuncu',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.star, size: 14, color: Color(0xFFF9A825)),
                        const SizedBox(width: 2),
                        Text(
                          avgRating.toStringAsFixed(1),
                          style: theme.textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Player list
          ...players.map((player) {
            return ListTile(
              dense: true,
              visualDensity: VisualDensity.compact,
              leading: CircleAvatar(
                radius: 14,
                backgroundColor: color.withAlpha(50),
                child: Text(
                  player.jerseyNumber?.toString() ?? '?',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ),
              title: Text(
                player.name,
                style: theme.textTheme.bodyMedium,
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.star, size: 12, color: _ratingColor(player.overallRating)),
                  const SizedBox(width: 2),
                  Text(
                    player.overallRating.toStringAsFixed(1),
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: _ratingColor(player.overallRating),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Color _ratingColor(double r) {
    if (r >= 7.0) return const Color(0xFF2E7D32);
    if (r >= 5.0) return const Color(0xFFF9A825);
    return const Color(0xFFC62828);
  }

  static const _teamColors = [
    Color(0xFFD32F2F), // Red
    Color(0xFF1565C0), // Blue
    Color(0xFF2E7D32), // Green
    Color(0xFFFF6F00), // Orange
  ];
}
