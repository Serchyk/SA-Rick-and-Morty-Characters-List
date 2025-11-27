import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:rickandmortycharacterslistsa/app/ramcl_app.dart';
import 'package:rickandmortycharacterslistsa/core/di.dart';
import 'package:rickandmortycharacterslistsa/core/flavors_config.dart';

Future<void> bootstrap({required Flavor flavor}) async {
  WidgetsFlutterBinding.ensureInitialized();
  await DI.register(flavor);

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);
  runApp(const RamclApp());
}
