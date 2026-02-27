import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class FirebaseService {
  FirebaseAuth? _auth;
  FirebaseFirestore? _firestore;
  bool _initialized = false;

  Future<void> _ensureInitialized() async {
    if (_initialized) return;
    try {
      if (Firebase.apps.isNotEmpty) {
        _auth = FirebaseAuth.instance;
        _firestore = FirebaseFirestore.instance;
        _initialized = true;
      }
    } catch (e) {
      debugPrint("Firebase lazy init failed: $e");
    }
  }

  /// Signs in anonymously and saves the user alias to Firestore.
  Future<User?> signInAndSaveAlias(String alias, String publicKeyId) async {
    try {
      await _ensureInitialized();
      if (_auth == null || _firestore == null) {
        debugPrint("Firebase not initialized. Skipping sign-in.");
        return null;
      }
      
      UserCredential userCredential = await _auth!.signInAnonymously();
      User? user = userCredential.user;

      if (user != null) {
        await _firestore!.collection('users').doc(user.uid).set({
          'alias': alias,
          'publicKeyId': publicKeyId,
          'lastActive': FieldValue.serverTimestamp(),
          'nodeStatus': 'online',
        });
      }
      return user;
    } catch (e) {
      debugPrint("Firebase Error: $e");
      return null;
    }
  }

  /// Updates the user's network status.
  Future<void> updateStatus(String status) async {
    await _ensureInitialized();
    final user = _auth?.currentUser;
    if (user != null && _firestore != null) {
      await _firestore!.collection('users').doc(user.uid).update({
        'nodeStatus': status,
        'lastActive': FieldValue.serverTimestamp(),
      });
    }
  }
}
