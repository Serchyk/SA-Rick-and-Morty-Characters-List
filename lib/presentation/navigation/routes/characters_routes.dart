import 'package:go_router/go_router.dart';
import 'package:rickandmortycharacterslistsa/presentation/pages/characters/characters_screen.dart';

class CharactersRouteNames {
  static const characters = '/${_CharactersRouteNames.characters}';
}

class _CharactersRouteNames {
  static const characters = 'characters';
}

class CharactersRoutes {
  static List<GoRoute> routes() => [
    GoRoute(
      path: CharactersRouteNames.characters,
      builder: (context, state) => CharactersScreen(),
    ),
  ];
}
