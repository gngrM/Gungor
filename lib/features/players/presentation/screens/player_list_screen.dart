// Player list screen with search, position filter chips, and swipe-to-delete
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/database_provider.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/confirmation_dialog.dart';
import '../../../../core/widgets/empty_state_widget.dart';
import '../providers/player_providers.dart';
import '../widgets/player_list_tile.dart';

@RoutePage()
class PlayerListScreen extends ConsumerStatefulWidget {
  const PlayerListScreen({super.key});

  @override
  ConsumerState<PlayerListScreen> createState() => _PlayerListScreenState();
}

class _PlayerListScreenState extends ConsumerState<PlayerListScreen> {
  bool _isSearching = false;
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filteredPlayers = ref.watch(filteredPlayersProvider);

    return Scaffold(
      appBar: AppBar(
        title: _isSearching ? null : const Text('Oyuncular'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(_isSearching ? Icons.close : Icons.search),
            tooltip: _isSearching ? 'Aramayi Kapat' : 'Ara',
            onPressed: () {
              setState(() => _isSearching = !_isSearching);
              if (!_isSearching) {
                _searchController.clear();
                ref.read(playerSearchQueryProvider.notifier).clear();
              }
            },
          ),
        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(_isSearching ? 120 : 56),
          child: Column(
            children: [
              if (_isSearching)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 8.0,
                  ),
                  child: TextField(
                    controller: _searchController,
                    autofocus: true,
                    decoration: InputDecoration(
                      hintText: 'Oyuncu ara...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      filled: true,
                      contentPadding: const EdgeInsets.symmetric(vertical: 0),
                    ),
                    onChanged: (value) {
                      ref.read(playerSearchQueryProvider.notifier).set(value);
                    },
                  ),
                ),
              const _PositionFilterChips(),
            ],
          ),
        ),
      ),
      body: filteredPlayers.when(
        data: (players) {
          if (players.isEmpty) {
            final hasActiveFilter =
                ref.read(playerSearchQueryProvider).isNotEmpty ||
                    ref.read(playerPositionFilterProvider) != null;

            return EmptyStateWidget(
              icon: hasActiveFilter ? Icons.search_off : Icons.person_outline,
              title: hasActiveFilter
                  ? 'Sonuc bulunamadi'
                  : 'Henuz oyuncu eklenmedi',
              subtitle: hasActiveFilter
                  ? 'Farkli bir arama veya filtre deneyin'
                  : 'Ilk oyuncunuzu ekleyerek baslayabilirsiniz',
              actionLabel: hasActiveFilter ? null : 'Oyuncu Ekle',
              onAction: hasActiveFilter
                  ? null
                  : () => context.router.push(PlayerFormRoute()),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.only(bottom: 80),
            itemCount: players.length,
            itemBuilder: (context, index) {
              final player = players[index];
              return Dismissible(
                key: ValueKey(player.id),
                direction: DismissDirection.endToStart,
                background: Container(
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 24),
                  color: Colors.red.shade400,
                  child: const Icon(
                    Icons.delete_outline,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
                confirmDismiss: (_) async {
                  return showConfirmationDialog(
                    context,
                    title: 'Oyuncuyu Sil',
                    message:
                        '${player.name} isimli oyuncuyu silmek istediginize emin misiniz?',
                    confirmLabel: 'Sil',
                    confirmColor: Colors.red,
                  );
                },
                onDismissed: (_) {
                  ref.read(playerRepositoryProvider).delete(player.id);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${player.name} silindi'),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
                child: PlayerListTile(player: player),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.red),
              const SizedBox(height: 16),
              Text(
                'Bir hata olustu',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Text(
                error.toString(),
                style: Theme.of(context).textTheme.bodySmall,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.router.push(PlayerFormRoute()),
        icon: const Icon(Icons.person_add),
        label: const Text('Oyuncu Ekle'),
        backgroundColor: AppColors.primaryGreen,
        foregroundColor: Colors.white,
      ),
    );
  }
}

/// Position filter chips bar
class _PositionFilterChips extends ConsumerWidget {
  const _PositionFilterChips();

  static const _positions = <String?, String>{
    null: 'Tumu',
    'GK': 'Kaleci',
    'DEF': 'Defans',
    'MID': 'Orta Saha',
    'FWD': 'Forvet',
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedPosition = ref.watch(playerPositionFilterProvider);

    return SizedBox(
      height: 48,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        children: _positions.entries.map((entry) {
          final isSelected = selectedPosition == entry.key;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: FilterChip(
              label: Text(entry.value),
              selected: isSelected,
              onSelected: (_) {
                ref.read(playerPositionFilterProvider.notifier).set(entry.key);
              },
              selectedColor: _getChipColor(entry.key),
              checkmarkColor: Colors.white,
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : null,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Color _getChipColor(String? position) {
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
}
