import 'package:get/get.dart';
import 'package:rickandmortycharacterslistsa/core/di.dart';
import 'package:rickandmortycharacterslistsa/data/api/characters/models/response/character_response.dart';
import 'package:rickandmortycharacterslistsa/data/services/storage/storage_service.dart';
import 'package:rickandmortycharacterslistsa/data/utils/favorite_sort_type.dart';
import 'package:rickandmortycharacterslistsa/core/helpers/localization_helper.dart';

class FavoriteController extends GetxController
    with StateMixin<List<Character>> {
  final storageService = DI.get<StorageService>();

  final favorites = <Character>[].obs;
  final favoriteUpdates = Rx<Map<int, bool>>({});
  final sortType = FavoriteSortType.dateAddedNewest.obs;

  @override
  void onInit() {
    super.onInit();
    loadFavorites();
  }

  void loadFavorites() {
    try {
      change([], status: RxStatus.loading());

      final favoriteCharacters = storageService.getFavorites();
      final sortedFavorites = _sortFavorites(favoriteCharacters);
      favorites.value = sortedFavorites;

      if (sortedFavorites.isEmpty) {
        change([], status: RxStatus.empty());
      } else {
        change(sortedFavorites, status: RxStatus.success());
      }
    } catch (error) {
      change(
        [],
        status: RxStatus.error(LocalizationHelper.failedToLoadFavorites),
      );
    }
  }

  List<Character> _sortFavorites(List<Character> favorites) {
    switch (sortType.value) {
      case FavoriteSortType.nameAsc:
        return _sortByName(favorites, ascending: true);
      case FavoriteSortType.nameDesc:
        return _sortByName(favorites, ascending: false);
      case FavoriteSortType.dateAddedNewest:
        return _sortByDateAdded(favorites, ascending: false);
      case FavoriteSortType.dateAddedOldest:
        return _sortByDateAdded(favorites, ascending: true);
      case FavoriteSortType.status:
        return _sortByStatus(favorites);
    }
  }

  List<Character> _sortByName(
    List<Character> favorites, {
    required bool ascending,
  }) {
    favorites.sort((a, b) {
      final comparison = a.name.compareTo(b.name);
      return ascending ? comparison : -comparison;
    });
    return favorites;
  }

  List<Character> _sortByDateAdded(
    List<Character> favorites, {
    required bool ascending,
  }) {
    favorites.sort((a, b) {
      final comparison = a.id.compareTo(b.id);
      return ascending ? comparison : -comparison;
    });
    return favorites;
  }

  List<Character> _sortByStatus(List<Character> favorites) {
    final statusOrder = {'Alive': 0, 'unknown': 1, 'Dead': 2};

    favorites.sort((a, b) {
      final aOrder = statusOrder[a.status] ?? 3;
      final bOrder = statusOrder[b.status] ?? 3;
      return aOrder.compareTo(bOrder);
    });
    return favorites;
  }

  void changeSortType(FavoriteSortType newSortType) {
    sortType.value = newSortType;
    loadFavorites();
  }

  Future<void> toggleFavorite(Character character) async {
    try {
      final newFavoriteStatus = !character.isFavorite;

      if (character.isFavorite) {
        await storageService.removeFromFavorites(character);
      } else {
        await storageService.addToFavorites(character);
      }

      favoriteUpdates.value = {
        ...favoriteUpdates.value,
        character.id: newFavoriteStatus,
      };

      loadFavorites();
    } catch (error) {
      _showErrorSnackbar(
        title: LocalizationHelper.error,
        message: LocalizationHelper.failedToUpdateFavorites,
      );
    }
  }

  bool isFavorite(int characterId) {
    return storageService.isFavorite(characterId);
  }

  void removeFromFavorites(Character character) async {
    try {
      await storageService.removeFromFavorites(character);
      favoriteUpdates.value = {...favoriteUpdates.value, character.id: false};
      loadFavorites();
    } catch (error) {
      _showErrorSnackbar(
        title: LocalizationHelper.error,
        message: LocalizationHelper.failedToRemoveFromFavorites,
      );
    }
  }

  int get favoritesCount => favorites.length;

  void _showErrorSnackbar({required String title, required String message}) {
    Get.snackbar(title, message, snackPosition: SnackPosition.BOTTOM);
  }
}
