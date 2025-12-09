import 'package:flutter/material.dart';

class CharacterFavoriteButton extends StatelessWidget {
  final bool isFavorite;
  final VoidCallback onFavoriteToggle;

  const CharacterFavoriteButton({
    super.key,
    required this.isFavorite,
    required this.onFavoriteToggle,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      transitionBuilder: (child, animation) {
        return ScaleTransition(
          scale: animation,
          child: child,
        );
      },
      child: IconButton(
        key: ValueKey(isFavorite),
        icon: Icon(
          isFavorite ? Icons.star : Icons.star_border,
          color: isFavorite ? Colors.amber : null,
        ),
        onPressed: onFavoriteToggle,
      ),
    );
  }
}

