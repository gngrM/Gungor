// Player list tile with position-colored avatar, name, and rating
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/player_model.dart';

class PlayerListTile extends StatelessWidget {
  final PlayerModel player;

  const PlayerListTile({super.key, required this.player});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final positionColor = _getPositionColor(player.preferredPosition);
    final positionLabel = _getPositionLabel(player.preferredPosition);

    return ListTile(
      leading: CircleAvatar(
        backgroundColor: positionColor,
        radius: 24,
        child: Text(
          player.jerseyNumber?.toString() ?? '-',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
      title: Text(
        player.name,
        style: theme.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        positionLabel,
        style: theme.textTheme.bodySmall?.copyWith(
          color: positionColor,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.star_rounded,
            color: _getRatingColor(player.overallRating),
            size: 20,
          ),
          const SizedBox(width: 4),
          Text(
            player.overallRating.toStringAsFixed(1),
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: _getRatingColor(player.overallRating),
            ),
          ),
        ],
      ),
      onTap: () {
        context.router.push(PlayerDetailRoute(playerId: player.id));
      },
    );
  }

  static Color _getPositionColor(String position) {
    switch (position) {
      case 'GK':
        return AppColors.goalkeeper;
      case 'DEF':
        return AppColors.defender;
      case 'MID':
        return AppColors.midfielder;
      case 'FWD':
        return AppColors.forward;
      default:
        return AppColors.primaryGreen;
    }
  }

  static String _getPositionLabel(String position) {
    switch (position) {
      case 'GK':
        return 'Kaleci';
      case 'DEF':
        return 'Defans';
      case 'MID':
        return 'Orta Saha';
      case 'FWD':
        return 'Forvet';
      default:
        return 'Belirsiz';
    }
  }

  static Color _getRatingColor(double rating) {
    if (rating >= 7.0) return AppColors.ratingHigh;
    if (rating >= 4.0) return AppColors.ratingMid;
    return AppColors.ratingLow;
  }
}
