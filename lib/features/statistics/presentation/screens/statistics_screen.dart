// Statistics screen - summary cards, top players, charts
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/empty_state_widget.dart';
import '../../domain/stat_summary_model.dart';
import '../providers/statistics_providers.dart';
import '../widgets/stat_summary_card.dart';
import '../widgets/top_players_card.dart';

@RoutePage()
class StatisticsScreen extends ConsumerWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statsAsync = ref.watch(statisticsSummaryProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.statistics),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => ref.invalidate(statisticsSummaryProvider),
          ),
        ],
      ),
      body: statsAsync.when(
        data: (stats) {
          if (stats.totalMatches == 0 && stats.totalPlayers == 0) {
            return const EmptyStateWidget(
              icon: Icons.bar_chart_outlined,
              title: AppStrings.noStatsYet,
              subtitle: AppStrings.noStatsDesc,
            );
          }

          return RefreshIndicator(
            onRefresh: () async =>
                ref.invalidate(statisticsSummaryProvider),
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Summary cards
                  _buildSummaryGrid(stats),

                  const SizedBox(height: 24),

                  // Top Scorers chart
                  if (stats.topScorers.isNotEmpty) ...[
                    _buildGoalsChart(theme, stats),
                    const SizedBox(height: 16),
                  ],

                  // Top scorers list
                  TopPlayersCard(
                    title: AppStrings.topScorers,
                    icon: Icons.sports_soccer,
                    players: stats.topScorers.take(5).toList(),
                    valueBuilder: (p) => '${p.totalGoals} gol',
                    accentColor: AppColors.forward,
                  ),

                  const SizedBox(height: 12),

                  // Top assists list
                  TopPlayersCard(
                    title: AppStrings.topAssists,
                    icon: Icons.handshake_outlined,
                    players: stats.topAssists.take(5).toList(),
                    valueBuilder: (p) => '${p.totalAssists} asist',
                    accentColor: AppColors.midfielder,
                  ),

                  const SizedBox(height: 12),

                  // Top rated list
                  TopPlayersCard(
                    title: AppStrings.topRated,
                    icon: Icons.star,
                    players: stats.topRated.take(5).toList(),
                    valueBuilder: (p) =>
                        p.overallRating.toStringAsFixed(1),
                    accentColor: AppColors.ratingHigh,
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.red),
              const SizedBox(height: 16),
              Text(AppStrings.error, style: theme.textTheme.titleMedium),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () =>
                    ref.invalidate(statisticsSummaryProvider),
                child: const Text(AppStrings.retry),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryGrid(StatSummaryModel stats) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 8,
      crossAxisSpacing: 8,
      childAspectRatio: 1.5,
      children: [
        StatSummaryCard(
          icon: Icons.people,
          label: 'Oyuncu',
          value: '${stats.totalPlayers}',
          iconColor: AppColors.defender,
        ),
        StatSummaryCard(
          icon: Icons.sports_soccer,
          label: AppStrings.totalMatches,
          value: '${stats.totalMatches}',
          iconColor: AppColors.primaryGreen,
        ),
        StatSummaryCard(
          icon: Icons.sports_soccer_outlined,
          label: AppStrings.totalGoals,
          value: '${stats.totalGoals}',
          iconColor: AppColors.forward,
        ),
        StatSummaryCard(
          icon: Icons.star,
          label: AppStrings.avgRating,
          value: stats.avgRating > 0
              ? stats.avgRating.toStringAsFixed(1)
              : '-',
          iconColor: AppColors.ratingHigh,
        ),
      ],
    );
  }

  Widget _buildGoalsChart(ThemeData theme, StatSummaryModel stats) {
    final topScorers = stats.topScorers.take(5).toList();
    if (topScorers.isEmpty) return const SizedBox.shrink();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${AppStrings.topScorers} (Grafik)',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 200,
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: (topScorers.first.totalGoals + 2).toDouble(),
                  barTouchData: BarTouchData(
                    enabled: true,
                    touchTooltipData: BarTouchTooltipData(
                      getTooltipItem: (group, groupIndex, rod, rodIndex) {
                        final player = topScorers[group.x.toInt()];
                        return BarTooltipItem(
                          '${player.name}\n${player.totalGoals} gol',
                          const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        );
                      },
                    ),
                  ),
                  titlesData: FlTitlesData(
                    show: true,
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          final idx = value.toInt();
                          if (idx >= 0 && idx < topScorers.length) {
                            final name = topScorers[idx].name;
                            return Padding(
                              padding: const EdgeInsets.only(top: 8),
                              child: Text(
                                name.length > 6
                                    ? '${name.substring(0, 6)}..'
                                    : name,
                                style: const TextStyle(fontSize: 10),
                              ),
                            );
                          }
                          return const Text('');
                        },
                        reservedSize: 30,
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 30,
                        getTitlesWidget: (value, meta) {
                          if (value == value.roundToDouble()) {
                            return Text(
                              '${value.toInt()}',
                              style: const TextStyle(fontSize: 10),
                            );
                          }
                          return const Text('');
                        },
                      ),
                    ),
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    horizontalInterval: 1,
                    getDrawingHorizontalLine: (value) => FlLine(
                      color: theme.colorScheme.outlineVariant.withAlpha(60),
                      strokeWidth: 1,
                    ),
                  ),
                  barGroups: topScorers.asMap().entries.map((entry) {
                    return BarChartGroupData(
                      x: entry.key,
                      barRods: [
                        BarChartRodData(
                          toY: entry.value.totalGoals.toDouble(),
                          color: AppColors.forward,
                          width: 24,
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(4),
                            topRight: Radius.circular(4),
                          ),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
