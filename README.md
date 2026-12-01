# CHATRA — Complete Messaging & Communication Platform

**Tagline:** Connect. Communicate. Together.

## Included in this Complete Package
- **18-Module Clean Architecture + Repository Pattern** (`core`, `config`, `models`, `services`, `repositories`, `providers`, and 12 feature modules)
- **Full Firebase Backend Integration:** Auth (Phone OTP), Cloud Firestore (10 collections), Firebase Storage (progress tracking), FCM Push Notifications, App Check
- **WebRTC Voice & Video Calling:** 1-to-1 & Group Signaling via Firestore + STUN/TURN configuration
- **3-Zone Premium UI:** `ChatraTopHeader`, `ChatraMainContent`, `ChatraBottomNav` with Dark & Light Modes
- **Cloud Functions (`functions/`):** Automated Push Notifications, Call Alerts & 24h Status Cleanup
- **Security:** `firestore.rules`, `storage.rules`, `firestore.indexes.json`, `AndroidManifest.xml`

## Setup Steps (After Uploading to GitHub / Opening in VS Code)
1. Run `flutter create .` (generates native `android/` & `ios/` build wrappers around our `lib/` and `AndroidManifest.xml`)
2. Run `flutter pub get`
3. Run `flutterfire configure` (replaces `lib/firebase_options.dart` with your Firebase project keys)
4. Deploy Firebase rules & functions:
   ```bash
   firebase deploy --only firestore:rules,firestore:indexes,storage,functions
   ```
5. Run on a real Android device: `flutter run`
6. Build Release APK: `flutter build apk --release`
7. Build Play Store App Bundle: `flutter build appbundle --release`
