import 'package:firebase_core/firebase_core.dart';

// IMPORTANT: This is a template file.
// Copy this to lib/firebase_options.dart and fill in your actual Firebase credentials.
// 
// WARNING: Never commit the actual firebase_options.dart with real credentials!
// It's excluded in .gitignore for security reasons.
//
// How to get your credentials:
// 1. Go to https://console.firebase.google.com
// 2. Select your project
// 3. Click Settings (gear icon) → Project Settings
// 4. Go to General tab
// 5. Copy the values and paste them below

class DefaultFirebaseOptions {
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'YOUR_API_KEY', // Example: AIzaSy...
    appId: '1:YOUR_SENDER_ID:android:YOUR_APP_ID', // From google-services.json
    messagingSenderId: 'YOUR_SENDER_ID', // From google-services.json
    projectId: 'YOUR_PROJECT_ID', // From Firebase Console
    storageBucket: 'YOUR_PROJECT_ID.appspot.com', // From Firebase Console
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'YOUR_API_KEY',
    appId: '1:YOUR_SENDER_ID:ios:YOUR_APP_ID',
    messagingSenderId: 'YOUR_SENDER_ID',
    projectId: 'YOUR_PROJECT_ID',
    storageBucket: 'YOUR_PROJECT_ID.appspot.com',
  );

  static FirebaseOptions get currentPlatform {
    return android; // Change to ios if needed
  }
}
