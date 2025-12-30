# Yoga Pose Guide - Flutter Mobile Application

A comprehensive Flutter mobile application for managing and learning yoga poses, built as a final exam project.

## 🎯 Project Overview

This Flutter app allows users to:
- Create, read, update, and delete yoga poses
- Search and filter poses by difficulty, category, and favorites
- View detailed pose information with benefits and instructions
- Manage favorites
- Switch between light and dark themes
- Real-time data synchronization with Firebase

## 📁 Project Structure

The codebase follows a clean, simple, and understandable structure:

```
lib/
├── main.dart                 # App entry point with Firebase initialization
├── models/                   # Data models
│   └── yoga_pose.dart       # YogaPose class with JSON serialization
├── services/                 # Backend services
│   └── firebase_service.dart # Firebase operations (Auth, Firestore)
├── providers/                # State management (Provider)
│   ├── auth_provider.dart   # Authentication state
│   ├── pose_provider.dart   # Yoga poses state (with search/filter)
│   └── theme_provider.dart  # Theme (light/dark) state
├── theme/                    # Theme configuration
│   ├── app_theme.dart       # Material Design 3 theme
│   └── app_colors.dart      # Color palette
├── widgets/                  # Reusable UI components
│   ├── pose_card.dart       # Card widget for displaying poses
│   ├── difficulty_badge.dart # Badge widget for difficulty levels
│   ├── category_chip.dart   # Chip widget for categories
│   ├── favorite_button.dart # Button widget for favorites
│   └── search_bar_widget.dart # Search bar widget
├── screens/                  # App screens/pages
│   ├── auth/
│   │   ├── login_screen.dart
│   │   └── register_screen.dart
│   ├── home_screen.dart     # Main screen with search/filter
│   ├── create_pose_screen.dart # Create/Edit pose screen
│   └── pose_detail_screen.dart # Pose detail view
└── utils/                    # Helper functions
    ├── constants.dart       # App constants
    ├── validators.dart      # Form validation helpers
    └── firebase_helper.dart # Firebase helper utilities
```

## ✨ Features

### Week 1: UI Foundation & Data Modeling ✅
- ✅ Material Design 3 theme with light/dark modes
- ✅ Custom color palette using Material 3 color system
- ✅ Custom typography using Google Fonts (Inter)
- ✅ Comprehensive YogaPose model with JSON serialization
- ✅ Component library with 5 reusable widgets:
  - PoseCard
  - DifficultyBadge
  - CategoryChip
  - FavoriteButton
  - SearchBarWidget

### Week 2: State Management & Backend Integration ✅
- ✅ Provider state management implementation
- ✅ State management for:
  - Pose list with real-time updates
  - User preferences (theme switching)
  - Authentication state
  - Search and filter state
- ✅ Firebase Authentication (email/password)
- ✅ Cloud Firestore integration
- ✅ Image URLs (external URLs or assets - no Storage needed)
- ✅ Complete CRUD operations:
  - ✅ Create pose
  - ✅ Read poses (real-time stream)
  - ✅ Update pose
  - ✅ Delete pose
  - ✅ Toggle favorite
- ✅ Real-time data synchronization
- ✅ Comprehensive error handling

### Week 3: Advanced Features ✅
- ✅ **Search and Filtering**:
  - Search poses by name, description, or category
  - Filter by difficulty (Beginner, Intermediate, Advanced)
  - Filter by category
  - Filter by favorites
  - Clear all filters
- ✅ **Pose Detail Screen**:
  - Full pose information display
  - Image display with caching
  - Benefits list
  - Numbered instructions
  - Edit and delete actions (for owners)
  - Favorite toggle
- ✅ **Edit & Delete Functionality**:
  - Full pose editing capability
  - Delete with confirmation dialog
  - Owner verification
- ✅ **Performance Optimizations**:
  - Lazy loading with ListView.builder
  - Image caching with cached_network_image
  - Efficient state management

## 🚀 Quick Start

### Prerequisites
- Flutter SDK (3.10.1 or later)
- Firebase project (see Firebase Setup below)

### Installation

1. **Clone or download the project**

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Generate JSON serialization code:**
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

4. **Set up Firebase** (see Firebase Setup section)

5. **Run the app:**
   ```bash
   # On Chrome (Web)
   flutter run -d chrome
   
   # Or double-click: quick_run.bat
   
   # On Android (requires Android Studio)
   flutter run
   ```

## 🔥 Firebase Setup

**IMPORTANT**: Before running the app, you must set up Firebase.

### Quick Setup (Recommended)
1. Create a Firebase project at [Firebase Console](https://console.firebase.google.com/)
2. Enable Authentication (Email/Password)
3. Create Firestore Database
4. Add Android/iOS/Web apps and download configuration files
5. Run: `flutterfire configure` (if using FlutterFire CLI)

### Detailed Setup
1. Create Firebase project at [Firebase Console](https://console.firebase.google.com/)
2. Enable Authentication (Email/Password)
3. Create Firestore Database
4. Add Android/iOS/Web apps and download configuration files
5. Place configuration files in respective platform folders
6. Run: `flutterfire configure` (if using FlutterFire CLI)

**What's Already Done:**
- ✅ All Firebase code implemented
- ✅ Firebase initialization ready
- ✅ Build configuration complete
- ✅ Service classes ready

**What You Need:**
- ⏳ Create Firebase project
- ⏳ Add configuration files
- ⏳ Update `firebase_options.dart` with your project values

## 💻 Running the App

### Option 1: Web (Easiest - No Android Studio needed)
```bash
# Double-click quick_run.bat
# OR
flutter run -d chrome
```

### Option 2: Android
1. Set up Android Studio and create an emulator
2. Run: `flutter run`

### Option 3: Windows Desktop
```bash
flutter run -d windows
```

## 📦 Dependencies

### State Management
- `provider: ^6.1.2`

### Firebase
- `firebase_core: ^3.6.0`
- `firebase_auth: ^5.3.1`
- `cloud_firestore: ^5.4.4`
- Note: Using image URLs instead of Firebase Storage

### UI
- `google_fonts: ^6.2.1`
- `cached_network_image: ^3.4.1`

### Utilities
- `json_annotation: ^4.9.0`
- `cached_network_image: ^3.4.1`
- `build_runner: ^2.4.13` (dev)
- `json_serializable: ^6.8.0` (dev)
- Note: Using image URLs instead of image_picker

## 🎨 Design System

### Theme
- Material Design 3
- Light and dark mode support
- Custom color palette (yoga-inspired calm colors)
- Google Fonts (Inter)

### Colors
- Primary: Calm teal (#4A90A4)
- Secondary: Nature green (#6B9F78)
- Tertiary: Earth tone (#9B7A5F)

## 🔐 Authentication

The app uses Firebase Authentication with email/password:
- Users can register new accounts
- Users can login with existing accounts
- Authentication state is managed throughout the app
- User-specific data (poses) are isolated per user

## 📊 Data Model

### YogaPose
- `id`: Unique identifier
- `name`: Pose name
- `description`: Pose description
- `imageUrl`: Optional image URL
- `difficulty`: Beginner, Intermediate, or Advanced
- `category`: Standing, Seated, Inversion, etc.
- `benefits`: List of benefits
- `instructions`: List of step-by-step instructions
- `isFavorite`: Favorite status
- `userId`: Owner's user ID
- `createdAt`: Creation timestamp
- `lastModified`: Last modification timestamp

## 🧪 Testing

### Manual Testing Checklist
1. ✅ User registration and login
2. ✅ Create a yoga pose
3. ✅ View pose list
4. ✅ Search poses
5. ✅ Filter by difficulty/category/favorites
6. ✅ View pose details
7. ✅ Edit a pose
8. ✅ Delete a pose
9. ✅ Toggle favorites
10. ✅ Switch theme (light/dark)

## 📝 Code Quality

- ✅ Clean, simple, and understandable code structure
- ✅ Separation of concerns (models, services, providers, screens)
- ✅ Reusable components (5+ widgets)
- ✅ Proper error handling
- ✅ Type-safe code with null safety
- ✅ Web compatibility
- ✅ Performance optimizations

## 🐛 Troubleshooting

### Common Issues

**"No pubspec.yaml file found"**
- Make sure you're in the `flutter_application_1` directory

**Firebase errors on web**
- Check `firebase_options.dart` has valid web app ID
- Make sure web app is added in Firebase Console

**Out of memory errors**
- Run on Chrome: `flutter run -d chrome`

**Build errors**
- Clean build: `flutter clean && flutter pub get`

## 📚 Documentation Files

- `README.md` - This file (setup instructions and project overview)
- `docs/AI_INTEGRATION_LOG.md` - AI usage documentation (required for submission)
- `docs/PROJECT_STRUCTURE.md` - Technical documentation of code organization
- `docs/PROJECT_SUMMARY.md` - Project completion summary

## 🎓 Project Requirements Checklist

### Week 1: UI Foundation & Data Modeling ✅
- ✅ Material Design 3 theme
- ✅ Custom color palette
- ✅ Custom typography
- ✅ Component library (5+ widgets)
- ✅ Data model with JSON serialization

### Week 2: State Management & Backend ✅
- ✅ State management (Provider)
- ✅ Firebase integration
- ✅ Authentication
- ✅ CRUD operations
- ✅ Real-time updates
- ✅ Error handling

### Week 3: Advanced Features ✅
- ✅ Search and filtering
- ✅ Pose detail screen
- ✅ Edit/Delete functionality
- ✅ Performance optimizations

## 📄 License

This project is created for educational purposes as part of a Mobile Application Development course.

## 👤 Author

Final Exam Project - Fall 2025

---

**Ready to use!** Run `quick_run.bat` or `flutter run -d chrome` to get started.
