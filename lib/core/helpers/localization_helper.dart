import 'package:get/get.dart';
import 'package:rickandmortycharacterslistsa/generated/l10n.dart';

class LocalizationHelper {
  static String get failedToLoadFavorites {
    return _getLocalizedString(
      () => S.current.favoriteScreenFailedToLoadFavorites,
    );
  }

  static String get failedToUpdateFavorites {
    return _getLocalizedString(() => S.current.failedToUpdateFavorites);
  }

  static String get failedToRemoveFromFavorites {
    return _getLocalizedString(() => S.current.failedToRemoveFromFavorites);
  }

  static String get loadingError {
    return _getLocalizedString(() => S.current.commonLoadingError);
  }

  static String get error {
    return _getLocalizedString(() => S.current.commonError);
  }

  static String _getLocalizedString(String Function() localizedString) {
    try {
      final context = Get.context;
      if (context != null) {
        return localizedString();
      }

      return _getFallbackString(localizedString);
    } catch (e) {
      return _getFallbackString(localizedString);
    }
  }

  static String _getFallbackString(String Function() localizedString) {
    final functionString = localizedString.toString();

    if (functionString.contains('failedToLoadFavorites')) {
      return 'Не удалось загрузить избранные';
    } else if (functionString.contains('failedToUpdateFavorites')) {
      return 'Не удалось обновить избранное';
    } else if (functionString.contains('failedToRemoveFromFavorites')) {
      return 'Не удалось удалить из избранного';
    } else if (functionString.contains('loadingError')) {
      return 'Ошибка загрузки';
    } else if (functionString.contains('error')) {
      return 'Ошибка';
    }

    return 'Ошибка';
  }
}
