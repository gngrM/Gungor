// Player detail screen showing player info, stats, and action buttons
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/database_provider.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/confirmation_dialog.dart';
import '../../domain/player_model.dart';

/// Provider to fetch a single player by ID
final _playerDetailProvider =
    FutureProvider.family<PlayerModel?, int>((ref, id) {
  final repository = ref.watch(playerRepositoryProvider);
  return repository.getById(id);
});

@RoutePage()
class PlayerDetailScreen extends ConsumerWidget {
  final int playerId;

  const PlayerDetailScreen({super.key, required this.playerId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final playerAsync = ref.watch(_playerDetailProvider(playerId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Oyuncu Detay'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: 'Duzenle',
            onPressed: () async {
              await context.router.push(PlayerFormRoute(playerId: playerId));
              // Refresh player data when returning from edit
              ref.invalidate(_playerDetailProvider(playerId));
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: 'Sil',
            onPressed: () => _deletePlayer(context, ref),
          ),
        ],
      ),
      body: playerAsync.when(
        data: (player) {
          if (player == null) {
            return const Center(
              child: Text('Oyuncu bulunamadi'),
            );
          }
          return _PlayerDetailContent(player: player);
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.red),
              const SizedBox(height: 16),
              Text('Hata: ${error.toString()}'),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _deletePlayer(BuildContext context, WidgetRef ref) async {
    final playerAsync = ref.read(_playerDetailProvider(playerId));
    final player = playerAsync.value;
    if (player == null) return;

    final confirmed = await showConfirmationDialog(
      context,
      title: 'Oyuncuyu Sil',
      message:
          '${player.name} isimli oyuncuyu silmek istediginize emin misiniz? Bu islem geri alinamaz.',
      confirmLabel: 'Sil',
      confirmColor: Colors.red,
    );

    if (confirmed && context.mounted) {
      await ref.read(playerRepositoryProvider).delete(playerId);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${player.name} silindi'),
            behavior: SnackBarBehavior.floating,
          ),
        );
        context.router.maybePop();
      }
    }
  }
}

class _PlayerDetailContent extends StatelessWidget {
  final PlayerModel player;

  const _PlayerDetailContent({required this.player});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final positionColor = _getPositionColor(player.preferredPosition);
    final positionLabel = _getPositionLabel(player.preferredPosition);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Player header card
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  // Large jersey number
                  CircleAvatar(
                    radius: 48,
                    backgroundColor: positionColor,
                    child: Text(
                      player.jerseyNumber?.toString() ?? '-',
                      style: const TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Player name
                  Text(
                    player.name,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),

                  // Position badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: positionColor.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: positionColor, width: 1),
                    ),
                    child: Text(
                      positionLabel,
                      style: TextStyle(
                        color: positionColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Phone
                  if (player.phone != null && player.phone!.isNotEmpty) ...[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.phone_outlined,
                          size: 18,
                          color: theme.colorScheme.onSurface
                              .withValues(alpha: 0.6),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          player.phone!,
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: theme.colorScheme.onSurface
                                .withValues(alpha: 0.7),
                          ),
                        ),
                      ],
                    ),
                  ],

                  // Overall rating
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ...List.generate(5, (index) {
                        final starValue = (index + 1) * 2.0;
                        if (player.overallRating >= starValue) {
                          return Icon(
                            Icons.star_rounded,
                            color: _getRatingColor(player.overallRating),
                            size: 28,
                          );
                        } else if (player.overallRating >= starValue - 1.0) {
                          return Icon(
                            Icons.star_half_rounded,
                            color: _getRatingColor(player.overallRating),
                            size: 28,
                          );
                        } else {
                          return Icon(
                            Icons.star_outline_rounded,
                            color: theme.colorScheme.onSurface
                                .withValues(alpha: 0.2),
                            size: 28,
                          );
                        }
                      }),
                      const SizedBox(width: 8),
                      Text(
                        player.overallRating.toStringAsFixed(1),
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: _getRatingColor(player.overallRating),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Stats card
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Istatistikler',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      _StatItem(
                        icon: Icons.sports_soccer,
                        label: 'Mac',
                        value: player.totalMatches.toString(),
                        color: AppColors.primaryGreen,
                      ),
                      _StatItem(
                        icon: Icons.sports_score,
                        label: 'Gol',
                        value: player.totalGoals.toString(),
                        color: AppColors.forward,
                      ),
                      _StatItem(
                        icon: Icons.handshake_outlined,
                        label: 'Asist',
                        value: player.totalAssists.toString(),
                        color: AppColors.midfielder,
                      ),
                      _StatItem(
                        icon: Icons.star_rounded,
                        label: 'Puan',
                        value: player.overallRating.toStringAsFixed(1),
                        color: _getRatingColor(player.overallRating),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Action buttons
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    context.router.push(
                      PlayerFormRoute(playerId: player.id),
                    );
                  },
                  icon: const Icon(Icons.edit_outlined),
                  label: const Text('Duzenle'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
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

class _StatItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _StatItem({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 8),
          Text(
            value,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
            ),
          ),
        ],
      ),
    );
  }
}
