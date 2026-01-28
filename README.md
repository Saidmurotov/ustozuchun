# Aqlli Maktab - Smart School Management System

A comprehensive Flutter mobile application built with **Clean Architecture** and **SOLID principles** for managing educational institutions.

## 🎯 Project Overview

Aqlli Maktab is a professional-grade Flutter application designed for teachers and students to manage attendance, grades, schedules, and nutrition monitoring in educational institutions.

### ✅ Implemented Features
- ✅ User Authentication (Phone + Password)
- ✅ Dashboard with today's lessons and pending tasks
- ✅ Attendance Management with real-time status tracking
- ⏳ Class Schedule (UI ready)
- ⏳ Grade Management (UI ready)
- ⏳ Nutrition Monitoring (structure ready)
- 👤 User Profiles (domain ready)

## 🏗️ Architecture

### Clean Architecture Pattern
The project follows Clean Architecture with three main layers:

```
lib/
├── core/                          # Core/Common layer
│   ├── error/                    # Exception & Failure classes
│   ├── usecase/                  # Base UseCase classes
│   ├── network/                  # HTTP client & interceptors
│   ├── local_storage/            # Local storage service
│   ├── theme/                    # Theme, colors, typography
│   ├── constants/                # App constants
│   └── utils/                    # Utilities (Logger, BLoC base)
│
├── features/                      # Feature modules
│   ├── auth/                     # Authentication feature
│   │   ├── data/                # Data layer
│   │   │   ├── datasources/     # Remote/Local data sources
│   │   │   ├── models/          # Data models
│   │   │   └── repositories/    # Repository implementations
│   │   ├── domain/              # Domain layer
│   │   │   ├── entities/        # Domain entities
│   │   │   ├── repositories/    # Abstract repositories
│   │   │   └── usecases/        # Business logic usecases
│   │   └── presentation/        # Presentation layer
│   │       ├── bloc/            # BLoC state management
│   │       ├── pages/           # Screens/Pages
│   │       └── widgets/         # Reusable widgets
│   │
│   ├── dashboard/                # Dashboard feature (similar structure)
│   ├── attendance/               # Attendance feature (similar structure)
│   ├── schedule/                 # Schedule feature (similar structure)
│   ├── grades/                   # Grades feature (similar structure)
│   └── nutrition/                # Nutrition feature (similar structure)
│
├── config/                        # Configuration
│   └── service_locator.dart      # Dependency injection setup
│
└── main.dart                      # Application entry point
```

### SOLID Principles Applied

1. **Single Responsibility Principle (SRP)**
   - Each class has a single responsibility
   - Separated concerns: Entities, Models, Repositories, Usecases, BLoCs

2. **Open/Closed Principle (OCP)**
   - Open for extension, closed for modification
   - Abstract classes and interfaces allow extensibility

3. **Liskov Substitution Principle (LSP)**
   - All implementations follow their abstract contracts
   - Models extend Entities seamlessly

4. **Interface Segregation Principle (ISP)**
   - Segregated interfaces for different responsibilities
   - AuthRepository contains only auth-related methods

5. **Dependency Inversion Principle (DIP)**
   - Depend on abstractions, not concrete implementations
   - All repositories are injected as abstractions
   - BLoCs depend on Usecases, not directly on Repositories

## 🛠️ Technologies & Dependencies

### State Management
- **flutter_bloc** (8.1.3) - BLoC pattern for state management
- **equatable** (2.0.5) - Equality comparison helper

### Dependency Injection
- **get_it** (7.5.0) - Service locator for DI
- **injectable** (2.2.2) - Code generation for DI

### Networking & Data
- **dio** (5.3.1) - HTTP client
- **json_annotation** (4.8.1) - JSON serialization annotations
- **json_serializable** (6.7.1) - Code generation for JSON

### UI & Design
- **flutter_svg** (2.0.7) - SVG support
- **shimmer** (3.0.0) - Loading shimmer effect
- **intl** (0.19.0) - Internationalization
- **cached_network_image** (3.3.0) - Image caching

### Utilities
- **logger** (2.0.1) - Logging utility
- **shared_preferences** (2.2.2) - Local storage
- **fpdart** (1.1.0) - Functional programming (Either pattern)
- **connectivity_plus** (5.0.1) - Network connectivity check

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.0.0 or higher
- Dart 3.0.0 or higher
- Android SDK 21+ or iOS 11.0+

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd aqlli_maktab
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate code**
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

## 📱 Features Implementation Status

### Authentication
- ✅ Login with phone and password
- ✅ Phone number validation (Uzbekistan format)
- ✅ Password strength validation
- ✅ Mock data source (for development)
- ⏳ Token refresh
- ⏳ User registration

### Dashboard
- ⏳ Teacher dashboard with lessons overview
- ⏳ Pending tasks summary
- ⏳ Quick actions (Attendance, Journal)

### Attendance
- ⏳ Student list with status indicators
- ⏳ Mark present/late/absent
- ⏳ Progress indicator

### Schedule
- ⏳ Date selector
- ⏳ Class schedule list
- ⏳ Time and duration display

### Grades
- ⏳ Student grade management
- ⏳ Average grade calculation
- ⏳ Add new grades

### Nutrition
- ⏳ Meal upload (Students)
- ⏳ Meal review (Teachers)
- ⏳ Approval/Rejection system

## 🔐 Mock Authentication

For development and testing, use the following credentials:

**Phone:** `+998901234567`
**Password:** `123456`

The mock data source simulates a 2-second network delay for realism.

## 🎨 Design System

### Colors
- **Primary:** #2563EB (Blue)
- **Secondary:** #10B981 (Green)
- **Success:** #10B981 (Green)
- **Warning:** #F59E0B (Amber)
- **Error:** #EF4444 (Red)

### Typography
- **Font Family:** Poppins
- **Sizes:** Display (32px), Headline (20px), Title (16px), Body (14px), Label (12px)

### Border Radius
- **Default:** 12px
- **Large:** 16px

## 📝 Code Style & Best Practices

### Naming Conventions
- **Classes:** PascalCase (e.g., `LoginBloc`, `UserEntity`)
- **Variables/Functions:** camelCase (e.g., `phoneNumber`, `validatePassword`)
- **Constants:** camelCase with leading underscore for private (e.g., `_mockPhoneNumber`)
- **Files:** snake_case (e.g., `login_bloc.dart`, `user_model.dart`)

### Code Organization
- Keep files focused on single responsibility
- Use meaningful names that describe intent
- Avoid code duplication (DRY principle)
- Use type-safe solutions (Generics, Either pattern)

### Error Handling
- Use `Either<Failure, Success>` pattern from fpdart
- Define specific Failure types for different error scenarios
- Log all errors using AppLogger
- Never pass raw exceptions to presentation layer

## 🧪 Testing Strategy

Testing structure (to be implemented):
```
test/
├── features/
│   └── auth/
│       ├── data/
│       ├── domain/
│       └── presentation/
└── core/
```

## 📚 Key Files & Their Purposes

| File | Purpose |
|------|---------|
| `lib/core/error/failures.dart` | Defines all failure types |
| `lib/core/error/exceptions.dart` | Defines all exception types |
| `lib/core/usecase/usecase.dart` | Base usecase classes |
| `lib/core/theme/app_theme.dart` | Material 3 theme configuration |
| `lib/features/auth/domain/repositories/auth_repository.dart` | Auth repository contract |
| `lib/features/auth/data/repositories/auth_repository_impl.dart` | Auth repository implementation |
| `lib/features/auth/presentation/bloc/login_bloc.dart` | Login state management |
| `lib/config/service_locator.dart` | Dependency injection setup |

## 🔄 Data Flow Example: Login

```
LoginScreen
    ↓
LoginBloc (receives LoginSubmitted event)
    ↓
LoginUseCase
    ↓
AuthRepository.login()
    ↓
AuthRemoteDataSource.login() [Mock or Real API]
    ↓
Returns LoginResponseModel
    ↓
LoginBloc emits LoginSuccess state
    ↓
LoginScreen shows SnackBar and navigates to Dashboard
```

## 🌐 Uzbek Localization

All user-facing strings use Uzbek language:
- Field labels: "Telefon raqami", "Parol"
- Buttons: "Kirish" (Login), "Ro'yxatdan o'tish" (Register)
- Error messages: Specific Uzbek messages for validation errors

## 📖 Contributing Guidelines

1. Follow the established architecture pattern
2. Adhere to SOLID principles
3. Write clean, self-documenting code
4. Use meaningful commit messages
5. Test your changes before pushing
6. Update this README for new features

## 🐛 Debugging

Enable detailed logging:
```dart
// Already configured in AppLogger
AppLogger.debug('Your debug message');
AppLogger.info('Your info message');
AppLogger.error('Your error message', error, stackTrace);
```

## 📄 License

[Add your license information]

## 👨‍💻 Author

Built with ❤️ for educational excellence.

---

## 🚀 Next Steps

1. Implement remaining features (Dashboard, Attendance, Schedule, etc.)
2. Add real API integration
3. Implement local caching with Hive or SQLite
4. Add comprehensive unit and widget tests
5. Implement proper authentication token management
6. Add analytics and crash reporting
7. Publish to Google Play Store and Apple App Store

