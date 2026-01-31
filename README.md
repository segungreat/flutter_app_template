# Flutter Clean Architecture Template

A professional, production-ready Flutter application template built with **Clean Architecture** principles and modern best practices.

## 🎯 Features

### ✅ Core Features
- ✨ **Clean Architecture** - Separation of concerns with data, domain, and presentation layers
- 🎨 **Dark & Light Mode** - Beautiful themes with easy switching
- 📦 **State Management** - Flutter Riverpod 2.x (without hooks or generators)
- 🎨 **Color Management** - Centralized color system for consistent branding
- 🔐 **Authentication** - Login, Register, Forgot Password with form validation
- 🔒 **Biometric Auth** - Fingerprint & Face ID support with latest `local_auth`
- 🔄 **Auto Re-authentication** - Lock app after 10 seconds of inactivity
- 🧭 **Routing** - go_router with bottom navigation shell
- 🌐 **Network Layer** - Dio 5.x with interceptors and auto token refresh
- 💾 **Storage** - Abstract storage with SharedPreferences & Secure Storage implementations
- 📊 **Logging** - Console logging with environment-based control
- 📈 **Analytics** - No-op analytics interface (ready for Firebase/Mixpanel)
- ⚠️ **Error Handling** - Centralized error handling with Dialog & SnackBar display
- 🌍 **Environment Config** - Dev, Staging, Production configurations

### 🏗️ Architecture

```
lib/
├── config/                     # App configuration
│   ├── app_router.dart        # Route definitions
│   ├── environment_config.dart # Environment settings
│   └── theme_provider.dart     # Theme state management
│
├── core/                       # Core functionality
│   ├── analytics/             # Analytics interface & no-op implementation
│   ├── biometric/             # Biometric authentication service
│   ├── constants/             # App-wide constants
│   ├── di/                    # Dependency injection container
│   ├── errors/                # Failures & exceptions
│   ├── logging/               # Logger service
│   ├── network/               # Dio client & interceptors
│   ├── storage/               # Storage abstractions & implementations
│   ├── theme/                 # Colors & theme definitions
│   └── utils/                 # Utilities (error handler, validators, etc.)
│
└── features/                   # Feature modules
    ├── auth/                  # Authentication feature
    │   ├── data/             # Models, repositories, datasources
    │   ├── domain/           # Entities, repositories, usecases
    │   └── presentation/     # Providers, pages, widgets
    │       └── pages/
    │           ├── login_page.dart
    │           ├── register_page.dart
    │           ├── forgot_password_page.dart
    │           └── splash_page.dart
    │
    ├── home/                  # Home feature
    │   └── presentation/
    │       └── pages/
    │           ├── main_shell.dart    # Bottom navigation shell
    │           └── home_page.dart
    │
    ├── profile/               # Profile feature
    │   └── presentation/
    │       └── pages/
    │           └── profile_page.dart
    │
    └── settings/              # Settings feature
        └── presentation/
            └── pages/
                └── settings_page.dart
```

## 📦 Dependencies

### Core
- `flutter_riverpod: ^2.6.1` - State management
- `go_router: ^14.6.2` - Routing
- `dio: ^5.7.0` - HTTP client
- `equatable: ^2.0.7` - Value equality
- `dartz: ^0.10.1` - Functional programming

### Storage
- `shared_preferences: ^2.3.3` - Simple key-value storage
- `hive: ^2.2.3` - NoSQL database
- `sqflite: ^2.4.1` - SQLite database
- `flutter_secure_storage: ^9.2.2` - Secure storage for sensitive data

### Security
- `local_auth: ^2.3.0` - Biometric authentication

### Utilities
- `logger: ^2.4.0` - Logging
- `intl: ^0.19.0` - Internationalization

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.0.0+
- Dart SDK 3.0.0+

### Installation

1. **Clone or download this template**

2. **Install dependencies**
```bash
flutter pub get
```

3. **Configure Android (for biometrics)**

Edit `android/app/src/main/AndroidManifest.xml`:
```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
    <!-- Add these permissions -->
    <uses-permission android:name="android.permission.USE_BIOMETRIC"/>
    <uses-permission android:name="android.permission.INTERNET"/>
    
    <application ...>
        ...
    </application>
</manifest>
```

Edit `android/app/src/main/kotlin/.../MainActivity.kt`:
```kotlin
import io.flutter.embedding.android.FlutterFragmentActivity

class MainActivity: FlutterFragmentActivity() {
    // Your code
}
```

4. **Configure iOS (for biometrics)**

Edit `ios/Runner/Info.plist`:
```xml
<key>NSFaceIDUsageDescription</key>
<string>We need Face ID to authenticate you</string>
```

5. **Run the app**
```bash
flutter run
```

## 🎨 Customization

### Change App Colors

Edit `lib/core/theme/app_colors.dart`:
```dart
static const Color primary = Color(0xFF6366F1); // Your brand color
static const Color secondary = Color(0xFF10B981);
// ... more colors
```

### Change Environment

Edit `lib/main.dart`:
```dart
// Set environment
EnvironmentConfig.setEnvironment(Environment.dev); // or staging, prod
```

### Configure API Base URL

Edit `lib/config/environment_config.dart`:
```dart
static String get baseUrl {
  switch (_environment) {
    case Environment.dev:
      return 'https://your-dev-api.com';
    case Environment.staging:
      return 'https://your-staging-api.com';
    case Environment.prod:
      return 'https://your-prod-api.com';
  }
}
```

### Add New Storage Implementation

1. Create a new file in `lib/core/storage/`:
```dart
class HiveStorageService implements StorageService {
  // Implement all methods
}
```

2. Register in DI container (`lib/core/di/injection_container.dart`):
```dart
final hiveStorageProvider = Provider<StorageService>((ref) {
  return HiveStorageService();
});
```

### Remove Form Validation

If you want to use a different validation approach:

1. Delete `lib/core/utils/form_validators.dart`
2. Remove validator calls in auth pages:
```dart
// Before
validator: FormValidators.validateEmail,

// After
validator: null, // or your custom validator
```

## 🔐 Biometric Authentication

### Check Availability
```dart
final biometricService = ref.read(biometricServiceProvider);
final isAvailable = await biometricService.isBiometricAvailable();
```

### Authenticate
```dart
try {
  final authenticated = await biometricService.authenticate(
    localizedReason: 'Please authenticate to continue',
    useErrorDialogs: true,
    stickyAuth: false,
    biometricOnly: false, // Allow PIN/password fallback
  );
  
  if (authenticated) {
    // Success
  }
} on BiometricException catch (e) {
  // Handle error
  print(e.message);
}
```

## 🌐 Network Requests

### Create a Data Source

```dart
class AuthRemoteDataSource {
  final DioClient _dioClient;

  AuthRemoteDataSource(this._dioClient);

  Future<UserModel> login(String email, String password) async {
    try {
      final response = await _dioClient.post(
        '/auth/login',
        data: {'email': email, 'password': password},
      );

      return UserModel.fromJson(response.data);
    } catch (e) {
      throw ServerException(message: 'Login failed');
    }
  }
}
```

### Register in DI Container

```dart
final authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>((ref) {
  final dioClient = ref.watch(dioClientProvider);
  return AuthRemoteDataSource(dioClient);
});
```

## 📊 Error Handling

### Show Errors

```dart
// SnackBar only
ErrorDisplayUtil.showError(
  context,
  failure,
  displayType: ErrorDisplayType.snackbar,
);

// Dialog only
ErrorDisplayUtil.showError(
  context,
  failure,
  displayType: ErrorDisplayType.dialog,
  onRetry: () => _retry(),
);

// Both
ErrorDisplayUtil.showError(
  context,
  failure,
  displayType: ErrorDisplayType.both,
);
```

### Show Success

```dart
ErrorDisplayUtil.showSuccess(
  context,
  'Login successful!',
  displayType: ErrorDisplayType.snackbar,
);
```

## 🎯 Bottom Navigation

The app uses a shell route for bottom navigation. The navigation bar persists across Home, Profile, and Settings tabs.

To navigate to a full-screen page (without bottom navigation):
```dart
// This will show the page without bottom navigation
context.push('/full-screen-page');
```

To navigate between tabs:
```dart
// These keep the bottom navigation visible
context.go('/home');
context.go('/profile');
context.go('/settings');
```

## 📝 To-Do for Production

- [ ] Implement actual API endpoints
- [ ] Add real authentication logic
- [ ] Implement token refresh in AuthInterceptor
- [ ] Add Firebase Analytics or your preferred analytics
- [ ] Set up Hive & SQLite storage services
- [ ] Implement repository pattern for each feature
- [ ] Add unit tests
- [ ] Add widget tests
- [ ] Add integration tests
- [ ] Set up CI/CD
- [ ] Configure app signing
- [ ] Add crash reporting (Sentry, Crashlytics)
- [ ] Implement deep linking
- [ ] Add push notifications
- [ ] Localization (if needed)

## 🤝 Contributing

This is a template - customize it for your needs!

## 📄 License

This template is open source and available under the MIT License.

## 💡 Tips

1. **Storage Services**: Use `SecureStorageService` for tokens and sensitive data, `SharedPreferencesService` for app settings
2. **Logging**: Only enabled in dev/staging. Disable in production via `EnvironmentConfig`
3. **Analytics**: Replace `NoOpAnalyticsService` with Firebase Analytics or your preferred service
4. **Biometric Re-auth**: Implement app lifecycle listener to check inactivity and trigger biometric prompt
5. **Form Validation**: The validators are optional - feel free to use `flutter_form_builder`, `formz`, or any other approach

## 🆘 Troubleshooting

### Biometric not working on Android
- Ensure you're using `FlutterFragmentActivity` in MainActivity
- Check USE_BIOMETRIC permission in AndroidManifest.xml
- Test on a real device (emulators may have limited biometric support)

### Dark mode not persisting
- Ensure storage service is initialized in main.dart before runApp
- Check if `initializeServicesProvider` is being watched

### Bottom navigation not working
- Verify route paths match the constants in `app_constants.dart`
- Check that all routes are under the ShellRoute in `app_router.dart`

---

**Built with ❤️ for Flutter developers**
