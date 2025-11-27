import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:rickandmortycharacterslistsa/presentation/ui_kit/theme/app_color.dart';
import 'package:rickandmortycharacterslistsa/presentation/ui_kit/theme/app_text_theme.dart';
import 'package:rickandmortycharacterslistsa/presentation/ui_kit/theme/app_theme_data.dart';

class AppTheme extends StatefulWidget {
  final Widget child;
  final AppThemeData initTheme;

  const AppTheme({required this.initTheme, required this.child, super.key});

  static AppThemeData of(BuildContext context) {
    try {
      final inheritedAppThemeData = context
          .dependOnInheritedWidgetOfExactType<_InheritedAppTheme>();

      if (inheritedAppThemeData == null) {
        return lightThemeData();
      }

      return inheritedAppThemeData.themeStore.appTheme;
    } catch (e) {
      return lightThemeData();
    }
  }

  static void changeThemeData(
    BuildContext context,
    AppThemeData newAppThemeData,
  ) {
    final inheritedAppThemeData = context
        .findAncestorWidgetOfExactType<_InheritedAppTheme>();
    inheritedAppThemeData?.themeStore.updateAppTheme(newAppThemeData);
  }

  static AppThemeData lightThemeData() => AppThemeData(
    colors: AppColors(
      transparent: Colors.transparent,
      backgroundPrimary: const Color(0xFFF7FAFC),
      primary: const Color(0xFF00B5CC),
      secondary: const Color(0xFFFFD166),
      black: const Color(0xFF000000),
      boxShadow: const Color(0xFFE2E8F0),
      placeholder: const Color(0xFFA0AEC0),
      fieldBg: const Color(0xFFEDF2F7),
      textBlack: const Color(0xFF1A202C),
      textSecond: const Color(0xFF4A5568),
      textLink: const Color(0xFF00B5CC),
      buttonAuth: const Color(0xFFFFD166),
      process: const Color(0xFFEB722E),
      confirm: const Color(0xFF48BB78),
      error: const Color(0xFFF56565),
      errorBg: const Color(0xFFF5CDCC),
      statusBarColor: const Color(0xFF00B5CC),
      border: const Color(0xFFCBD5E0),
      indicatorColor: const Color(0xFF00B5CC).withOpacity(0.4),
      rickBlue: const Color(0xFF00B5CC),
      mortyYellow: const Color(0xFFFFD166),
      portalGreen: const Color(0xFF48BB78),
      summerPink: const Color(0xFFED64A6),
      bethRed: const Color(0xFFE53E3E),
      jerryOrange: const Color(0xFFDD6B20),
      spacePurple: const Color(0xFF805AD5),
      alienGreen: const Color(0xFF38A169),
    ),
    brightness: Brightness.light,
    systemOverlayStyle: SystemUiOverlayStyle(
      statusBarColor: const Color(0xFF00B5CC),
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.light,
      systemNavigationBarColor: const Color(0xFFF7FAFC),
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
    textTheme: AppTextTheme.textTheme,
  );

  static AppThemeData darkThemeData() => AppThemeData(
    colors: AppColors(
      transparent: Colors.transparent,
      backgroundPrimary: const Color(0xFF0C1A2F),
      primary: const Color(0xFF00B5CC),
      secondary: const Color(0xFFFFD166),
      black: const Color(0xFF000000),
      boxShadow: const Color(0xFF1A1A2E),
      placeholder: const Color(0xFF4A5568),
      fieldBg: const Color(0xFF1E2A47),
      textBlack: const Color(0xFFFFFFFF),
      textSecond: const Color(0xFFA0AEC0),
      textLink: const Color(0xFF00B5CC),
      buttonAuth: const Color(0xFFFFD166),
      process: const Color(0xFFEB722E),
      confirm: const Color(0xFF48BB78),
      error: const Color(0xFFF56565),
      errorBg: const Color(0xFFF5CDCC),
      statusBarColor: const Color(0xFF0C1A2F),
      border: const Color(0xFF2D3748),
      indicatorColor: const Color(0xFF00B5CC).withOpacity(0.4),
      rickBlue: const Color(0xFF00B5CC),
      mortyYellow: const Color(0xFFFFD166),
      portalGreen: const Color(0xFF48BB78),
      summerPink: const Color(0xFFED64A6),
      bethRed: const Color(0xFFE53E3E),
      jerryOrange: const Color(0xFFDD6B20),
      spacePurple: const Color(0xFF805AD5),
      alienGreen: const Color(0xFF38A169),
    ),
    brightness: Brightness.dark,
    systemOverlayStyle: SystemUiOverlayStyle(
      statusBarColor: const Color(0xFF0C1A2F),
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
      systemNavigationBarColor: const Color(0xFF0C1A2F),
      systemNavigationBarIconBrightness: Brightness.light,
    ),
    textTheme: AppTextTheme.textTheme,
  );

  static ThemeData createMaterialLightTheme() {
    final appTheme = lightThemeData();
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: appTheme.colors.backgroundPrimary,
      appBarTheme: AppBarTheme(
        backgroundColor: appTheme.colors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        systemOverlayStyle: appTheme.systemOverlayStyle,
      ),
      colorScheme: ColorScheme.light(
        primary: appTheme.colors.primary,
        secondary: appTheme.colors.secondary,
        background: appTheme.colors.backgroundPrimary,
        surface: Colors.white,
        onBackground: appTheme.colors.textBlack,
        error: appTheme.colors.error,
      ),
      textTheme: appTheme.textTheme,
    );
  }

  static ThemeData createMaterialDarkTheme() {
    final appTheme = darkThemeData();
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: appTheme.colors.backgroundPrimary,
      appBarTheme: AppBarTheme(
        backgroundColor: appTheme.colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
        systemOverlayStyle: appTheme.systemOverlayStyle,
      ),
      colorScheme: ColorScheme.dark(
        primary: appTheme.colors.primary,
        secondary: appTheme.colors.secondary,
        background: appTheme.colors.backgroundPrimary,
        surface: const Color(0xFF1E2A47),
        onBackground: appTheme.colors.textBlack,
        error: appTheme.colors.error,
      ),
      textTheme: appTheme.textTheme,
    );
  }

  @override
  State<AppTheme> createState() => _AppThemeState();
}

class _AppThemeState extends State<AppTheme> {
  late AppThemeData appTheme;

  @override
  void initState() {
    super.initState();
    appTheme = widget.initTheme;
  }

  @override
  Widget build(BuildContext context) =>
      _InheritedAppTheme(themeStore: this, child: widget.child);

  void updateAppTheme(AppThemeData newAppTheme) {
    if (appTheme != newAppTheme) {
      setState(() {
        appTheme = newAppTheme;
      });
    }
  }
}

class _InheritedAppTheme extends InheritedWidget {
  final _AppThemeState themeStore;

  const _InheritedAppTheme({required this.themeStore, required super.child});

  @override
  bool updateShouldNotify(_InheritedAppTheme old) => true;
}
