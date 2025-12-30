import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/yoga_pose.dart';
import '../providers/pose_provider.dart';
import '../providers/auth_provider.dart';
import '../widgets/difficulty_badge.dart';
import '../widgets/category_chip.dart';
import '../widgets/favorite_button.dart';
import 'create_pose_screen.dart';

class PoseDetailScreen extends StatelessWidget {
  final String poseId;

  const PoseDetailScreen({
    super.key,
    required this.poseId,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<PoseProvider>(
      builder: (context, provider, _) {
        return Consumer<AuthProvider>(
          builder: (context, authProvider, _) {
            try {
              final pose = provider.poses.firstWhere((p) => p.id == poseId);
              final isOwner = authProvider.user?.uid == pose.userId;

          return Scaffold(
            appBar: AppBar(
              title: Text(pose.name),
              actions: [
                FavoriteButton(
                  isFavorite: pose.isFavorite,
                  onTap: () {
                    provider.toggleFavorite(pose.id, !pose.isFavorite);
                  },
                ),
                if (isOwner) ...[
                  IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () async {
                      final updatedPose = await Navigator.push<YogaPose>(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CreatePoseScreen(poseToEdit: pose),
                        ),
                      );
                      if (updatedPose != null && context.mounted) {
                        await provider.updatePose(updatedPose);
                        if (context.mounted) {
                          Navigator.pop(context);
                        }
                      }
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () async {
                      final confirm = await showDialog<bool>(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text('Delete Pose'),
                          content: Text('Are you sure you want to delete "${pose.name}"?'),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context, false),
                              child: const Text('Cancel'),
                            ),
                            TextButton(
                              onPressed: () => Navigator.pop(context, true),
                              style: TextButton.styleFrom(
                                foregroundColor: Colors.red,
                              ),
                              child: const Text('Delete'),
                            ),
                          ],
                        ),
                      );

                      if (confirm == true && context.mounted) {
                        final success = await provider.deletePose(pose.id);
                        if (success && context.mounted) {
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Pose deleted successfully')),
                          );
                        } else if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(provider.errorMessage ?? 'Failed to delete pose'),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      }
                    },
                  ),
                ],
              ],
            ),
            body: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Image
                  if (pose.imageUrl != null && pose.imageUrl!.isNotEmpty)
                    _buildImageWidget(pose.imageUrl!),

                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Difficulty and Category
                        Row(
                          children: [
                            DifficultyBadge(difficulty: pose.difficulty),
                            const SizedBox(width: 8),
                            CategoryChip(category: pose.category),
                          ],
                        ),
                        const SizedBox(height: 16),

                        // Description
                        Text(
                          'Description',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          pose.description,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                        const SizedBox(height: 24),

                        // Benefits
                        Text(
                          'Benefits',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 8),
                        ...pose.benefits.map((benefit) => Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Icon(Icons.check_circle_outline,
                                      size: 20, color: Colors.green),
                                  const SizedBox(width: 8),
                                  Expanded(child: Text(benefit)),
                                ],
                              ),
                            )),
                        const SizedBox(height: 24),

                        // Instructions
                        Text(
                          'Instructions',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 8),
                        ...pose.instructions.asMap().entries.map((entry) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 24,
                                  height: 24,
                                  decoration: BoxDecoration(
                                    color: Theme.of(context).colorScheme.primary,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: Text(
                                      '${entry.key + 1}',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    entry.value,
                                    style: Theme.of(context).textTheme.bodyLarge,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
            } catch (e) {
              return Scaffold(
                appBar: AppBar(title: const Text('Pose Details')),
                body: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.error_outline, size: 64, color: Colors.red),
                      const SizedBox(height: 16),
                      const Text('Pose not found'),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Go Back'),
                      ),
                    ],
                  ),
                ),
              );
            }
          },
        );
      },
    );
  }

  Widget _buildImageWidget(String imageUrl) {
    // Check if it's an asset image or external URL
    if (imageUrl.startsWith('assets/')) {
      return Image.asset(
        imageUrl,
        width: double.infinity,
        height: 300,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => Container(
          height: 300,
          color: Colors.grey[300],
          child: const Icon(Icons.error, size: 64),
        ),
      );
    } else {
      // External URL
      return CachedNetworkImage(
        imageUrl: imageUrl,
        width: double.infinity,
        height: 300,
        fit: BoxFit.cover,
        placeholder: (context, url) => Container(
          height: 300,
          color: Colors.grey[300],
          child: const Center(child: CircularProgressIndicator()),
        ),
        errorWidget: (context, url, error) => Container(
          height: 300,
          color: Colors.grey[300],
          child: const Icon(Icons.error, size: 64),
        ),
      );
    }
  }
}
