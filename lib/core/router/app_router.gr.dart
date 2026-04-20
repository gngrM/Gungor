// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

/// generated route for
/// [HomeScreen]
class HomeRoute extends PageRouteInfo<void> {
  const HomeRoute({List<PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const HomeScreen();
    },
  );
}

/// generated route for
/// [MatchDetailScreen]
class MatchDetailRoute extends PageRouteInfo<MatchDetailRouteArgs> {
  MatchDetailRoute({
    Key? key,
    required int matchId,
    List<PageRouteInfo>? children,
  }) : super(
         MatchDetailRoute.name,
         args: MatchDetailRouteArgs(key: key, matchId: matchId),
         initialChildren: children,
       );

  static const String name = 'MatchDetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<MatchDetailRouteArgs>();
      return MatchDetailScreen(key: args.key, matchId: args.matchId);
    },
  );
}

class MatchDetailRouteArgs {
  const MatchDetailRouteArgs({this.key, required this.matchId});

  final Key? key;

  final int matchId;

  @override
  String toString() {
    return 'MatchDetailRouteArgs{key: $key, matchId: $matchId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! MatchDetailRouteArgs) return false;
    return key == other.key && matchId == other.matchId;
  }

  @override
  int get hashCode => key.hashCode ^ matchId.hashCode;
}

/// generated route for
/// [MatchFormScreen]
class MatchFormRoute extends PageRouteInfo<MatchFormRouteArgs> {
  MatchFormRoute({Key? key, int? matchId, List<PageRouteInfo>? children})
    : super(
        MatchFormRoute.name,
        args: MatchFormRouteArgs(key: key, matchId: matchId),
        initialChildren: children,
      );

  static const String name = 'MatchFormRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<MatchFormRouteArgs>(
        orElse: () => const MatchFormRouteArgs(),
      );
      return MatchFormScreen(key: args.key, matchId: args.matchId);
    },
  );
}

class MatchFormRouteArgs {
  const MatchFormRouteArgs({this.key, this.matchId});

  final Key? key;

  final int? matchId;

  @override
  String toString() {
    return 'MatchFormRouteArgs{key: $key, matchId: $matchId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! MatchFormRouteArgs) return false;
    return key == other.key && matchId == other.matchId;
  }

  @override
  int get hashCode => key.hashCode ^ matchId.hashCode;
}

/// generated route for
/// [MatchListScreen]
class MatchListRoute extends PageRouteInfo<void> {
  const MatchListRoute({List<PageRouteInfo>? children})
    : super(MatchListRoute.name, initialChildren: children);

  static const String name = 'MatchListRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const MatchListScreen();
    },
  );
}

/// generated route for
/// [PlayerDetailScreen]
class PlayerDetailRoute extends PageRouteInfo<PlayerDetailRouteArgs> {
  PlayerDetailRoute({
    Key? key,
    required int playerId,
    List<PageRouteInfo>? children,
  }) : super(
         PlayerDetailRoute.name,
         args: PlayerDetailRouteArgs(key: key, playerId: playerId),
         initialChildren: children,
       );

  static const String name = 'PlayerDetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PlayerDetailRouteArgs>();
      return PlayerDetailScreen(key: args.key, playerId: args.playerId);
    },
  );
}

class PlayerDetailRouteArgs {
  const PlayerDetailRouteArgs({this.key, required this.playerId});

  final Key? key;

  final int playerId;

  @override
  String toString() {
    return 'PlayerDetailRouteArgs{key: $key, playerId: $playerId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PlayerDetailRouteArgs) return false;
    return key == other.key && playerId == other.playerId;
  }

  @override
  int get hashCode => key.hashCode ^ playerId.hashCode;
}

/// generated route for
/// [PlayerFormScreen]
class PlayerFormRoute extends PageRouteInfo<PlayerFormRouteArgs> {
  PlayerFormRoute({Key? key, int? playerId, List<PageRouteInfo>? children})
    : super(
        PlayerFormRoute.name,
        args: PlayerFormRouteArgs(key: key, playerId: playerId),
        initialChildren: children,
      );

  static const String name = 'PlayerFormRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PlayerFormRouteArgs>(
        orElse: () => const PlayerFormRouteArgs(),
      );
      return PlayerFormScreen(key: args.key, playerId: args.playerId);
    },
  );
}

class PlayerFormRouteArgs {
  const PlayerFormRouteArgs({this.key, this.playerId});

  final Key? key;

  final int? playerId;

  @override
  String toString() {
    return 'PlayerFormRouteArgs{key: $key, playerId: $playerId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PlayerFormRouteArgs) return false;
    return key == other.key && playerId == other.playerId;
  }

  @override
  int get hashCode => key.hashCode ^ playerId.hashCode;
}

/// generated route for
/// [PlayerListScreen]
class PlayerListRoute extends PageRouteInfo<void> {
  const PlayerListRoute({List<PageRouteInfo>? children})
    : super(PlayerListRoute.name, initialChildren: children);

  static const String name = 'PlayerListRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const PlayerListScreen();
    },
  );
}

/// generated route for
/// [RandomTeamScreen]
class RandomTeamRoute extends PageRouteInfo<void> {
  const RandomTeamRoute({List<PageRouteInfo>? children})
    : super(RandomTeamRoute.name, initialChildren: children);

  static const String name = 'RandomTeamRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const RandomTeamScreen();
    },
  );
}

/// generated route for
/// [SquadDetailScreen]
class SquadDetailRoute extends PageRouteInfo<SquadDetailRouteArgs> {
  SquadDetailRoute({
    Key? key,
    required int squadId,
    List<PageRouteInfo>? children,
  }) : super(
         SquadDetailRoute.name,
         args: SquadDetailRouteArgs(key: key, squadId: squadId),
         initialChildren: children,
       );

  static const String name = 'SquadDetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SquadDetailRouteArgs>();
      return SquadDetailScreen(key: args.key, squadId: args.squadId);
    },
  );
}

class SquadDetailRouteArgs {
  const SquadDetailRouteArgs({this.key, required this.squadId});

  final Key? key;

  final int squadId;

  @override
  String toString() {
    return 'SquadDetailRouteArgs{key: $key, squadId: $squadId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SquadDetailRouteArgs) return false;
    return key == other.key && squadId == other.squadId;
  }

  @override
  int get hashCode => key.hashCode ^ squadId.hashCode;
}

/// generated route for
/// [SquadEditorScreen]
class SquadEditorRoute extends PageRouteInfo<SquadEditorRouteArgs> {
  SquadEditorRoute({Key? key, int? squadId, List<PageRouteInfo>? children})
    : super(
        SquadEditorRoute.name,
        args: SquadEditorRouteArgs(key: key, squadId: squadId),
        initialChildren: children,
      );

  static const String name = 'SquadEditorRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SquadEditorRouteArgs>(
        orElse: () => const SquadEditorRouteArgs(),
      );
      return SquadEditorScreen(key: args.key, squadId: args.squadId);
    },
  );
}

class SquadEditorRouteArgs {
  const SquadEditorRouteArgs({this.key, this.squadId});

  final Key? key;

  final int? squadId;

  @override
  String toString() {
    return 'SquadEditorRouteArgs{key: $key, squadId: $squadId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SquadEditorRouteArgs) return false;
    return key == other.key && squadId == other.squadId;
  }

  @override
  int get hashCode => key.hashCode ^ squadId.hashCode;
}

/// generated route for
/// [SquadListScreen]
class SquadListRoute extends PageRouteInfo<void> {
  const SquadListRoute({List<PageRouteInfo>? children})
    : super(SquadListRoute.name, initialChildren: children);

  static const String name = 'SquadListRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SquadListScreen();
    },
  );
}

/// generated route for
/// [StatisticsScreen]
class StatisticsRoute extends PageRouteInfo<void> {
  const StatisticsRoute({List<PageRouteInfo>? children})
    : super(StatisticsRoute.name, initialChildren: children);

  static const String name = 'StatisticsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const StatisticsScreen();
    },
  );
}
