# Yoga Pose Guide - Project Structure

## Clean & Simple Code Organization

```
lib/
├── main.dart                 # App entry point
│
├── models/                   # Data models
│   └── yoga_pose.dart       # YogaPose class with JSON serialization
│
├── services/                 # Backend services
│   └── firebase_service.dart # Firebase operations (Auth, Firestore)
│
├── providers/                # State management (Provider)
│   ├── auth_provider.dart   # Authentication state
│   ├── pose_provider.dart   # Yoga poses state
│   └── theme_provider.dart  # Theme (light/dark) state
│
├── theme/                    # Theme configuration
│   ├── app_theme.dart       # Material Design 3 theme
│   └── app_colors.dart      # Color palette
│
├── widgets/                  # Reusable UI components
│   ├── pose_card.dart       # Card widget for displaying poses
│   ├── difficulty_badge.dart# Difficulty level badge
│   ├── category_chip.dart   # Category display chip
│   ├── favorite_button.dart # Favorite toggle button
│   └── search_bar_widget.dart # Search bar widget
│
├── screens/                  # App screens/pages
│   ├── auth/
│   │   ├── login_screen.dart
│   │   └── register_screen.dart
│   ├── home_screen.dart     # Main screen with pose list and search/filter
│   ├── create_pose_screen.dart # Create/Edit pose screen
│   └── pose_detail_screen.dart # Pose detail view
│
└── utils/                    # Helper functions
    ├── constants.dart       # App constants
    ├── validators.dart      # Form validation helpers
    └── firebase_helper.dart # Firebase helper utilities
```

## Key Principles

1. **Separation of Concerns**: Each folder has a clear purpose
2. **Reusability**: Widgets folder contains reusable components
3. **State Management**: All state logic in providers folder
4. **Clean Code**: Simple, readable, well-documented
5. **Scalability**: Easy to add new features

## Component Library (5 Reusable Widgets)

1. **PoseCard** - Displays pose information in a card format
2. **DifficultyBadge** - Shows difficulty level with color coding
3. **CategoryChip** - Displays pose category
4. **FavoriteButton** - Toggle favorite status
5. **SearchBarWidget** - Search input field with clear button

## State Management Architecture

- **Provider Pattern**: Used for all state management
- **AuthProvider**: Manages user authentication state
- **PoseProvider**: Manages pose data, search, and filter state
- **ThemeProvider**: Manages light/dark theme preference

## Firebase Integration

- **Authentication**: Email/password authentication
- **Firestore**: Database for poses and user data
- **Real-time Updates**: Stream-based data synchronization
- **Image URLs**: External URLs stored in Firestore (no Storage needed)

