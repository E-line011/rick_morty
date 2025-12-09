import '../entities/character_entity.dart';

abstract class FavoritesRepository {
  Future<List<CharacterEntity>> getFavorites();
  Future<bool> isFavorite(int characterId);
  Future<void> addFavorite(CharacterEntity character);
  Future<void> removeFavorite(int characterId);
  Future<void> toggleFavorite(CharacterEntity character);
  Stream<void> watchFavorites();
}

