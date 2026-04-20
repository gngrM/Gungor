// AutoRoute configuration with bottom tab navigation
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../home/home_screen.dart';
import '../../features/players/presentation/screens/player_list_screen.dart';
import '../../features/players/presentation/screens/player_form_screen.dart';
import '../../features/players/presentation/screens/player_detail_screen.dart';
import '../../features/squads/presentation/screens/squad_list_screen.dart';
import '../../features/squads/presentation/screens/squad_editor_screen.dart';
import '../../features/squads/presentation/screens/squad_detail_screen.dart';
import '../../features/matches/presentation/screens/match_list_screen.dart';
import '../../features/matches/presentation/screens/match_form_screen.dart';
import '../../features/matches/presentation/screens/match_detail_screen.dart';
import '../../features/statistics/presentation/screens/statistics_screen.dart';
import '../../features/random_teams/presentation/screens/random_team_screen.dart';

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
        AutoRoute(
          page: HomeRoute.page,
          initial: true,
          children: [
            AutoRoute(page: SquadListRoute.page),
            AutoRoute(page: PlayerListRoute.page),
            AutoRoute(page: MatchListRoute.page),
            AutoRoute(page: StatisticsRoute.page),
          ],
        ),
        AutoRoute(page: PlayerFormRoute.page),
        AutoRoute(page: PlayerDetailRoute.page),
        AutoRoute(page: SquadEditorRoute.page),
        AutoRoute(page: SquadDetailRoute.page),
        AutoRoute(page: MatchFormRoute.page),
        AutoRoute(page: MatchDetailRoute.page),
        AutoRoute(page: RandomTeamRoute.page),
      ];
}
