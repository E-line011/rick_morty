import '../entities/character_entity.dart';

abstract class CharactersRepository {
  Future<CharacterResponseEntity> getCharacters();
}

