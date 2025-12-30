class AppConstants {
  // App Info
  static const String appName = 'Yoga Pose Guide';
  
  // Firebase Collections
  static const String posesCollection = 'poses';
  static const String usersCollection = 'users';
  
  // Difficulty Levels
  static const List<String> difficultyLevels = [
    'Beginner',
    'Intermediate',
    'Advanced',
  ];
  
  // Categories
  static const List<String> categories = [
    'Standing',
    'Seated',
    'Inversion',
    'Backbend',
    'Forward Fold',
    'Twist',
    'Balance',
    'Restorative',
  ];
  
  // Validation
  static const int minPasswordLength = 6;
  static const int maxNameLength = 50;
  static const int maxDescriptionLength = 500;
}

