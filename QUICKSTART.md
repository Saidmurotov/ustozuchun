# Quick Start Guide - Aqlli Maktab

## 🚀 5-Minute Setup

### Step 1: Install Dependencies
```bash
flutter pub get
```

### Step 2: Generate Code
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### Step 3: Run the App
```bash
flutter run
```

## 🔐 Login with Demo Credentials

**Phone:** `+998901234567`
**Password:** `123456`

The app uses mock data, so you can login instantly (with a 2-second simulated delay).

## 📱 Current Implementation Status

### ✅ Implemented
- ✅ Authentication foundation
- ✅ Login screen with validation
- ✅ Phone number formatting & validation
- ✅ Password strength validation
- ✅ Mock data source
- ✅ Error handling system
- ✅ Theme configuration (Material 3)
- ✅ Dependency injection setup

### ⏳ Coming Soon
- Dashboard screen
- Attendance management
- Schedule/Jadval
- Grades/Baholar
- Nutrition monitoring

## 📁 Project Structure Quick Reference

```
lib/
├── core/              # Shared utilities, theme, error handling
├── features/          # Feature modules
│   └── auth/          # Login/Auth feature (currently implemented)
├── config/            # DI setup
└── main.dart          # Entry point
```

## 🎯 Understanding the Code Flow

### How Login Works:

1. **User enters phone + password** → LoginScreen captures input
2. **User taps "Kirish" button** → LoginBloc receives event
3. **BLoC calls LoginUseCase** → Validates and processes request
4. **UseCase calls Repository** → Fetches from datasource
5. **Repository calls DataSource** → Mock source returns data
6. **Data flows back up** → BLoC emits success/failure state
7. **UI updates** → Shows success or error message

### Layers:
- **Presentation:** UI (LoginScreen) + State (LoginBloc)
- **Domain:** Business logic (LoginUseCase) + Contracts (AuthRepository)
- **Data:** Implementation (AuthRepositoryImpl) + Mock (MockDataSource)

## 🛠️ Common Tasks

### Add a New Screen

1. Create `lib/features/feature_name/presentation/pages/feature_screen.dart`
2. Create `lib/features/feature_name/presentation/bloc/feature_bloc.dart` (events + states)
3. Wire up the BLoC in `lib/config/service_locator.dart`
4. Navigate from another screen

### Add Validation

The validation logic is in the BLoC and Repository:
- Repository validates in the repository implementation
- BLoC validates for real-time feedback (as user types)

### Change API Endpoint

Currently using mock data. To use real API:

1. Update `lib/core/constants/app_constants.dart` - set real `baseUrl`
2. Replace `MockAuthRemoteDataSourceImpl` with real implementation
3. Update `lib/config/service_locator.dart` to use real datasource

### Customize Colors

Edit `lib/core/theme/app_colors.dart`:
```dart
static const Color primary = Color(0xFF2563EB); // Change this
```

Then apply in theme components:
```dart
backgroundColor: AppColors.primary,
```

## 🐛 Debugging

### View Logs
All logs go to console with prefix `[INFO]`, `[ERROR]`, etc.

```dart
AppLogger.info('Login successful');
AppLogger.error('Login failed', error);
```

### Common Issues

**Issue:** "Type mismatch in repository"
- Solution: Ensure models extend entities correctly

**Issue:** "BLoC not responding"
- Solution: Check if BLoC is registered in `service_locator.dart`

**Issue:** "Navigation not working"
- Solution: Implement navigation logic in presentation layer

## 📚 Key Files to Know

| File | What it does |
|------|-------------|
| `main.dart` | Starts the app |
| `service_locator.dart` | Registers dependencies |
| `app_colors.dart` | Color definitions |
| `app_theme.dart` | UI theme |
| `login_bloc.dart` | Login logic |
| `login_screen.dart` | Login UI |
| `auth_repository_impl.dart` | Data operations |
| `auth_remote_datasource.dart` | Mock API calls |

## 🎨 Using the Design System

### Colors
```dart
backgroundColor: AppColors.primary,        // Blue #2563EB
foregroundColor: AppColors.white,
```

### Text Styles
```dart
Text('Title', style: AppTextStyles.headlineLarge)
Text('Body', style: AppTextStyles.bodyMedium)
```

### Spacing
```dart
SizedBox(height: AppConstants.defaultPadding),  // 16px
```

### Border Radius
```dart
BorderRadius.circular(AppConstants.defaultBorderRadius),  // 12px
```

## 🚢 Before Deployment

1. ✅ Update app version in `pubspec.yaml`
2. ✅ Replace mock datasource with real API
3. ✅ Add all required app permissions (AndroidManifest.xml, Info.plist)
4. ✅ Test on actual devices
5. ✅ Generate app signing keys
6. ✅ Build release APK/IPA

## 📖 Learning Resources

- **Clean Architecture:** See `PROJECT_STRUCTURE.md`
- **BLoC Pattern:** See `lib/features/auth/presentation/bloc/login_bloc.dart`
- **Error Handling:** See `lib/core/error/failures.dart`
- **Validation:** See `LoginBloc._isPhoneValid()` and `AuthRepositoryImpl.validatePassword()`

## 💡 Pro Tips

1. **Always use Either pattern** for results:
   ```dart
   Either<Failure, Success>
   ```

2. **Keep BLoCs focused** - one feature per BLoC

3. **Validate at multiple levels:**
   - UI level (real-time feedback)
   - Domain level (business rules)
   - Data level (before API call)

4. **Use constants** for magic strings/numbers:
   ```dart
   static const String _mockPhoneNumber = '+998901234567';
   ```

5. **Log important events** for debugging:
   ```dart
   AppLogger.info('Login attempt for: $phoneNumber');
   ```

## 🤝 Contributing

When adding features:
1. Follow the 3-layer architecture
2. Use SOLID principles
3. Write clean, self-documenting code
4. Add appropriate logging
5. Handle errors gracefully

## 📞 Support

For questions or issues:
1. Check `PROJECT_STRUCTURE.md` for architecture details
2. Review existing feature implementations (auth)
3. Check logs with `AppLogger`
4. Use Flutter DevTools for debugging

---

**Happy Coding!** 🎉

Next: Implement Dashboard feature following the same pattern as Auth.

