import 'package:flutter/foundation.dart';
import '../models/yoga_pose.dart';
import '../services/firebase_service.dart';

class PoseProvider with ChangeNotifier {
  final FirebaseService _firebaseService = FirebaseService();
  
  List<YogaPose> _poses = [];
  List<YogaPose> _favoritePoses = [];
  bool _isLoading = false;
  String? _errorMessage;
  String _searchQuery = '';
  String? _selectedDifficulty;
  String? _selectedCategory;
  bool _showFavoritesOnly = false;

  List<YogaPose> get poses => _filteredPoses;
  List<YogaPose> get allPoses => _poses;
  List<YogaPose> get favoritePoses => _favoritePoses;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String get searchQuery => _searchQuery;
  String? get selectedDifficulty => _selectedDifficulty;
  String? get selectedCategory => _selectedCategory;
  bool get showFavoritesOnly => _showFavoritesOnly;

  List<YogaPose> get _filteredPoses {
    var filtered = List<YogaPose>.from(_poses);

    // Filter by favorites
    if (_showFavoritesOnly) {
      filtered = filtered.where((pose) => pose.isFavorite).toList();
    }

    // Filter by difficulty
    if (_selectedDifficulty != null && _selectedDifficulty!.isNotEmpty) {
      filtered = filtered.where((pose) => pose.difficulty == _selectedDifficulty).toList();
    }

    // Filter by category
    if (_selectedCategory != null && _selectedCategory!.isNotEmpty) {
      filtered = filtered.where((pose) => pose.category == _selectedCategory).toList();
    }

    // Filter by search query
    if (_searchQuery.isNotEmpty) {
      final query = _searchQuery.toLowerCase();
      filtered = filtered.where((pose) {
        return pose.name.toLowerCase().contains(query) ||
            pose.description.toLowerCase().contains(query) ||
            pose.category.toLowerCase().contains(query);
      }).toList();
    }

    return filtered;
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setDifficultyFilter(String? difficulty) {
    _selectedDifficulty = difficulty;
    notifyListeners();
  }

  void setCategoryFilter(String? category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void setFavoritesOnly(bool showOnly) {
    _showFavoritesOnly = showOnly;
    notifyListeners();
  }

  void clearFilters() {
    _searchQuery = '';
    _selectedDifficulty = null;
    _selectedCategory = null;
    _showFavoritesOnly = false;
    notifyListeners();
  }

  PoseProvider() {
    loadPoses();
  }

  void loadPoses() {
    _firebaseService.getPoses().listen(
      (List<YogaPose> poses) {
        _poses = poses;
        _favoritePoses = poses.where((pose) => pose.isFavorite).toList();
        notifyListeners();
      },
      onError: (error) {
        _errorMessage = error.toString();
        notifyListeners();
      },
    );
  }

  void loadUserPoses() {
    _firebaseService.getUserPoses().listen(
      (List<YogaPose> poses) {
        _poses = poses;
        _favoritePoses = poses.where((pose) => pose.isFavorite).toList();
        notifyListeners();
      },
      onError: (error) {
        _errorMessage = error.toString();
        notifyListeners();
      },
    );
  }

  Future<bool> createPose(YogaPose pose) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      await _firebaseService.createPose(pose);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> updatePose(YogaPose pose) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      await _firebaseService.updatePose(pose);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> deletePose(String id) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      await _firebaseService.deletePose(id);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> toggleFavorite(String poseId, bool isFavorite) async {
    try {
      await _firebaseService.toggleFavorite(poseId, isFavorite);
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}

