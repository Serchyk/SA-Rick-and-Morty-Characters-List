import 'package:get/get.dart';
import 'package:rickandmortycharacterslistsa/core/di.dart';

import 'package:rickandmortycharacterslistsa/core/error_bus.dart';
import 'package:rickandmortycharacterslistsa/data/api/characters/models/response/character_response.dart';
import 'package:rickandmortycharacterslistsa/data/repositories/characters/characters_repository.dart';
import 'package:rickandmortycharacterslistsa/data/services/storage/storage_service.dart';
import 'package:rickandmortycharacterslistsa/domain/controllers/favorite/favorite_controller.dart';

class CharactersController extends GetxController
    with StateMixin<List<Character>>, ErrorsHandlerMixin {
  final _charactersRepository = DI.get<CharactersRepository>();
  final storageService = DI.get<StorageService>();
  final _favoriteController = Get.find<FavoriteController>();

  var charactersList = <Character>[].obs;
  var charactersInfo = Rxn<Info>();
  var currentPage = 1.obs;
  var hasMorePages = true.obs;
  var isLoadingMore = false.obs;

  @override
  void onInit() async {
    change([], status: RxStatus.loading());

    _setupFavoriteListener();

    await fetchCharactersList();
    super.onInit();
  }

  void _setupFavoriteListener() {
    ever(_favoriteController.favoriteUpdates, (updates) {
      final currentList = state ?? [];
      if (currentList.isNotEmpty && updates.isNotEmpty) {
        final updatedList = currentList.map((character) {
          final isFavoriteUpdate = updates[character.id];
          if (isFavoriteUpdate != null) {
            return character.copyWith(isFavorite: isFavoriteUpdate);
          }
          return character;
        }).toList();

        change(updatedList, status: RxStatus.success());
        charactersList.value = updatedList;
      }
    });
  }

  @override
  Future<void> fetchCharactersList({bool loadMore = false}) async {
    try {
      if (!loadMore) {
        final cachedCharacters = storageService.getCachedCharacters();
        if (cachedCharacters.isNotEmpty) {
          change(cachedCharacters, status: RxStatus.success());
        } else {
          change([], status: RxStatus.loading());
        }

        currentPage.value = 1;
        hasMorePages.value = true;
      } else {
        if (!hasMorePages.value || isLoadingMore.value) return;
        isLoadingMore.value = true;
      }

      final characterResponse = await _charactersRepository.getCharacters(
        page: currentPage.value,
      );

      if (characterResponse != null) {
        charactersInfo.value = characterResponse.info;

        final updatedResults = characterResponse.results.map((character) {
          final isFav = _favoriteController.isFavorite(character.id);
          return character.copyWith(isFavorite: isFav);
        }).toList();

        if (loadMore) {
          final currentList = state ?? [];
          final newList = [...currentList, ...updatedResults];
          change(newList, status: RxStatus.success());
          charactersList.value = newList;

          storageService.cacheCharacters(newList);
        } else {
          change(updatedResults, status: RxStatus.success());
          charactersList.value = updatedResults;

          storageService.cacheCharacters(updatedResults);
        }

        hasMorePages.value = characterResponse.info.next != null;
        if (hasMorePages.value) {
          currentPage.value++;
        }
      }

      isLoadingMore.value = false;
    } catch (error) {
      final cachedCharacters = storageService.getCachedCharacters();
      if (cachedCharacters.isNotEmpty && !loadMore) {
        change(cachedCharacters, status: RxStatus.success());
      } else if (!loadMore) {
        change([], status: RxStatus.error(error.toString()));
      }
      isLoadingMore.value = false;
    }
  }

  Future<void> toggleFavorite(Character character) async {
    await _favoriteController.toggleFavorite(character);
  }

  List<Character> getFavoriteCharacters() {
    return storageService.getFavorites();
  }

  Future<void> loadMoreCharacters() async {
    await fetchCharactersList(loadMore: true);
  }

  Future<void> refreshCharacters() async {
    await fetchCharactersList(loadMore: false);
  }

  @override
  void dispose() {
    super.dispose();
  }
}
