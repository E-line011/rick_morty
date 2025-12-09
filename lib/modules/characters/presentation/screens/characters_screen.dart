import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import '../bloc/characters_bloc.dart';
import '../bloc/characters_event.dart';
import '../bloc/characters_state.dart';
import '../providers/favorites_provider.dart';
import '../widgets/character_card/character_card.dart';
import '../widgets/loading_indicator.dart';
import '../widgets/error_widget.dart';
import '../widgets/theme_toggle_button.dart';
import '../../domain/entities/character_entity.dart';

class CharactersScreen extends StatelessWidget {
  const CharactersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Рик и Морти'),
        actions: const [
          ThemeToggleButton(),
          _RefreshButton(),
        ],
      ),
      body: BlocBuilder<CharactersBloc, CharactersState>(
        builder: (context, state) {
          if (state is CharactersLoading && state is! CharactersLoaded) {
            return const LoadingIndicator();
          }

          if (state is CharactersError) {
            return ErrorDisplay(
              message: state.message,
              onRetry: () {
                context.read<CharactersBloc>().add(const RefreshCharactersEvent());
              },
            );
          }

          if (state is CharactersLoaded) {
            return Consumer<FavoritesProvider>(
              builder: (context, favoritesProvider, child) {
                return RefreshIndicator(
                  onRefresh: () {
                    context.read<CharactersBloc>().add(const RefreshCharactersEvent());
                    return Future.value();
                  },
                  child: ListView.builder(
                    itemCount: state.characters.length,
                    itemBuilder: (context, index) {
                      final character = state.characters[index];
                      return _CharacterCardWrapper(
                        character: character,
                        favoritesProvider: favoritesProvider,
                      );
                    },
                  ),
                );
              },
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}

class _RefreshButton extends StatelessWidget {
  const _RefreshButton();

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.refresh),
      onPressed: () {
        context.read<CharactersBloc>().add(const RefreshCharactersEvent());
      },
      tooltip: 'Обновить',
    );
  }
}

class _CharacterCardWrapper extends StatelessWidget {
  final CharacterEntity character;
  final FavoritesProvider favoritesProvider;

  const _CharacterCardWrapper({
    required this.character,
    required this.favoritesProvider,
  });

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: favoritesProvider.isFavorite(character.id),
      builder: (context, snapshot) {
        final isFavorite = snapshot.data ?? false;
        return CharacterCard(
          character: character,
          isFavorite: isFavorite,
          onFavoriteToggle: () {
            favoritesProvider.toggleFavorite(character);
          },
        );
      },
    );
  }
}

