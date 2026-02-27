import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

class FirebaseService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Signs in anonymously and saves the user alias to Firestore.
  Future<User?> signInAndSaveAlias(String alias, String publicKeyId) async {
    try {
      UserCredential userCredential = await _auth.signInAnonymously();
      User? user = userCredential.user;

      if (user != null) {
        await _firestore.collection('users').doc(user.uid).set({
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
    final user = _auth.currentUser;
    if (user != null) {
      await _firestore.collection('users').doc(user.uid).update({
        'nodeStatus': status,
        'lastActive': FieldValue.serverTimestamp(),
      });
    }
  }
}
