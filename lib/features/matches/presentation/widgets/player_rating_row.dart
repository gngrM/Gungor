// Player rating row - shows player name with goals, assists, and rating controls
import 'package:flutter/material.dart';

import '../../../players/domain/player_model.dart';

/// Represents editable stats for a player in a match
class PlayerMatchStat {
  final PlayerModel player;
  int goals;
  int assists;
  double rating;

  PlayerMatchStat({
    required this.player,
    this.goals = 0,
    this.assists = 0,
    this.rating = 5.0,
  });
}

class PlayerRatingRow extends StatelessWidget {
  final PlayerMatchStat stat;
  final ValueChanged<PlayerMatchStat> onChanged;

  const PlayerRatingRow({
    super.key,
    required this.stat,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Player name and jersey
            Row(
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundColor: theme.colorScheme.primaryContainer,
                  child: Text(
                    stat.player.jerseyNumber?.toString() ?? '?',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.onPrimaryContainer,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    stat.player.name,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            // Goals and Assists row
            Row(
              children: [
                // Goals
                _StatCounter(
                  icon: Icons.sports_soccer,
                  label: 'Gol',
                  value: stat.goals,
                  onChanged: (val) {
                    stat.goals = val;
                    onChanged(stat);
                  },
                ),
                const SizedBox(width: 24),
                // Assists
                _StatCounter(
                  icon: Icons.handshake_outlined,
                  label: 'Asist',
                  value: stat.assists,
                  onChanged: (val) {
                    stat.assists = val;
                    onChanged(stat);
                  },
                ),
                const Spacer(),
                // Rating
                _RatingInput(
                  rating: stat.rating,
                  onChanged: (val) {
                    stat.rating = val;
                    onChanged(stat);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCounter extends StatelessWidget {
  final IconData icon;
  final String label;
  final int value;
  final ValueChanged<int> onChanged;

  const _StatCounter({
    required this.icon,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: theme.colorScheme.onSurfaceVariant),
        const SizedBox(width: 4),
        IconButton(
          icon: const Icon(Icons.remove, size: 16),
          onPressed: value > 0 ? () => onChanged(value - 1) : null,
          visualDensity: VisualDensity.compact,
          constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
          padding: EdgeInsets.zero,
        ),
        SizedBox(
          width: 24,
          child: Text(
            '$value',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        IconButton(
          icon: const Icon(Icons.add, size: 16),
          onPressed: value < 99 ? () => onChanged(value + 1) : null,
          visualDensity: VisualDensity.compact,
          constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
          padding: EdgeInsets.zero,
        ),
      ],
    );
  }
}

class _RatingInput extends StatelessWidget {
  final double rating;
  final ValueChanged<double> onChanged;

  const _RatingInput({
    required this.rating,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ratingColor = _ratingColor(rating);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.star, size: 16, color: ratingColor),
        const SizedBox(width: 4),
        // Decrease
        IconButton(
          icon: const Icon(Icons.remove, size: 14),
          onPressed:
              rating > 1.0 ? () => onChanged((rating - 0.5).clamp(1.0, 10.0)) : null,
          visualDensity: VisualDensity.compact,
          constraints: const BoxConstraints(minWidth: 24, minHeight: 24),
          padding: EdgeInsets.zero,
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: ratingColor.withAlpha(30),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            rating.toStringAsFixed(1),
            style: theme.textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: ratingColor,
            ),
          ),
        ),
        // Increase
        IconButton(
          icon: const Icon(Icons.add, size: 14),
          onPressed:
              rating < 10.0 ? () => onChanged((rating + 0.5).clamp(1.0, 10.0)) : null,
          visualDensity: VisualDensity.compact,
          constraints: const BoxConstraints(minWidth: 24, minHeight: 24),
          padding: EdgeInsets.zero,
        ),
      ],
    );
  }

  Color _ratingColor(double r) {
    if (r >= 7.0) return const Color(0xFF2E7D32);
    if (r >= 5.0) return const Color(0xFFF9A825);
    return const Color(0xFFC62828);
  }
}
