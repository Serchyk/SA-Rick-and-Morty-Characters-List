import 'dart:convert';

import 'package:rickandmortycharacterslistsa/data/api/characters/models/response/character_response.dart';
import 'package:rickandmortycharacterslistsa/data/services/storage/storage_constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  StorageService({required SharedPreferences prefs}) {
    _prefs = prefs;
  }

  late final SharedPreferences _prefs;

  Future<void> saveString({required String key, required String data}) async {
    await _prefs.setString(key, data);
  }

  Future<void> saveBool({required String key, required bool data}) async {
    await _prefs.setBool(key, data);
  }

  Future<void> saveDouble({required String key, required double data}) async {
    await _prefs.setDouble(key, data);
  }

  Future<void> saveInt({required String key, required int data}) async {
    await _prefs.setInt(key, data);
  }

  String? loadString({required String key}) {
    return _prefs.getString(key);
  }

  bool? loadBool({required String key}) {
    return _prefs.getBool(key);
  }

  double? loadDouble({required String key}) {
    return _prefs.getDouble(key);
  }

  int? loadInt({required String key}) {
    return _prefs.getInt(key);
  }

  Future<void> delete({required String key}) async {
    await _prefs.remove(key);
  }

  Future<void> cacheCharacters(List<Character> characters) async {
    final jsonList = characters.map((character) => character.toJson()).toList();
    await _prefs.setString(
      StorageConstants.charactersKey,
      json.encode(jsonList),
    );
  }

  List<Character> getCachedCharacters() {
    final jsonString = _prefs.getString(StorageConstants.charactersKey);
    if (jsonString == null) return [];

    try {
      final jsonList = json.decode(jsonString) as List;
      return jsonList.map((json) => Character.fromJson(json)).toList();
    } catch (e) {
      return [];
    }
  }

  Future<void> addToFavorites(Character character) async {
    final favorites = getFavorites();
    final updatedCharacter = character.copyWith(isFavorite: true);

    final cachedCharacters = getCachedCharacters();
    final updatedCached = cachedCharacters
        .map((c) => c.id == character.id ? updatedCharacter : c)
        .toList();
    await cacheCharacters(updatedCached);

    if (!favorites.any((fav) => fav.id == character.id)) {
      favorites.add(updatedCharacter);
      final jsonList = favorites.map((fav) => fav.toJson()).toList();
      await _prefs.setString(
        StorageConstants.favoritesKey,
        json.encode(jsonList),
      );
    }
  }

  Future<void> removeFromFavorites(Character character) async {
    final favorites = getFavorites();
    final updatedCharacter = character.copyWith(isFavorite: false);

    final cachedCharacters = getCachedCharacters();
    final updatedCached = cachedCharacters
        .map((c) => c.id == character.id ? updatedCharacter : c)
        .toList();
    await cacheCharacters(updatedCached);

    favorites.removeWhere((fav) => fav.id == character.id);
    final jsonList = favorites.map((fav) => fav.toJson()).toList();
    await _prefs.setString(
      StorageConstants.favoritesKey,
      json.encode(jsonList),
    );
  }

  List<Character> getFavorites() {
    final jsonString = _prefs.getString(StorageConstants.favoritesKey);
    if (jsonString == null) return [];

    try {
      final jsonList = json.decode(jsonString) as List;
      return jsonList.map((json) => Character.fromJson(json)).toList();
    } catch (e) {
      return [];
    }
  }

  bool isFavorite(int characterId) {
    return getFavorites().any((character) => character.id == characterId);
  }

  Future<void> clearCache() async {
    await _prefs.remove(StorageConstants.charactersKey);
  }
}
