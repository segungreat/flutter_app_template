# 📖 Complete Setup Instructions

## 📂 What's Included

This template includes **30 Dart files** organized in clean architecture:

### Configuration (3 files)
- `app_router.dart` - Go Router configuration with bottom navigation
- `environment_config.dart` - Dev/Staging/Prod environments
- `theme_provider.dart` - Theme state management with Riverpod

### Core Services (21 files)
- **Analytics** (2): Interface + No-op implementation
- **Biometric** (1): Authentication service with local_auth 2.3.0
- **Constants** (1): App-wide constants
- **DI** (1): Riverpod dependency injection container
- **Errors** (2): Failures & exceptions
- **Logging** (1): Logger service with environment control
- **Network** (2): Dio 5.7.0 client + Auth interceptor
- **Storage** (3): Abstract interface + SharedPreferences + Secure storage
- **Theme** (2): Colors + Theme definitions
- **Utils** (3): Error handler + Error display + Form validators

### Features (6 files)
- **Auth Pages** (4): Splash, Login, Register, Forgot Password
- **Home** (2): Main shell with bottom nav + Home page
- **Profile** (1): Profile page
- **Settings** (1): Settings page with theme toggle

## 🔧 Prerequisites

1. **Flutter SDK** 3.0.0 or higher
   ```bash
   flutter --version
   ```

2. **Git** (optional, for version control)
   ```bash
   git --version
   ```

## 📥 Installation Steps

### Step 1: Open Project
```bash
cd flutter_clean_architecture_template
```

### Step 2: Install Dependencies
```bash
flutter pub get
```

You should see all packages installing:
- flutter_riverpod
- go_router  
- dio
- local_auth
- shared_preferences
- flutter_secure_storage
- And 15+ more...

### Step 3: Configure Environment

Open `lib/main.dart` and set your environment:
```dart
// Line 13
EnvironmentConfig.setEnvironment(Environment.dev); // or staging, prod
```

### Step 4: Update API URLs

Open `lib/config/environment_config.dart`:
```dart
static String get baseUrl {
  switch (_environment) {
    case Environment.dev:
      return 'https://YOUR-DEV-API.com'; // ← Change this
    case Environment.staging:
      return 'https://YOUR-STAGING-API.com'; // ← Change this
    case Environment.prod:
      return 'https://YOUR-PROD-API.com'; // ← Change this
  }
}
```

### Step 5: Run the App
```bash
# On emulator/simulator
flutter run

# On specific device
flutter devices  # List devices
flutter run -d YOUR_DEVICE_ID
```

## 🎨 Customization

### Change Brand Colors
`lib/core/theme/app_colors.dart`:
```dart
static const Color primary = Color(0xFFYOUR_COLOR);
static const Color secondary = Color(0xFFYOUR_COLOR);
```

### Change App Name
1. `pubspec.yaml`: Change `name:` field
2. Android: `android/app/src/main/AndroidManifest.xml` - `android:label`
3. iOS: `ios/Runner/Info.plist` - `CFBundleDisplayName`

### Add App Icon
Use `flutter_launcher_icons` package:
```yaml
# pubspec.yaml
dev_dependencies:
  flutter_launcher_icons: ^0.13.1

flutter_launcher_icons:
  android: true
  ios: true
  image_path: "assets/icon/icon.png"
```

Then run:
```bash
flutter pub run flutter_launcher_icons
```

## 📱 Platform-Specific Setup

### Android Biometric Setup ✅
Already configured! The template includes:
- ✅ `FlutterFragmentActivity` in MainActivity.kt
- ✅ `USE_BIOMETRIC` permission in AndroidManifest.xml

### iOS Biometric Setup ✅
Already configured! The template includes:
- ✅ `NSFaceIDUsageDescription` in Info.plist

### Android Build Configuration

1. Update package name in:
   - `android/app/build.gradle` → `applicationId`
   - `android/app/src/main/kotlin/.../MainActivity.kt` → package name

2. For release builds, configure signing:
   - Create keystore
   - Update `android/key.properties`
   - Update `android/app/build.gradle`

### iOS Build Configuration

1. Open `ios/Runner.xcworkspace` in Xcode
2. Update:
   - Bundle Identifier
   - Team
   - Signing certificate

## 🧪 Testing

### Run on Emulator/Simulator
```bash
# Start Android emulator
flutter emulators
flutter emulators --launch YOUR_EMULATOR

# Run app
flutter run
```

### Test Features
1. ✅ Login screen loads
2. ✅ Navigate to Register
3. ✅ Navigate to Forgot Password
4. ✅ Login (dummy - connects to home)
5. ✅ Bottom navigation (Home, Profile, Settings)
6. ✅ Theme toggle in Settings
7. ✅ Biometric prompt (on real device)

## 🔨 Build for Release

### Android APK
```bash
flutter build apk --release
```
Output: `build/app/outputs/flutter-apk/app-release.apk`

### Android App Bundle (for Play Store)
```bash
flutter build appbundle --release
```
Output: `build/app/outputs/bundle/release/app-release.aab`

### iOS
```bash
flutter build ios --release
```
Then archive in Xcode for App Store.

## 🗂️ Project Structure Guide

```
lib/
├── config/           # App configuration
├── core/            # Shared core functionality
│   ├── analytics/   # Analytics interface
│   ├── biometric/   # Biometric auth
│   ├── constants/   # Constants
│   ├── di/         # Dependency injection
│   ├── errors/     # Error types
│   ├── logging/    # Logging
│   ├── network/    # HTTP client
│   ├── storage/    # Storage abstraction
│   ├── theme/      # Themes & colors
│   └── utils/      # Utilities
└── features/        # Feature modules
    ├── auth/       # Authentication
    ├── home/       # Home screen
    ├── profile/    # User profile
    └── settings/   # App settings
```

## 🎯 Next Steps

### Immediate
1. ✅ Run the app
2. ✅ Test all screens
3. ✅ Customize colors
4. ✅ Update API URLs

### Development
1. Implement API integration
2. Add repositories and use cases
3. Create data models
4. Implement authentication logic
5. Add more features

### Production Ready
1. Add unit tests
2. Add widget tests
3. Set up CI/CD
4. Configure app signing
5. Add crash reporting
6. Implement analytics
7. Add localization (if needed)
8. Performance optimization
9. Security audit
10. Submit to stores

## 📚 Documentation

- **Quick Start**: `QUICKSTART.md` - 5-minute guide
- **Full README**: `README.md` - Complete documentation
- **This File**: `SETUP_INSTRUCTIONS.md` - Detailed setup

## 🔍 Verification Checklist

After setup, verify:
- [ ] App runs without errors
- [ ] All screens load correctly
- [ ] Bottom navigation works
- [ ] Theme switching works
- [ ] Form validation works
- [ ] No package version conflicts
- [ ] Android build succeeds
- [ ] iOS build succeeds (if on Mac)

## ❓ Troubleshooting

### "Package version conflict"
```bash
flutter pub upgrade --major-versions
```

### "Could not find MainActivity"
Check package name matches in:
- `AndroidManifest.xml`
- `MainActivity.kt`
- `build.gradle`

### "Module not found" on iOS
```bash
cd ios
pod install
cd ..
flutter run
```

### "Biometric not working"
- Test on real device (emulators have limited support)
- Check permissions (already added)
- Check device has biometric enrolled

### "Theme not persisting"
- Services initialized in main.dart (already done)
- Check storage permissions

## 💡 Tips

1. **Storage Choice**:
   - Use `SecureStorageService` for tokens
   - Use `SharedPreferencesService` for settings

2. **Form Validation**:
   - Current: `FormValidators` (removable)
   - Alternative: `flutter_form_builder`, `formz`, custom

3. **Logging**:
   - Auto-disabled in production
   - Controlled by `EnvironmentConfig`

4. **Analytics**:
   - Currently no-op
   - Ready to swap with Firebase/Mixpanel

5. **Bottom Nav**:
   - Persists on Home/Profile/Settings
   - Use `context.go()` for navigation
   - Use `context.push()` for full-screen pages

## 🆘 Support

If you encounter issues:
1. Check this guide
2. Read README.md
3. Review code comments
4. Check package documentation
5. Flutter documentation: flutter.dev

---

## ✨ You're All Set!

Your Flutter Clean Architecture template is ready to use. Start building your amazing app! 🚀

**Questions about the template structure?** Check the README.md for detailed explanations.

**Ready to code?** Open `lib/features/auth/` and start implementing your authentication logic!

**Happy coding!** 🎉
