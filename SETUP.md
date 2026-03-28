# Nexus — Full Setup Guide

## 1. Clone & install
```bash
git clone https://github.com/YOUR_USERNAME/nexus-app.git
cd nexus-app
flutter pub get
```

## 2. Firebase setup
1. Go to console.firebase.google.com → create project "nexus-app"
2. Add Android app (package: `com.yourname.nexus`)
3. Add iOS app (bundle: `com.yourname.nexus`)
4. Download `google-services.json` → place in `android/app/`
5. Download `GoogleService-Info.plist` → place in `ios/Runner/`
6. Run: `flutterfire configure`
7. Enable: Authentication (Email/Password), Firestore, Storage
8. Copy Firestore rules from FIRESTORE_SCHEMA.md

## 3. OneSignal setup
1. Go to onesignal.com → create app → choose Flutter
2. Copy your App ID
3. In `lib/main.dart` replace `YOUR_ONESIGNAL_APP_ID`
4. Follow OneSignal docs for Android/iOS config files

## 4. Claude API
```bash
# Pass your key at build time (never hardcode)
flutter run --dart-define=CLAUDE_API_KEY=sk-ant-xxxxx
```

## 5. GitHub setup
```bash
git init
git add .
git commit -m "initial: nexus app structure"
git remote add origin https://github.com/YOUR_USERNAME/nexus-app.git
git push -u origin main
```

## 6. GitHub Secrets (for CI)
Add these in GitHub → Settings → Secrets → Actions:
- `CLAUDE_API_KEY`
- `FIREBASE_SERVICE_ACCOUNT` (JSON from Firebase console)
