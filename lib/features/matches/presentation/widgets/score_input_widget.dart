// Score input widget - side-by-side score input for two teams
import 'package:flutter/material.dart';

class ScoreInputWidget extends StatelessWidget {
  final String teamAName;
  final String teamBName;
  final int scoreA;
  final int scoreB;
  final ValueChanged<int> onScoreAChanged;
  final ValueChanged<int> onScoreBChanged;

  const ScoreInputWidget({
    super.key,
    required this.teamAName,
    required this.teamBName,
    required this.scoreA,
    required this.scoreB,
    required this.onScoreAChanged,
    required this.onScoreBChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // Team A
            Expanded(
              child: _ScoreColumn(
                teamName: teamAName,
                score: scoreA,
                onScoreChanged: onScoreAChanged,
                theme: theme,
              ),
            ),

            // VS divider
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'VS',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),

            // Team B
            Expanded(
              child: _ScoreColumn(
                teamName: teamBName,
                score: scoreB,
                onScoreChanged: onScoreBChanged,
                theme: theme,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ScoreColumn extends StatelessWidget {
  final String teamName;
  final int score;
  final ValueChanged<int> onScoreChanged;
  final ThemeData theme;

  const _ScoreColumn({
    required this.teamName,
    required this.score,
    required this.onScoreChanged,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          teamName,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Decrease button
            IconButton.outlined(
              icon: const Icon(Icons.remove, size: 18),
              onPressed: score > 0 ? () => onScoreChanged(score - 1) : null,
              visualDensity: VisualDensity.compact,
            ),
            // Score display
            SizedBox(
              width: 48,
              child: Text(
                '$score',
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            // Increase button
            IconButton.outlined(
              icon: const Icon(Icons.add, size: 18),
              onPressed: score < 99 ? () => onScoreChanged(score + 1) : null,
              visualDensity: VisualDensity.compact,
            ),
          ],
        ),
      ],
    );
  }
}
