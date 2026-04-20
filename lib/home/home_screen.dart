// Home screen with bottom navigation, 4 tabs, context-aware FAB
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import '../core/constants/app_strings.dart';
import '../core/router/app_router.dart';

@RoutePage()
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AutoTabsScaffold(
      routes: const [
        SquadListRoute(),
        PlayerListRoute(),
        MatchListRoute(),
        StatisticsRoute(),
      ],
      bottomNavigationBuilder: (_, tabsRouter) {
        return NavigationBar(
          selectedIndex: tabsRouter.activeIndex,
          onDestinationSelected: tabsRouter.setActiveIndex,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.groups_outlined),
              selectedIcon: Icon(Icons.groups),
              label: AppStrings.squads,
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: AppStrings.players,
            ),
            NavigationDestination(
              icon: Icon(Icons.sports_soccer_outlined),
              selectedIcon: Icon(Icons.sports_soccer),
              label: AppStrings.matches,
            ),
            NavigationDestination(
              icon: Icon(Icons.bar_chart_outlined),
              selectedIcon: Icon(Icons.bar_chart),
              label: AppStrings.statistics,
            ),
          ],
        );
      },
      floatingActionButton: Builder(
        builder: (context) {
          final tabsRouter = AutoTabsRouter.of(context);

          // Context-aware FAB based on active tab
          return switch (tabsRouter.activeIndex) {
            0 => // Squads tab - new squad + random teams
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Random teams mini FAB
                  FloatingActionButton.small(
                    heroTag: 'random',
                    onPressed: () => context.pushRoute(const RandomTeamRoute()),
                    backgroundColor: Theme.of(context).colorScheme.tertiaryContainer,
                    foregroundColor: Theme.of(context).colorScheme.onTertiaryContainer,
                    child: const Icon(Icons.shuffle),
                  ),
                  const SizedBox(height: 8),
                  // New squad main FAB
                  FloatingActionButton.extended(
                    heroTag: 'newSquad',
                    onPressed: () => context.pushRoute(SquadEditorRoute()),
                    icon: const Icon(Icons.add),
                    label: const Text(AppStrings.newSquad),
                  ),
                ],
              ),
            1 => // Players tab - add player
              FloatingActionButton.extended(
                heroTag: 'newPlayer',
                onPressed: () => context.pushRoute(PlayerFormRoute()),
                icon: const Icon(Icons.person_add),
                label: const Text(AppStrings.addPlayer),
              ),
            2 => // Matches tab - new match
              FloatingActionButton.extended(
                heroTag: 'newMatch',
                onPressed: () => context.pushRoute(MatchFormRoute()),
                icon: const Icon(Icons.add),
                label: const Text(AppStrings.newMatch),
              ),
            _ => const SizedBox.shrink(), // Stats tab - no FAB
          };
        },
      ),
    );
  }
}
