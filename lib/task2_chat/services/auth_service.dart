import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final FirebaseAuth auth = FirebaseAuth.instance;
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<User?> signInWithGoogle() async {
    User? user;

    if (kIsWeb) {
      // Web: dùng signInWithPopup
      final googleProvider = GoogleAuthProvider();
      final userCredential = await auth.signInWithPopup(googleProvider);
      user = userCredential.user;
    } else {
      // Mobile: dùng google_sign_in package
      final GoogleSignIn googleSignIn = GoogleSignIn();
      final googleUser = await googleSignIn.signIn();
      if (googleUser == null) return null;

      final googleAuth = await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await auth.signInWithCredential(credential);
      user = userCredential.user;
    }

    if (user != null) {
      final userDoc = firestore.collection('users').doc(user.uid);
      final doc = await userDoc.get();

      if (!doc.exists) {
        await userDoc.set({
          'id': user.uid,
          'name': user.displayName ?? '',
          'email': user.email ?? '',
          'photoUrl': user.photoURL ?? '',
          'about': 'Hello, I am using Flutter Chat',
        });
      }
    }

    return user;
  }

  Future<void> signOut() async {
    await auth.signOut();
  }
}
