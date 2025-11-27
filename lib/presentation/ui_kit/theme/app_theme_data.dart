import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:rickandmortycharacterslistsa/presentation/ui_kit/theme/app_color.dart';
import 'package:rickandmortycharacterslistsa/presentation/ui_kit/theme/app_theme.dart';

class AppThemeData {
  final AppColors colors;
  final Brightness brightness;
  final SystemUiOverlayStyle systemOverlayStyle;
  final TextTheme textTheme;

  const AppThemeData({
    required this.colors,
    required this.brightness,
    required this.systemOverlayStyle,
    required this.textTheme,
  });
}

extension AppThemeProxy on BuildContext {
  AppColors get colors => AppTheme.of(this).colors;
  Brightness get brightness => AppTheme.of(this).brightness;
  SystemUiOverlayStyle get systemOverlayStyle =>
      AppTheme.of(this).systemOverlayStyle;
  TextTheme get appTextTheme => AppTheme.of(this).textTheme;
  MaterialColor get white => const MaterialColor(0xFFFFFFFF, <int, Color>{
    50: Colors.white,
    100: Colors.white,
    200: Colors.white,
    300: Colors.white,
    400: Colors.white,
    500: Colors.white,
    600: Colors.white,
    700: Colors.white,
    800: Colors.white,
    900: Colors.white,
  });
}
