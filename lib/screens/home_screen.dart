import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/pose_provider.dart';
import '../providers/theme_provider.dart';
import '../widgets/pose_card.dart';
import '../widgets/search_bar_widget.dart';
import '../utils/constants.dart';
import 'create_pose_screen.dart';
import 'pose_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Yoga Pose Guide'),
        actions: [
          Consumer<ThemeProvider>(
            builder: (context, themeProvider, _) {
              return IconButton(
                icon: Icon(
                  themeProvider.isDarkMode ? Icons.light_mode : Icons.dark_mode,
                ),
                onPressed: () => themeProvider.toggleTheme(),
                tooltip: 'Toggle theme',
              );
            },
          ),
          Consumer<AuthProvider>(
            builder: (context, authProvider, _) {
              return IconButton(
                icon: const Icon(Icons.logout),
                onPressed: () async {
                  await authProvider.signOut();
                },
                tooltip: 'Logout',
              );
            },
          ),
        ],
      ),
      body: Consumer<PoseProvider>(
        builder: (context, poseProvider, _) {
          if (poseProvider.isLoading && poseProvider.allPoses.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          return Column(
            children: [
              // Search Bar
              Padding(
                padding: const EdgeInsets.all(16),
                child: SearchBarWidget(
                  controller: _searchController,
                  hintText: 'Search poses...',
                  onChanged: (value) {
                    poseProvider.setSearchQuery(value);
                  },
                  onClear: () {
                    poseProvider.setSearchQuery('');
                  },
                ),
              ),

              // Filter Chips
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    // Favorites Filter
                    FilterChip(
                      label: const Text('Favorites'),
                      selected: poseProvider.showFavoritesOnly,
                      onSelected: (selected) {
                        poseProvider.setFavoritesOnly(selected);
                      },
                      avatar: Icon(
                        poseProvider.showFavoritesOnly
                            ? Icons.favorite
                            : Icons.favorite_border,
                        size: 18,
                      ),
                    ),
                    const SizedBox(width: 8),

                    // Difficulty Filters
                    ...AppConstants.difficultyLevels.map((difficulty) {
                      final isSelected = poseProvider.selectedDifficulty == difficulty;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          label: Text(difficulty),
                          selected: isSelected,
                          onSelected: (selected) {
                            poseProvider.setDifficultyFilter(selected ? difficulty : null);
                          },
                        ),
                      );
                    }),

                    // Category Filters (limited to first 4 for space)
                    ...AppConstants.categories.take(4).map((category) {
                      final isSelected = poseProvider.selectedCategory == category;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          label: Text(category),
                          selected: isSelected,
                          onSelected: (selected) {
                            poseProvider.setCategoryFilter(selected ? category : null);
                          },
                        ),
                      );
                    }),

                    // Clear Filters
                    if (poseProvider.searchQuery.isNotEmpty ||
                        poseProvider.selectedDifficulty != null ||
                        poseProvider.selectedCategory != null ||
                        poseProvider.showFavoritesOnly)
                      Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: ActionChip(
                          label: const Text('Clear'),
                          onPressed: () {
                            poseProvider.clearFilters();
                            _searchController.clear();
                          },
                          avatar: const Icon(Icons.clear, size: 18),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 8),

              // Poses List
              Expanded(
                child: poseProvider.poses.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.self_improvement,
                              size: 100,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                            const SizedBox(height: 24),
                            Text(
                              poseProvider.allPoses.isEmpty
                                  ? 'Welcome to Yoga Pose Guide!'
                                  : 'No poses match your filters',
                              style: Theme.of(context).textTheme.headlineMedium,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              poseProvider.allPoses.isEmpty
                                  ? 'Your yoga pose library will appear here.'
                                  : 'Try adjusting your search or filters.',
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                            if (poseProvider.allPoses.isEmpty) ...[
                              const SizedBox(height: 24),
                              ElevatedButton.icon(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => const CreatePoseScreen(),
                                    ),
                                  );
                                },
                                icon: const Icon(Icons.add),
                                label: const Text('Create Your First Pose'),
                              ),
                            ],
                          ],
                        ),
                      )
                    : RefreshIndicator(
                        onRefresh: () async {
                          poseProvider.loadPoses();
                        },
                        child: ListView.builder(
                          itemCount: poseProvider.poses.length,
                          itemBuilder: (context, index) {
                            final pose = poseProvider.poses[index];
                            return PoseCard(
                              pose: pose,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => PoseDetailScreen(poseId: pose.id),
                                  ),
                                );
                              },
                              onFavoriteToggle: () {
                                poseProvider.toggleFavorite(
                                  pose.id,
                                  !pose.isFavorite,
                                );
                              },
                            );
                          },
                        ),
                      ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const CreatePoseScreen(),
            ),
          );
        },
        child: const Icon(Icons.add),
        tooltip: 'Create Pose',
      ),
    );
  }
}
