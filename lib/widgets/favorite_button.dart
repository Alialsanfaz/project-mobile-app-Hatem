import 'package:flutter/material.dart';

class FavoriteButton extends StatelessWidget {
  final bool isFavorite;
  final VoidCallback? onTap;
  final double? iconSize;

  const FavoriteButton({
    super.key,
    required this.isFavorite,
    this.onTap,
    this.iconSize,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(
        isFavorite ? Icons.favorite : Icons.favorite_border,
        color: isFavorite ? Colors.red : null,
        size: iconSize,
      ),
      onPressed: onTap,
      tooltip: isFavorite ? 'Remove from favorites' : 'Add to favorites',
    );
  }
}

