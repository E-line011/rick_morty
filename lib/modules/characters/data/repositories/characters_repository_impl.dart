import '../../domain/entities/character_entity.dart';
import '../../domain/repositories/characters_repository.dart';
import '../datasources/characters_remote_datasource.dart';

class CharactersRepositoryImpl implements CharactersRepository {
  final CharactersRemoteDataSource remoteDataSource;

  CharactersRepositoryImpl({
    required this.remoteDataSource,
  });

  @override
  Future<CharacterResponseEntity> getCharacters() async {
    try {
      final characterResponse = await remoteDataSource.getCharacters();
      return characterResponse.toEntity();
    } catch (e) {
      throw Exception('Error fetching characters: $e');
    }
  }
}

