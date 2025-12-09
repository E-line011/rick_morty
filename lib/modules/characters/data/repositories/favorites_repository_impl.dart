import '../../domain/entities/character_entity.dart';
import '../../domain/repositories/favorites_repository.dart';
import '../datasources/favorites_local_datasource.dart';
import '../models/character_model.dart';

class FavoritesRepositoryImpl implements FavoritesRepository {
  final FavoritesLocalDataSource localDataSource;

  FavoritesRepositoryImpl(this.localDataSource);

  @override
  Future<List<CharacterEntity>> getFavorites() async {
    final models = await localDataSource.getFavorites();
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<bool> isFavorite(int characterId) async {
    return await localDataSource.isFavorite(characterId);
  }

  @override
  Future<void> addFavorite(CharacterEntity character) async {
    final model = CharacterModel.fromEntity(character);
    await localDataSource.addFavorite(model);
  }

  @override
  Future<void> removeFavorite(int characterId) async {
    await localDataSource.removeFavorite(characterId);
  }

  @override
  Future<void> toggleFavorite(CharacterEntity character) async {
    final model = CharacterModel.fromEntity(character);
    await localDataSource.toggleFavorite(model);
  }

  @override
  Stream<void> watchFavorites() {
    return localDataSource.watchFavorites().map((_) {});
  }
}

