import 'package:flutter/material.dart';

import '../state/app_state.dart';

class FavoriteButton extends StatelessWidget {
  final String attireId;
  final double size;
  const FavoriteButton({super.key, required this.attireId, this.size = 34});

  @override
  Widget build(BuildContext context) {
    final app = context.app;
    final fav = app.isFavorite(attireId);
    return Material(
      color: Colors.white.withValues(alpha: .9),
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: () => app.toggleFavorite(attireId),
        child: SizedBox(
          width: size,
          height: size,
          child: Icon(
            fav ? Icons.favorite : Icons.favorite_border,
            size: size * .55,
            color: const Color(0xFF6D1B2B),
          ),
        ),
      ),
    );
  }
}
