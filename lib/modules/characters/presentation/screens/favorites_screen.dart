import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/favorites_provider.dart';
import '../widgets/character_card/character_card.dart';
import '../widgets/empty_favorites.dart';
import '../widgets/theme_toggle_button.dart';
import '../../domain/entities/character_entity.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Избранное'),
        actions: const [
          ThemeToggleButton(),
          _SortMenuButton(),
        ],
      ),
      body: Consumer<FavoritesProvider>(
        builder: (context, favoritesProvider, child) {
          final favorites = favoritesProvider.favorites;

          if (favorites.isEmpty) {
            return const EmptyFavorites();
          }

          return ListView.builder(
            itemCount: favorites.length,
            itemBuilder: (context, index) {
              final character = favorites[index];
              return _DismissibleCharacterCard(
                character: character,
                favoritesProvider: favoritesProvider,
              );
            },
          );
        },
      ),
    );
  }
}

class _SortMenuButton extends StatelessWidget {
  const _SortMenuButton();

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<SortOption>(
      icon: const Icon(Icons.sort),
      onSelected: (option) {
        context.read<FavoritesProvider>().setSortOption(option);
      },
      itemBuilder: (context) => [
        const PopupMenuItem(
          value: SortOption.name,
          child: Text('По имени'),
        ),
        const PopupMenuItem(
          value: SortOption.status,
          child: Text('По статусу'),
        ),
        const PopupMenuItem(
          value: SortOption.species,
          child: Text('По виду'),
        ),
      ],
    );
  }
}

class _DismissibleCharacterCard extends StatelessWidget {
  final CharacterEntity character;
  final FavoritesProvider favoritesProvider;

  const _DismissibleCharacterCard({
    required this.character,
    required this.favoritesProvider,
  });

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key('favorite_${character.id}'),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        color: Colors.red,
        child: const Icon(
          Icons.delete,
          color: Colors.white,
        ),
      ),
      onDismissed: (direction) {
        favoritesProvider.removeFavorite(character.id);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${character.name} удален из избранного'),
            action: SnackBarAction(
              label: 'Отменить',
              onPressed: () {
                favoritesProvider.toggleFavorite(character);
              },
            ),
          ),
        );
      },
      child: CharacterCard(
        character: character,
        isFavorite: true,
        onFavoriteToggle: () {
          favoritesProvider.toggleFavorite(character);
        },
      ),
    );
  }
}

