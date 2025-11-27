import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:rickandmortycharacterslistsa/data/api/characters/characters_api_paths.dart';
import 'package:rickandmortycharacterslistsa/data/api/characters/models/response/character_response.dart';

part 'characters_api_client.g.dart';

@RestApi()
abstract class CharactersApiClient {
  factory CharactersApiClient(Dio dio, {String baseUrl}) = _CharactersApiClient;

  @GET(CharactersApiPaths.characters)
  Future<CharacterResponse> fetchCharacters({@Query('page') int? page});
}
