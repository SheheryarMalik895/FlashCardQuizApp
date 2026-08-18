import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.
///
/// Generated from project `flashcardquiz-16bd2`.
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return web;
      case TargetPlatform.windows:
        return web;
      case TargetPlatform.linux:
        return web;
      default:
        return web;
    }
  }

  static bool get isConfigured => true;

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBtxJsP5IqAwTsd5iUY_CiWRaWkNZ5uT_U',
    appId: '1:1060309199476:web:9cf215a5b40e15d74e3f21',
    messagingSenderId: '1060309199476',
    projectId: 'flashcardquiz-16bd2',
    authDomain: 'flashcardquiz-16bd2.firebaseapp.com',
    storageBucket: 'flashcardquiz-16bd2.firebasestorage.app',
    measurementId: 'G-Z0BDN9Z5Z7',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBtxJsP5IqAwTsd5iUY_CiWRaWkNZ5uT_U',
    appId: '1:1060309199476:android:9cf215a5b40e15d74e3f21',
    messagingSenderId: '1060309199476',
    projectId: 'flashcardquiz-16bd2',
    storageBucket: 'flashcardquiz-16bd2.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyBtxJsP5IqAwTsd5iUY_CiWRaWkNZ5uT_U',
    appId: '1:1060309199476:ios:9cf215a5b40e15d74e3f21',
    messagingSenderId: '1060309199476',
    projectId: 'flashcardquiz-16bd2',
    storageBucket: 'flashcardquiz-16bd2.firebasestorage.app',
    iosBundleId: 'com.example.flashcardquiz',
  );
}

