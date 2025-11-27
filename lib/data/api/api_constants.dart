import 'package:rickandmortycharacterslistsa/core/flavors_config.dart';

class ApiConstants {
  final String baseHttpUrl;

  ApiConstants._({required this.baseHttpUrl});

  factory ApiConstants.create(Flavor flavor) => switch (flavor) {
    Flavor.dev => ApiConstants._dev(),
    Flavor.stage => ApiConstants._stage(),
    Flavor.prod => ApiConstants._prod(),
  };

  factory ApiConstants._dev() =>
      ApiConstants._(baseHttpUrl: 'https://dev.rickandmortyapi.com/api/');

  factory ApiConstants._stage() =>
      ApiConstants._(baseHttpUrl: 'https://stage.rickandmortyapi.com/api/');

  factory ApiConstants._prod() =>
      ApiConstants._(baseHttpUrl: 'https://rickandmortyapi.com/api/');
}
