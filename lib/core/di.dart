import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:rickandmortycharacterslistsa/core/error_bus.dart';
import 'package:rickandmortycharacterslistsa/core/flavors_config.dart';
import 'package:rickandmortycharacterslistsa/data/api/api_constants.dart';
import 'package:rickandmortycharacterslistsa/data/api/characters/characters_api_client.dart';
import 'package:rickandmortycharacterslistsa/data/api/dio_network_logger.dart';
import 'package:rickandmortycharacterslistsa/data/repositories/characters/characters_repository.dart';
import 'package:rickandmortycharacterslistsa/data/services/storage/storage_service.dart';
import 'package:rickandmortycharacterslistsa/domain/controllers/characters/characters_controller.dart';
import 'package:rickandmortycharacterslistsa/domain/controllers/favorite/favorite_controller.dart';
import 'package:rickandmortycharacterslistsa/domain/controllers/theme/theme_controller.dart';
import 'package:rickandmortycharacterslistsa/domain/controllers/utils/bottom_nav_controller.dart';
import 'package:rickandmortycharacterslistsa/presentation/navigation/app_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class DI {
  static final _serviceLocator = Get;

  static T get<T extends Object>({String? tag}) =>
      _serviceLocator.find<T>(tag: tag);

  static Future<bool> dispose<T extends Object>({
    String? tag,
    bool force = false,
  }) async => _serviceLocator.delete<T>(tag: tag, force: force);

  static Future<void> register(Flavor flavor) async {
    // Third-party entities
    Get.lazyPut<FlavorsConfig>(() => FlavorsConfig(flavor));
    Get.lazyPut<ErrorBus>(ErrorBus.new);
    final apiConstants = Get.put<ApiConstants>(ApiConstants.create(flavor));
    final prefs = await SharedPreferences.getInstance();
    final dio = Get.put<Dio>(_createDio(apiConstants.baseHttpUrl));
    WidgetsFlutterBinding.ensureInitialized();

    // Services
    Get.lazyPut<StorageService>(() => StorageService(prefs: prefs));

    // Repositories
    Get.lazyPut<CharactersRepository>(
      () => CharactersRepository(charactersApi: CharactersApiClient(dio)),
    );

    // Feature controllers
    Get.lazyPut<ThemeController>(ThemeController.new);
    Get.lazyPut<FavoriteController>(FavoriteController.new, fenix: false);
    Get.lazyPut<CharactersController>(CharactersController.new, fenix: true);
    Get.lazyPut(() => BottomNavController());
  }

  static Dio _createDio(String baseUrl) {
    final options = BaseOptions(baseUrl: baseUrl);
    options.headers['accept'] = '*/*';
    options.contentType = Headers.jsonContentType;
    final dio = Dio(options)
      ..interceptors.addAll([DioNetworkLogger()])
      ..transformer = BackgroundTransformer();

    return dio;
  }

  static AppRouter? _appRouter;

  static void registerRouter(AppRouter router) {
    _appRouter = router;
  }

  static AppRouter get router {
    if (_appRouter == null) {
      throw Exception('AppRouter not initialized. Call registerRouter first.');
    }
    return _appRouter!;
  }
}
