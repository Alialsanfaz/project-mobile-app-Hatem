import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/yoga_pose.dart';
import '../utils/constants.dart';

class FirebaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // ==================== Authentication ====================
  
  User? get currentUser => _auth.currentUser;

  Stream<User?> get authStateChanges => _auth.authStateChanges();

  Future<UserCredential> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      return await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    }
  }

  Future<UserCredential> createUserWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      // Create user document in Firestore
      if (userCredential.user != null) {
        await _firestore.collection(AppConstants.usersCollection).doc(userCredential.user!.uid).set({
          'userId': userCredential.user!.uid,
          'email': email,
          'favoritePoseIds': <String>[],
          'createdAt': FieldValue.serverTimestamp(),
        });
      }
      
      return userCredential;
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }

  String _handleAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'weak-password':
        return 'Password is too weak';
      case 'email-already-in-use':
        return 'Email is already registered';
      case 'user-not-found':
        return 'No user found with this email';
      case 'wrong-password':
        return 'Incorrect password';
      case 'invalid-email':
        return 'Invalid email address';
      default:
        return 'Authentication failed: ${e.message}';
    }
  }

  // ==================== Firestore CRUD Operations ====================

  // Create Pose
  Future<String> createPose(YogaPose pose) async {
    try {
      if (currentUser == null) {
        throw Exception('User must be authenticated');
      }
      
      final poseData = pose.toJson();
      poseData.remove('id'); // Remove empty id, Firebase will generate it
      poseData['userId'] = currentUser!.uid;
      
      final docRef = await _firestore
          .collection(AppConstants.posesCollection)
          .add(poseData);
      
      return docRef.id;
    } catch (e) {
      throw Exception('Failed to create pose: $e');
    }
  }

  // Read All Poses (Stream for real-time updates)
  Stream<List<YogaPose>> getPoses() {
    return _firestore
        .collection(AppConstants.posesCollection)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => YogaPose.fromJson({
                  'id': doc.id,
                  ...doc.data(),
                }))
            .toList());
  }

  // Get User's Poses Only
  Stream<List<YogaPose>> getUserPoses() {
    if (currentUser == null) {
      return Stream.value([]);
    }
    
    return _firestore
        .collection(AppConstants.posesCollection)
        .where('userId', isEqualTo: currentUser!.uid)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => YogaPose.fromJson({
                  'id': doc.id,
                  ...doc.data(),
                }))
            .toList());
  }

  // Get Single Pose
  Future<YogaPose?> getPose(String id) async {
    try {
      final doc = await _firestore
          .collection(AppConstants.posesCollection)
          .doc(id)
          .get();
      
      if (doc.exists) {
        return YogaPose.fromJson({
          'id': doc.id,
          ...doc.data()!,
        });
      }
      return null;
    } catch (e) {
      throw Exception('Failed to get pose: $e');
    }
  }

  // Update Pose
  Future<void> updatePose(YogaPose pose) async {
    try {
      if (currentUser == null || pose.userId != currentUser!.uid) {
        throw Exception('Unauthorized: Cannot update this pose');
      }
      
      final updateData = pose.toJson();
      updateData['lastModified'] = FieldValue.serverTimestamp();
      
      await _firestore
          .collection(AppConstants.posesCollection)
          .doc(pose.id)
          .update(updateData);
    } catch (e) {
      throw Exception('Failed to update pose: $e');
    }
  }

  // Delete Pose
  Future<void> deletePose(String id) async {
    try {
      final pose = await getPose(id);
      if (pose == null) {
        throw Exception('Pose not found');
      }
      
      if (currentUser == null || pose.userId != currentUser!.uid) {
        throw Exception('Unauthorized: Cannot delete this pose');
      }
      
      // Note: Images are stored as URLs in Firestore, no storage cleanup needed
      
      // Delete pose document
      await _firestore
          .collection(AppConstants.posesCollection)
          .doc(id)
          .delete();
    } catch (e) {
      throw Exception('Failed to delete pose: $e');
    }
  }

  // Toggle Favorite
  Future<void> toggleFavorite(String poseId, bool isFavorite) async {
    try {
      if (currentUser == null) {
        throw Exception('User must be authenticated');
      }
      
      await _firestore
          .collection(AppConstants.posesCollection)
          .doc(poseId)
          .update({'isFavorite': isFavorite});
    } catch (e) {
      throw Exception('Failed to update favorite: $e');
    }
  }

}

