# Quick Reference Card

## 🚀 Project Setup (2 minutes)

```bash
# 1. Get dependencies
flutter pub get

# 2. Generate code
flutter pub run build_runner build --delete-conflicting-outputs

# 3. Run app
flutter run
```

## 🔐 Demo Credentials

```
Phone:    +998901234567
Password: 123456
```

## 📁 File Locations Cheat Sheet

| Component | Location |
|-----------|----------|
| Colors | `lib/core/theme/app_colors.dart` |
| Typography | `lib/core/theme/app_text_styles.dart` |
| Theme | `lib/core/theme/app_theme.dart` |
| Constants | `lib/core/constants/app_constants.dart` |
| Logger | `lib/core/utils/logger.dart` |
| Validators | `lib/core/utils/input_validator.dart` |
| Phone Formatter | `lib/core/utils/phone_number_formatter.dart` |
| Errors | `lib/core/error/failures.dart` |
| Login Screen | `lib/features/auth/presentation/pages/login_screen.dart` |
| Login BLoC | `lib/features/auth/presentation/bloc/login_bloc.dart` |
| Auth Repository | `lib/features/auth/data/repositories/auth_repository_impl.dart` |
| DI Setup | `lib/config/service_locator.dart` |

## 🎯 Common Tasks

### Log a Message
```dart
AppLogger.info('Message here');
AppLogger.error('Error message', error);
```

### Validate Input
```dart
InputValidator.isValidEmail(email);
InputValidator.isValidPhoneNumber(phone);
InputValidator.validatePassword(password);
```

### Format Phone Number
```dart
PhoneNumberFormatter.format(phoneNumber);           // +998 90 123 45 67
PhoneNumberFormatter.normalize(phoneNumber);       // 998901234567
PhoneNumberFormatter.isValid(phoneNumber);         // true/false
```

### Use Colors
```dart
backgroundColor: AppColors.primary,        // #2563EB
textColor: AppColors.white,
border: Border.all(color: AppColors.border),
```

### Use Text Styles
```dart
style: AppTextStyles.headlineLarge,
style: AppTextStyles.bodyMedium,
style: AppTextStyles.labelSmall,
```

### Create State in BLoC
```dart
emit(LoginLoading());
emit(LoginSuccess(response: response));
emit(LoginFailure(message: error.message, failure: failure));
```

## 🔄 Layer Pattern

```
Presentation (UI)
    ↓ add event
BLoC (State Management)
    ↓ calls
UseCase (Business Logic)
    ↓ calls
Repository (Data Operations)
    ↓ calls
DataSource (Mock/Real API)
```

## 📊 State Pattern

```dart
// Event - user action
class LoginSubmitted extends LoginEvent {}

// State - result
class LoginSuccess extends LoginState {
  final LoginResponseEntity response;
}

// BLoC - handles event and emits state
on<LoginSubmitted>((event, emit) async {
  emit(LoginLoading());
  final result = await loginUseCase(...);
  result.fold(
    (failure) => emit(LoginFailure(...)),
    (success) => emit(LoginSuccess(...)),
  );
});

// UI - listens to state
BlocListener<LoginBloc, LoginState>(
  listener: (context, state) {
    if (state is LoginSuccess) { /* success */ }
    if (state is LoginFailure) { /* error */ }
  },
)
```

## 🏗️ Add New Feature - Quick Steps

1. **Create Domain Layer**
   - `domain/entities/` - Define entity classes
   - `domain/repositories/` - Create abstract repository
   - `domain/usecases/` - Create usecase classes

2. **Create Data Layer**
   - `data/models/` - Models extending entities
   - `data/datasources/` - Create abstract + implementation
   - `data/repositories/` - Implement repository

3. **Create Presentation Layer**
   - `presentation/bloc/` - Create events, states, BLoC
   - `presentation/pages/` - Create screen
   - `presentation/widgets/` - Reusable components

4. **Register in DI**
   ```dart
   // In lib/config/service_locator.dart
   getIt.registerSingleton<YourRepository>(
     YourRepositoryImpl(...),
   );
   getIt.registerSingleton<YourBLoC>(
     YourBLoC(...),
   );
   ```

5. **Use in App**
   ```dart
   BlocProvider(
     create: (_) => getIt<YourBLoC>(),
     child: YourScreen(),
   )
   ```

## 🎨 Design Constants

```dart
// Colors
Color primary = Color(0xFF2563EB);      // Blue
Color secondary = Color(0xFF10B981);    // Green
Color error = Color(0xFFEF4444);        // Red

// Spacing
double padding = 16.0;                   // Default
double smallPadding = 8.0;              // Small
double borderRadius = 12.0;             // Default radius
double largeBorderRadius = 16.0;        // Large radius

// Typography
FontFamily = 'Poppins'
Weight: 400 (Regular), 500 (Medium), 600 (SemiBold), 700 (Bold)
```

## 🧪 Testing Pattern

```dart
test('LoginBloc emits [Loading, Success] when login succeeds', () async {
  when(mockLoginUseCase(...))
      .thenAnswer((_) async => Right(mockLoginResponse));
  
  final expected = [LoginLoading(), LoginSuccess(...)];
  
  expect(loginBloc.stream, emitsInOrder(expected));
  
  loginBloc.add(LoginSubmitted());
});
```

## 🐛 Debugging Tips

| Issue | Solution |
|-------|----------|
| "Unregistered" error | Register in `service_locator.dart` |
| "Type mismatch" | Ensure models extend entities correctly |
| "BLoC not emitting" | Check if event handler is registered |
| "Network error" | Check mock datasource implementation |
| "UI not updating" | Use `BlocBuilder` or `BlocListener` |

## 📝 Key File Locations

```
lib/
├── main.dart                          ← App entry point
├── config/
│   └── service_locator.dart          ← Dependency registration
├── core/
│   ├── error/
│   │   ├── exceptions.dart           ← Exception types
│   │   └── failures.dart             ← Failure types
│   ├── usecase/
│   │   └── usecase.dart              ← Base usecase
│   ├── network/
│   │   └── http_client.dart          ← HTTP client
│   ├── local_storage/
│   │   └── local_storage_service.dart ← Local storage
│   ├── theme/
│   │   ├── app_colors.dart           ← Colors
│   │   ├── app_text_styles.dart      ← Typography
│   │   └── app_theme.dart            ← Theme config
│   ├── constants/
│   │   └── app_constants.dart        ← Constants
│   └── utils/
│       ├── logger.dart               ← Logging
│       ├── phone_number_formatter.dart ← Phone utils
│       └── input_validator.dart      ← Validators
└── features/auth/
    ├── data/
    │   ├── datasources/
    │   │   └── auth_remote_datasource.dart
    │   ├── models/
    │   │   └── *.dart
    │   └── repositories/
    │       └── auth_repository_impl.dart
    ├── domain/
    │   ├── entities/
    │   │   └── auth_entities.dart
    │   ├── repositories/
    │   │   └── auth_repository.dart
    │   └── usecases/
    │       └── auth_usecases.dart
    └── presentation/
        ├── bloc/
        │   └── login_bloc.dart
        ├── pages/
        │   └── login_screen.dart
        └── widgets/
```

## 🚀 Useful Commands

```bash
# Get dependencies
flutter pub get

# Analyze code
flutter analyze

# Format code
flutter format .

# Generate code
flutter pub run build_runner build --delete-conflicting-outputs

# Clean build
flutter clean && flutter pub get

# Run tests
flutter test

# Build release
flutter build apk --release
flutter build ios --release
```

## 📖 Documentation Files Quick Links

| Document | Purpose |
|----------|---------|
| `README.md` | 📚 Main documentation |
| `QUICKSTART.md` | ⚡ Get running in 5 mins |
| `PROJECT_STRUCTURE.md` | 🏗️ Architecture deep dive |
| `HOW_TO_ADD_FEATURE.md` | ➕ Add new features |
| `IMPLEMENTATION_SUMMARY.md` | 📊 What's implemented |
| `COMPLETE_OVERVIEW.md` | 👁️ Full project overview |
| `COMPLETION_CHECKLIST.md` | ✅ What's done |

## 💡 Pro Tips

1. **Always use Either pattern** for async operations
   ```dart
   Future<Either<Failure, Success>> operation()
   ```

2. **Keep BLoCs focused** - one responsibility
3. **Validate at multiple levels** - UI, domain, data
4. **Use meaningful names** - code documents itself
5. **Log important operations** - helps debugging
6. **Handle all error cases** - be specific with failures
7. **Use constants** - no magic strings/numbers
8. **Keep UI simple** - move logic to BLoC
9. **Test early** - architecture supports testing
10. **Document complex logic** - add comments where needed

## 🎯 Current Status

```
✅ Foundation Complete
✅ Auth Feature Complete
✅ Documentation Complete
⏳ Testing Ready
⏳ Dashboard Ready
⏳ Additional Features Ready
🚀 Production Ready (90%)
```

## 📞 Need Help?

1. Check `README.md` for overview
2. Check `QUICKSTART.md` for setup
3. Check `HOW_TO_ADD_FEATURE.md` for patterns
4. Review existing code for examples
5. Use AppLogger for debugging
6. Check error messages - they're descriptive

---

**Bookmark this file for quick reference!** 📌

