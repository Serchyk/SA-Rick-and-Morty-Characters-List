import 'package:rickandmortycharacterslistsa/app/bootstrap.dart';
import 'package:rickandmortycharacterslistsa/core/flavors_config.dart';

Future<void> main() async {
  await bootstrap(flavor: Flavor.prod);
}
