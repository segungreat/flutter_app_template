# 🚀 Quick Start Guide

## What You Have

A production-ready Flutter app template with:
- ✅ Clean Architecture
- ✅ Dark/Light themes
- ✅ Riverpod state management  
- ✅ Authentication pages (Login, Register, Forgot Password)
- ✅ Bottom navigation (Home, Profile, Settings)
- ✅ Biometric authentication support
- ✅ Network layer with Dio
- ✅ Storage abstraction (SharedPreferences ready)
- ✅ Error handling
- ✅ Logging & Analytics interfaces

## 📦 Installation (5 minutes)

### 1. Open the project
```bash
cd flutter_clean_architecture_template
```

### 2. Get dependencies
```bash
flutter pub get
```

### 3. Run the app
```bash
flutter run
```

That's it! The app will launch with the login screen.

## 🎯 First Steps

### Test the App Flow
1. **Login Screen** → Tap "Sign Up" 
2. **Register Screen** → Fill form and register
3. **Home Screen** → See bottom navigation
4. **Try Navigation** → Tap Home, Profile, Settings tabs
5. **Toggle Theme** → Go to Settings → Toggle Dark Mode

### Customize Your Brand
1. Open `lib/core/theme/app_colors.dart`
2. Change the primary color:
```dart
static const Color primary = Color(0xFFYOUR_COLOR);
```
3. Hot reload to see changes!

### Configure Your API
1. Open `lib/config/environment_config.dart`
2. Set your API URLs:
```dart
case Environment.dev:
  return 'https://your-api.com';
```

## ⚡ Key Files to Know

| File | Purpose |
|------|---------|
| `lib/main.dart` | App entry point |
| `lib/config/app_router.dart` | All routes |
| `lib/core/theme/app_colors.dart` | Color definitions |
| `lib/core/di/injection_container.dart` | Dependency injection |
| `lib/features/auth/presentation/pages/` | Auth screens |

## 🛠️ Common Tasks

### Add a New Page
1. Create file in appropriate feature folder
2. Add route in `app_router.dart`
3. Navigate using `context.go('/your-route')`

### Add API Call
1. Create data source in `features/*/data/datasources/`
2. Use `DioClient` from DI container
3. Handle errors with try-catch

### Add New Storage Type
1. Implement `StorageService` interface
2. Register in `injection_container.dart`
3. Use via `ref.watch(yourStorageProvider)`

### Toggle Validation
- **Remove**: Delete `form_validators.dart`, set `validator: null`
- **Keep**: Use `FormValidators.validateEmail`, etc.

## 🔧 Build for Production

### Android
```bash
flutter build apk --release
# or
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```

## 📚 Learn More

Read the full `README.md` for:
- Complete architecture explanation
- Biometric authentication setup
- Network request examples
- Error handling patterns
- Storage usage
- Platform configuration
- Production checklist

## 🐛 Troubleshooting

**Bottom navigation not working?**
- Check that routes use `/home`, `/profile`, `/settings`

**Biometric not working?**
- Android: Use FlutterFragmentActivity (already set up)
- iOS: Add NSFaceIDUsageDescription (already set up)
- Test on real device

**Theme not switching?**
- Ensure services initialized in main.dart (already done)

**Need help?**
- Check README.md
- Review code comments
- All core services have examples

---

## 🎉 You're Ready!

Everything is set up. Just:
1. Customize colors
2. Connect your API
3. Implement business logic
4. Ship your app!

**Happy coding!** 🚀
