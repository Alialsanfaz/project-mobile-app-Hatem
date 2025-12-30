import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseHelper {
  /// Check if Firebase is initialized
  static bool isInitialized() {
    try {
      Firebase.app();
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Verify Firebase services are available
  static Map<String, bool> verifyServices() {
    return {
      'auth': _checkAuth(),
      'firestore': _checkFirestore(),
    };
  }

  static bool _checkAuth() {
    try {
      FirebaseAuth.instance;
      return true;
    } catch (e) {
      return false;
    }
  }

  static bool _checkFirestore() {
    try {
      FirebaseFirestore.instance;
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Get initialization status
  static String getStatus() {
    if (!isInitialized()) {
      return 'Firebase not initialized';
    }

    final services = verifyServices();
    final allServices = services.values.every((value) => value);

    if (allServices) {
      return 'Firebase initialized successfully';
    } else {
      final failed = services.entries
          .where((entry) => !entry.value)
          .map((entry) => entry.key)
          .join(', ');
      return 'Firebase initialized but some services failed: $failed';
    }
  }
}
