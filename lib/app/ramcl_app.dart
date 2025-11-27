import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:rickandmortycharacterslistsa/core/core_utils.dart';
import 'package:rickandmortycharacterslistsa/domain/controllers/theme/theme_controller.dart';
import 'package:rickandmortycharacterslistsa/generated/l10n.dart';
import 'package:rickandmortycharacterslistsa/presentation/navigation/app_router.dart';
import 'package:rickandmortycharacterslistsa/presentation/ui_kit/theme/app_theme.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

class RamclApp extends StatefulWidget {
  const RamclApp({super.key});

  @override
  State<RamclApp> createState() => _RamclAppState();
}

class _RamclAppState extends State<RamclApp> {
  @override
  void initState() {
    super.initState();
    AppRouter();
  }

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();

    return ScreenUtilInit(
      designSize: const Size(375, 900),
      splitScreenMode: true,
      minTextAdapt: true,
      builder: (context, _) {
        return Obx(() {
          final isDark = themeController.isDark;

          return MaterialApp.router(
            title: 'Rick and Morty: Characters List',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.createMaterialLightTheme(),
            darkTheme: AppTheme.createMaterialDarkTheme(),
            themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
            scrollBehavior: isIOS
                ? const _CustomScrollBehavior()
                : const MaterialScrollBehavior(),
            localizationsDelegates: const [
              S.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: const [
              Locale('ru', 'RU'),
              Locale('en'),
            ],
            locale: const Locale('ru', 'RU'),
            routerConfig: AppRouter().router,
            builder: (context, child) {
              return KeyedSubtree(
                key: ValueKey(isDark),
                child: AppTheme(
                  initTheme: isDark
                      ? AppTheme.darkThemeData()
                      : AppTheme.lightThemeData(),
                  child: GestureDetector(
                    onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
                    child: MediaQuery(
                      data: MediaQuery.of(context),
                      child: require(child),
                    ),
                  ),
                ),
              );
            },
            onGenerateTitle: (context) {
              return S.of(context).appName;
            },
          );
        });
      },
    );
  }

  bool get isIOS {
    if (kIsWeb) return false;
    return Platform.isIOS;
  }
}

class _CustomScrollBehavior extends ScrollBehavior {
  const _CustomScrollBehavior();

  @override
  Widget buildOverscrollIndicator(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) {
    return child;
  }
}
