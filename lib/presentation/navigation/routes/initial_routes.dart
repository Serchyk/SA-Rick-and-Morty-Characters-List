import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:rickandmortycharacterslistsa/presentation/navigation/host_screen.dart';
import 'package:rickandmortycharacterslistsa/presentation/navigation/routes/characters_routes.dart';
import 'package:rickandmortycharacterslistsa/presentation/pages/characters/characters_screen.dart';
import 'package:rickandmortycharacterslistsa/presentation/pages/favorite/favorite_screen.dart';

enum HostScreenPageTabs { characters, favorite }

class InitialRouteNames {
  static const auth = CharactersRouteNames.characters;
  static const defaultRoute = '/';
  static const homeDefault = '/${_InitialScreenNames.home}';

  static String home(HostScreenPageTabs tab) =>
      '/${_InitialScreenNames.home}/${tab.name}';
}

class _InitialScreenNames {
  static const home = 'home';
}

class InitialRoutes {
  static List<RouteBase> routes() => [
    GoRoute(
      path: InitialRouteNames.defaultRoute,
      builder: (_, __) => const SizedBox.shrink(),
    ),
    ...CharactersRoutes.routes(),
    GoRoute(
      path: InitialRouteNames.homeDefault,
      redirect: (_, __) =>
          InitialRouteNames.home(HostScreenPageTabs.characters),
    ),
    ShellRoute(
      builder: (_, __, pageToShow) {
        return HostScreen(displayedScreen: pageToShow);
      },
      routes: [
        GoRoute(
          name: InitialRouteNames.home(HostScreenPageTabs.characters),
          path: '/${InitialRouteNames.home(HostScreenPageTabs.characters)}',
          pageBuilder: (context, state) =>
              NoTransitionPage(child: CharactersScreen()),
        ),
        GoRoute(
          name: InitialRouteNames.home(HostScreenPageTabs.favorite),
          path: '/${InitialRouteNames.home(HostScreenPageTabs.favorite)}',
          pageBuilder: (context, state) =>
              NoTransitionPage(child: const FavoriteScreen()),
        ),
      ],
    ),
  ];
}

class NoTransitionPage<T> extends CustomTransitionPage<T> {
  NoTransitionPage({required super.child})
    : super(
        transitionDuration: Duration.zero,
        reverseTransitionDuration: Duration.zero,
        transitionsBuilder: (_, __, ___, child) => child,
      );
}
