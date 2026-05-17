import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return android; // fallback
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyAjvXhFoFh5O47El3D0FHWUDkJMZLfBUOI',
    appId: '1:603492801356:android:a8dd4ed9a09873cc4e8de9',
    messagingSenderId: '603492801356',
    projectId: 'exercise2app',
    storageBucket: 'exercise2app.firebasestorage.app',
  );

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyB4zr5POYPsg_HjsYsLpvbXPo23pOjvmlQ',
    appId: '1:603492801356:web:fe409ff7880b53884e8de9',
    messagingSenderId: '603492801356',
    projectId: 'exercise2app',
    authDomain: 'exercise2app.firebaseapp.com',
    storageBucket: 'exercise2app.firebasestorage.app',
    measurementId: 'G-VXYKVCK27Y',
  );
}
