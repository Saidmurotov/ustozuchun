# Project Structure Documentation

## Overview

Aqlli Maktab follows **Clean Architecture** with a modular, feature-based structure. Each feature is completely independent and can be developed, tested, and deployed separately.

## Directory Structure

```
aqlli_maktab/
├── lib/
│   ├── core/                              # Core/Common layer - Shared across all features
│   │   ├── error/
│   │   │   ├── exceptions.dart           # Application exception definitions
│   │   │   └── failures.dart             # Failure types for error handling
│   │   │
│   │   ├── usecase/
│   │   │   └── usecase.dart              # Base UseCase classes
│   │   │
│   │   ├── network/
│   │   │   └── http_client.dart          # Dio HTTP client with interceptors
│   │   │
│   │   ├── local_storage/
│   │   │   └── local_storage_service.dart # SharedPreferences wrapper
│   │   │
│   │   ├── theme/
│   │   │   ├── app_colors.dart           # Color palette (Material 3)
│   │   │   ├── app_text_styles.dart      # Typography system
│   │   │   └── app_theme.dart            # ThemeData configuration
│   │   │
│   │   ├── constants/
│   │   │   └── app_constants.dart        # Application-wide constants
│   │   │
│   │   └── utils/
│   │       ├── bloc_base.dart            # Base BLoC event/state classes
│   │       ├── logger.dart               # Logging utility
│   │       └── phone_number_formatter.dart # Phone number utilities
│   │
│   ├── features/                         # Feature modules
│   │   │
│   │   ├── auth/                         # Authentication Feature
│   │   │   ├── data/
│   │   │   │   ├── datasources/
│   │   │   │   │   └── auth_remote_datasource.dart
│   │   │   │   │       ├── AuthRemoteDataSource (abstract)
│   │   │   │   │       └── MockAuthRemoteDataSourceImpl
│   │   │   │   │
│   │   │   │   ├── models/
│   │   │   │   │   ├── user_model.dart       # UserEntity model
│   │   │   │   │   └── auth_response_model.dart # Response models
│   │   │   │   │
│   │   │   │   └── repositories/
│   │   │   │       └── auth_repository_impl.dart # AuthRepository implementation
│   │   │   │
│   │   │   ├── domain/
│   │   │   │   ├── entities/
│   │   │   │   │   └── auth_entities.dart   # UserEntity, AuthTokenEntity, etc.
│   │   │   │   │
│   │   │   │   ├── repositories/
│   │   │   │   │   └── auth_repository.dart # Abstract AuthRepository
│   │   │   │   │
│   │   │   │   └── usecases/
│   │   │   │       └── auth_usecases.dart   # LoginUseCase, LogoutUseCase, etc.
│   │   │   │
│   │   │   └── presentation/
│   │   │       ├── bloc/
│   │   │       │   └── login_bloc.dart      # LoginBloc, Events, States
│   │   │       │
│   │   │       ├── pages/
│   │   │       │   └── login_screen.dart    # Login UI screen
│   │   │       │
│   │   │       └── widgets/
│   │   │           └── (reusable widgets)
│   │   │
│   │   ├── dashboard/                    # Dashboard Feature (same structure as auth)
│   │   │   ├── data/
│   │   │   ├── domain/
│   │   │   └── presentation/
│   │   │
│   │   ├── attendance/                   # Attendance Feature (same structure)
│   │   │   ├── data/
│   │   │   ├── domain/
│   │   │   └── presentation/
│   │   │
│   │   ├── schedule/                     # Schedule Feature (same structure)
│   │   │   ├── data/
│   │   │   ├── domain/
│   │   │   └── presentation/
│   │   │
│   │   ├── grades/                       # Grades Feature (same structure)
│   │   │   ├── data/
│   │   │   ├── domain/
│   │   │   └── presentation/
│   │   │
│   │   └── nutrition/                    # Nutrition Feature (same structure)
│   │       ├── data/
│   │       ├── domain/
│   │       └── presentation/
│   │
│   ├── config/
│   │   └── service_locator.dart          # GetIt dependency injection setup
│   │
│   └── main.dart                         # App entry point
│
├── test/                                 # Unit and widget tests
│
├── android/                              # Android native code
├── ios/                                  # iOS native code
├── web/                                  # Web platform code
│
├── pubspec.yaml                          # Flutter dependencies
├── pubspec.lock                          # Locked dependency versions
├── analysis_options.yaml                 # Dart analyzer rules
├── README.md                             # Project documentation
├── .gitignore                           # Git ignore rules
└── PROJECT_STRUCTURE.md                 # This file
```

## Feature Structure Details

Each feature (auth, dashboard, attendance, etc.) follows the same 3-layer structure:

### 1. Data Layer (`data/`)

**Responsibility:** Handle data operations (network calls, caching, local storage)

#### `datasources/`
- **Interface:** Abstract datasource defining contracts
- **Implementation:** Concrete implementations (Mock, Real API, Local)
- **Example:** `AuthRemoteDataSource` (abstract) + `MockAuthRemoteDataSourceImpl`

#### `models/`
- Extend corresponding entities from domain layer
- Implement JSON serialization (to/from JSON)
- Use `copyWith()` for immutable updates
- Example: `UserModel extends UserEntity`

#### `repositories/`
- Implement abstract repositories from domain layer
- Handle error mapping (exceptions → failures)
- Orchestrate datasources
- Example: `AuthRepositoryImpl implements AuthRepository`

### 2. Domain Layer (`domain/`)

**Responsibility:** Define business logic, entities, and contracts

#### `entities/`
- Pure data models representing core business objects
- No dependencies on other layers
- Immutable (extends Equatable)
- Example: `UserEntity`, `AuthTokenEntity`

#### `repositories/`
- Abstract interfaces defining contracts
- NO implementation details
- Depend on domain entities only
- Example: `abstract class AuthRepository`

#### `usecases/`
- Encapsulate single business operations
- Implement `UseCase<ReturnType, Params>` or `UseCaseNoParams<ReturnType>`
- Return `Either<Failure, Success>` for error handling
- Example: `LoginUseCase`, `LogoutUseCase`

### 3. Presentation Layer (`presentation/`)

**Responsibility:** UI and user interaction

#### `bloc/`
- State management using BLoC pattern
- Separate events and states
- Handle business logic orchestration
- Format data for UI
- Example: `LoginBloc`, `LoginEvent`, `LoginState`

#### `pages/`
- Full screen widgets (routes)
- Typically contain a scaffold
- Listen to BLoC and update UI
- Example: `LoginScreen`

#### `widgets/`
- Reusable UI components
- Can be used across multiple pages
- Keep them simple and focused
- Example: `CustomButton`, `PhoneInputField`

## Data Flow Pattern

### Example: User Login

```
1. User Interface (LoginScreen)
   └─> User enters phone and password
       └─> Triggers LoginBloc.add(LoginSubmitted)

2. BLoC Layer (LoginBloc)
   └─> Receives LoginSubmitted event
       └─> Calls loginUseCase(params)
           └─> BLoC emits LoginLoading state

3. Use Case Layer (LoginUseCase)
   └─> Receives params
       └─> Calls repository.login()

4. Repository Layer (AuthRepositoryImpl)
   └─> Calls datasource.login()
       └─> Handles errors (Exception → Failure)
           └─> Returns Either<Failure, LoginResponseEntity>

5. Data Source Layer (MockAuthRemoteDataSourceImpl)
   └─> Simulates network call
       └─> Returns LoginResponseModel or throws exception

6. Back to Repository
   └─> Converts Model to Entity (if needed)
       └─> Returns Either<Failure, LoginResponseEntity>

7. Back to Use Case
   └─> Returns Either to BLoC

8. Back to BLoC
   └─> Folds Either:
       ├─> Left (Failure): emits LoginFailure state
       └─> Right (Success): emits LoginSuccess state

9. Back to UI (LoginScreen)
   └─> Listens to state changes
       ├─> LoginLoading: shows spinner
       ├─> LoginSuccess: navigates to dashboard
       └─> LoginFailure: shows error SnackBar
```

## Dependency Injection Pattern

All dependencies are registered in `config/service_locator.dart`:

```dart
// Register datasources
getIt.registerSingleton<AuthRemoteDataSource>(
  MockAuthRemoteDataSourceImpl(),
);

// Register repositories
getIt.registerSingleton<AuthRepository>(
  AuthRepositoryImpl(remoteDataSource: getIt()),
);

// Register usecases
getIt.registerSingleton<LoginUseCase>(
  LoginUseCase(getIt<AuthRepository>()),
);

// Register BLoCs
getIt.registerSingleton<LoginBloc>(
  LoginBloc(loginUseCase: getIt<LoginUseCase>()),
);
```

## Error Handling Strategy

### Exception Types (Data Layer)
```dart
- NetworkException      // Network issues
- ServerException       // Server errors
- CacheException        // Cache issues
- LocalStorageException // Storage issues
- ValidationException   // Input validation
```

### Failure Types (Domain/Presentation Layer)
```dart
- NetworkFailure        // Network issues
- ServerFailure         // Server errors
- ValidationFailure     // Input validation
- UnauthorizedFailure   // Authentication issues
- NotFoundFailure       // Resource not found
- GenericFailure        // Unknown errors
```

### Pattern: Either<Failure, Success>
```dart
Future<Either<Failure, LoginResponseEntity>> login() async {
  try {
    final response = await remoteDataSource.login();
    return Right(response);  // Success
  } on ServerException catch (e) {
    return Left(ServerFailure(message: e.message));  // Failure
  }
}
```

## State Management Pattern

### Events (User Actions)
```dart
class LoginSubmitted extends LoginEvent {
  const LoginSubmitted();
}

class PhoneNumberChanged extends LoginEvent {
  final String phoneNumber;
  const PhoneNumberChanged(this.phoneNumber);
}
```

### States (UI States)
```dart
class LoginLoading extends LoginState {}
class LoginSuccess extends LoginState {
  final LoginResponseEntity response;
}
class LoginFailure extends LoginState {
  final String message;
}
```

### BLoC Event Handlers
```dart
on<LoginSubmitted>((event, emit) async {
  emit(LoginLoading());
  final result = await loginUseCase(...);
  result.fold(
    (failure) => emit(LoginFailure(message: failure.message)),
    (success) => emit(LoginSuccess(response: success)),
  );
});
```

## Naming Conventions

### Files
- `snake_case.dart`
- Feature folders: `feature_name/`
- Example: `login_bloc.dart`, `auth_repository.dart`

### Classes
- `PascalCase`
- Abstract: `AuthRepository`, `UserDataSource`
- Implementation: `AuthRepositoryImpl`, `MockAuthRemoteDataSourceImpl`
- Example: `LoginBloc`, `UserEntity`, `ServerFailure`

### Variables & Functions
- `camelCase`
- Private: `_privateVariable`
- Constants: `camelCase` (even private constants)
- Example: `phoneNumber`, `validatePassword()`, `_mockPhoneNumber`

### BLoC Components
- Events: `<Action>Event` (e.g., `LoginSubmitted`)
- States: `<Feature><State>` (e.g., `LoginSuccess`, `LoginLoading`)
- BLoCs: `<Feature>Bloc` (e.g., `LoginBloc`)

## Testing Structure (Recommended)

```
test/
├── features/
│   └── auth/
│       ├── data/
│       │   ├── datasources/
│       │   │   └── auth_remote_datasource_test.dart
│       │   ├── models/
│       │   │   └── user_model_test.dart
│       │   └── repositories/
│       │       └── auth_repository_impl_test.dart
│       ├── domain/
│       │   └── usecases/
│       │       └── login_usecase_test.dart
│       └── presentation/
│           └── bloc/
│               └── login_bloc_test.dart
│
└── core/
    └── utils/
        └── phone_number_formatter_test.dart
```

## Best Practices

1. **Single Responsibility:** Each class has one reason to change
2. **Immutability:** Use const constructors and final fields
3. **Type Safety:** Avoid dynamic types, use generics
4. **Error Handling:** Always handle both success and failure cases
5. **Logging:** Log important operations for debugging
6. **Comments:** Document why, not what (code is self-documenting)
7. **DRY:** Don't repeat yourself - extract reusable components
8. **SOLID:** Follow SOLID principles in all layers

## Adding a New Feature

1. Create feature folder: `lib/features/feature_name/`
2. Create three layers: `data/`, `domain/`, `presentation/`
3. Start with domain (entities, abstract repository, usecases)
4. Implement data layer (models, datasources, repositories)
5. Create presentation layer (events, states, BLoCs, screens)
6. Register dependencies in `service_locator.dart`
7. Export public APIs from feature's `pubspec.yaml`

## Key Files Reference

| File | Purpose |
|------|---------|
| `lib/main.dart` | App entry point |
| `lib/config/service_locator.dart` | Dependency injection setup |
| `lib/core/error/failures.dart` | All failure types |
| `lib/core/theme/app_theme.dart` | UI theme configuration |
| `lib/features/auth/domain/repositories/auth_repository.dart` | Auth contract |
| `pubspec.yaml` | Dependencies and configuration |

