import '../entities/character_entity.dart';
import '../repositories/characters_repository.dart';

class GetCharactersUseCase {
  final CharactersRepository repository;

  GetCharactersUseCase(this.repository);

  Future<CharacterResponseEntity> call() async {
    return await repository.getCharacters();
  }
}

