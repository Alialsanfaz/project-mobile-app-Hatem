import 'package:flutter/material.dart';
import '../models/yoga_pose.dart';
import 'difficulty_badge.dart';
import 'category_chip.dart';
import 'favorite_button.dart';

class PoseCard extends StatelessWidget {
  final YogaPose pose;
  final VoidCallback? onTap;
  final VoidCallback? onFavoriteToggle;

  const PoseCard({
    super.key,
    required this.pose,
    this.onTap,
    this.onFavoriteToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      pose.name,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  if (onFavoriteToggle != null)
                    FavoriteButton(
                      isFavorite: pose.isFavorite,
                      onTap: onFavoriteToggle,
                    ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                pose.description,
                style: Theme.of(context).textTheme.bodyMedium,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  DifficultyBadge(difficulty: pose.difficulty),
                  const SizedBox(width: 8),
                  CategoryChip(category: pose.category),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

