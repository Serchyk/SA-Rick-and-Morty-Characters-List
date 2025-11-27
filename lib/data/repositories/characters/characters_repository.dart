import 'package:rickandmortycharacterslistsa/data/api/characters/characters_api_client.dart';
import 'package:rickandmortycharacterslistsa/data/api/characters/models/response/character_response.dart';

class CharactersRepository {
  final CharactersApiClient _charactersApi;

  CharactersRepository({required CharactersApiClient charactersApi})
    : _charactersApi = charactersApi;

  Future<CharacterResponse> getCharacters({int? page}) async =>
      _charactersApi.fetchCharacters(page: page);
}
