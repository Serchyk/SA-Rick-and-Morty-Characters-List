import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:rickandmortycharacterslistsa/presentation/navigation/routes/initial_routes.dart';

class AppRouter {
  late final GoRouter _router;
  static AppRouter? _instance;
  late bool deepLinkTest = false;

  factory AppRouter() {
    return _instance ??= AppRouter._internal();
  }

  AppRouter._internal() {
    _router = GoRouter(
      routes: InitialRoutes.routes(),
      redirect: (BuildContext context, GoRouterState state) async {
        if (state.uri.path == '/') {
          return await _handleInitialRoute();
        }

        return null;
      },
      debugLogDiagnostics: true,
    );
  }

  Future<String?> _handleInitialRoute() async {
    return InitialRouteNames.homeDefault;
  }

  GoRouter get router => _router;

  static void pushReplacement(String route, {Object? extra}) {
    _navigate((router) => router.pushReplacement(route, extra: extra));
  }

  static void push(String route) {
    _navigate((router) => router.push(route));
  }

  static void pushScreen(String route, {Object? extra}) {
    _navigate((router) => router.push(route, extra: extra));
  }

  static void pop() {
    _navigate((router) => router.pop());
  }

  static void _navigate(void Function(GoRouter) action) {
    final context =
        _instance?._router.routerDelegate.navigatorKey.currentContext;
    if (context != null) {
      action(_instance!._router);
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final context =
            _instance?._router.routerDelegate.navigatorKey.currentContext;
        if (context != null) action(_instance!._router);
      });
    }
  }
}
