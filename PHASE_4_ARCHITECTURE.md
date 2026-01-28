# Phase 4 Architecture Documentation - Nutrition Module

## Table of Contents

1. [Architecture Overview](#architecture-overview)
2. [Domain Layer](#domain-layer)
3. [Data Layer](#data-layer)
4. [Presentation Layer](#presentation-layer)
5. [Dependency Injection](#dependency-injection)
6. [State Management](#state-management)
7. [Data Flow](#data-flow)
8. [Design Patterns](#design-patterns)
9. [Error Handling](#error-handling)
10. [Integration Points](#integration-points)

---

## Architecture Overview

The Nutrition Module follows **Clean Architecture** with clear separation of concerns across three layers:

```
┌─────────────────────────────────────────┐
│      PRESENTATION LAYER                 │
│  (UI, BLoC, Screens, Widgets)           │
└─────────────────────────────────────────┘
              ↕
┌─────────────────────────────────────────┐
│      DOMAIN LAYER                       │
│  (Entities, Repositories, UseCases)     │
└─────────────────────────────────────────┘
              ↕
┌─────────────────────────────────────────┐
│      DATA LAYER                         │
│  (Models, DataSources, Implementations) │
└─────────────────────────────────────────┘
```

### Key Principles

1. **Separation of Concerns:** Each layer has distinct responsibilities
2. **Dependency Inversion:** High-level modules don't depend on low-level modules
3. **Abstraction:** Dependencies are abstract (interfaces, not implementations)
4. **Testability:** Each layer can be tested independently
5. **Maintainability:** Changes in one layer don't affect others

---

## Domain Layer

The Domain Layer contains business logic and rules, independent of any framework.

### Structure

```
lib/features/nutrition/domain/
├── entities/
│   └── nutrition_entities.dart
├── repositories/
│   └── nutrition_repository.dart
└── usecases/
    └── nutrition_usecases.dart
```

### Core Components

#### 1. Entities (nutrition_entities.dart)

**Purpose:** Represent core business objects

**MealSubmissionEntity**
```dart
class MealSubmissionEntity extends Equatable {
  final String id;                    // Unique identifier
  final String studentId;             // Student who submitted
  final String studentName;           // Display name
  final MealType mealType;            // Type of meal
  final DateTime timestamp;           // When submitted
  final String imageUrl;              // Image reference
  final MealStatus status;            // Current status
  final String? comment;              // Optional comment
  final String? rejectionReason;      // Reason if rejected

  // copyWith() for immutable updates
  // Equatable for value comparison
}
```

**Why Equatable?**
- Used by BLoC for state comparison
- Prevents unnecessary rebuilds in UI
- Allows `==` comparison without overriding

**MealType Enum**
```dart
enum MealType {
  nonushta,      // Breakfast
  tushlik,       // Lunch
  kechkiOvqat    // Dinner (evening meal)
}

extension MealTypeExtension on MealType {
  String get displayName {
    // Returns Uzbek label for UI
  }
}
```

**MealStatus Enum**
```dart
enum MealStatus {
  pending,       // Awaiting review
  approved,      // Accepted by teacher
  rejected       // Returned for resubmission
}

extension MealStatusExtension on MealStatus {
  String get displayName {
    // Returns Uzbek label for UI
  }
}
```

#### 2. Repository Interface (nutrition_repository.dart)

**Purpose:** Define contract for data access

```dart
abstract class NutritionRepository {
  // Student uploads meal with image and comment
  Future<Either<Failure, MealSubmissionEntity>> uploadMeal(
    String studentId,
    String studentName,
    MealType mealType,
    String imagePath,
    String? comment,
  );

  // Student retrieves their meal history
  Future<Either<Failure, List<MealSubmissionEntity>>> getMealHistory(
    String studentId,
  );

  // Teacher gets pending meals for review
  Future<Either<Failure, List<MealSubmissionEntity>>> getPendingSubmissions();

  // Teacher approves or rejects a meal
  Future<Either<Failure, MealSubmissionEntity>> reviewMeal(
    String mealId,
    bool approve,
    String? rejectionReason,
  );
}
```

**Key Design Decisions:**

1. **Either<Failure, T>:** Represents success (Right) or failure (Left)
   - Type-safe error handling
   - Functional programming approach
   - Forces error consideration at call site

2. **Abstract class:** Repository is abstraction
   - Implementations in data layer
   - Can have multiple implementations (test, prod, mock)
   - Easy to inject dependencies

#### 3. UseCases (nutrition_usecases.dart)

**Purpose:** Encapsulate business logic for specific operations

**UploadMealUseCase**
```dart
class UploadMealUseCase implements UseCase<MealSubmissionEntity, UploadMealParams> {
  final NutritionRepository repository;

  Future<Either<Failure, MealSubmissionEntity>> call(UploadMealParams params) {
    return repository.uploadMeal(
      params.studentId,
      params.studentName,
      params.mealType,
      params.imagePath,
      params.comment,
    );
  }
}

class UploadMealParams extends Equatable {
  final String studentId;
  final String studentName;
  final MealType mealType;
  final String imagePath;
  final String? comment;
}
```

**Why Separate UseCases?**

1. **Single Responsibility:** Each usecase handles one operation
2. **Reusability:** Same usecase called from multiple places
3. **Testability:** Mock repository for unit testing
4. **Clear Intent:** `UploadMealUseCase` name is descriptive

**Four UseCases Implemented:**

| UseCase | Caller | Returns |
|---------|--------|---------|
| UploadMealUseCase | Student upload | MealSubmissionEntity |
| GetMealHistoryUseCase | Student history | List<MealSubmissionEntity> |
| GetPendingSubmissionsUseCase | Teacher monitor | List<MealSubmissionEntity> |
| ReviewMealUseCase | Teacher approve/reject | MealSubmissionEntity |

---

## Data Layer

The Data Layer implements data access and transformation logic.

### Structure

```
lib/features/nutrition/data/
├── datasources/
│   └── nutrition_remote_datasource.dart
├── models/
│   └── meal_submission_model.dart
└── repositories/
    └── nutrition_repository_impl.dart
```

### Core Components

#### 1. Models (meal_submission_model.dart)

**Purpose:** Transform data between formats

```dart
class MealSubmissionModel extends MealSubmissionEntity {
  MealSubmissionModel({
    required String id,
    required String studentId,
    required String studentName,
    required MealType mealType,
    required DateTime timestamp,
    required String imageUrl,
    required MealStatus status,
    String? comment,
    String? rejectionReason,
  }) : super(
    id: id,
    studentId: studentId,
    studentName: studentName,
    mealType: mealType,
    timestamp: timestamp,
    imageUrl: imageUrl,
    status: status,
    comment: comment,
    rejectionReason: rejectionReason,
  );

  // JSON serialization for API communication
  factory MealSubmissionModel.fromJson(Map<String, dynamic> json) {
    return MealSubmissionModel(
      id: json['id'],
      // ... other fields
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    // ... other fields
  };

  // Immutable copy for updates
  MealSubmissionModel copyWith({...});
}
```

**Why Models Different from Entities?**

- **Entities:** Pure business objects, framework-agnostic
- **Models:** Add serialization logic (fromJson, toJson)
- **Extends Entity:** Inherits properties for repository return type
- **Single Responsibility:** Data mapping in data layer only

#### 2. DataSource Interface (nutrition_remote_datasource.dart)

**Purpose:** Define contract for data access (remote API)

```dart
abstract class NutritionRemoteDataSource {
  Future<MealSubmissionModel> uploadMeal(...);
  Future<List<MealSubmissionModel>> getMealHistory(String studentId);
  Future<List<MealSubmissionModel>> getPendingSubmissions();
  Future<MealSubmissionModel> reviewMeal(...);
}
```

#### 3. Mock Implementation (nutrition_remote_datasource.dart)

**Purpose:** Simulate API with hardcoded data

```dart
class MockNutritionRemoteDataSourceImpl implements NutritionRemoteDataSource {
  // Static list for persistence across app lifecycle
  static final List<MealSubmissionModel> _meals = [
    // 10 hardcoded meal submissions
  ];

  @override
  Future<MealSubmissionModel> uploadMeal(...) async {
    // Simulate 2-second network delay
    await Future.delayed(Duration(seconds: 2));
    
    // Create new meal
    final meal = MealSubmissionModel(...);
    
    // Add to static list (persistence)
    _meals.add(meal);
    
    // Log operation
    AppLogger.debug('Meal uploaded: ${meal.id}');
    
    return meal;
  }

  @override
  Future<List<MealSubmissionModel>> getPendingSubmissions() async {
    // Simulate 1-second network delay
    await Future.delayed(Duration(seconds: 1));
    
    // Filter pending meals
    final pending = _meals.where(
      (meal) => meal.status == MealStatus.pending
    ).toList();
    
    // Sort by timestamp (newest first)
    pending.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    
    return pending;
  }
}
```

**Key Decisions:**

1. **Static List:** Persists across operations in same session
2. **Simulated Delays:** 2 sec upload, 1 sec retrieval
3. **Sorting:** Most recent first for better UX
4. **Filtering:** Only pending for teacher view
5. **Logging:** Track operations for debugging

#### 4. Repository Implementation (nutrition_repository_impl.dart)

**Purpose:** Implement repository interface with error handling

```dart
class NutritionRepositoryImpl implements NutritionRepository {
  final NutritionRemoteDataSource remoteDataSource;

  NutritionRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, MealSubmissionEntity>> uploadMeal(...) async {
    try {
      // Call datasource
      final meal = await remoteDataSource.uploadMeal(...);
      
      // Log success
      AppLogger.info('Meal uploaded successfully');
      
      // Return wrapped in Right (success)
      return Right(meal);
    } catch (e) {
      // Map exception to Failure
      AppLogger.error('Upload failed: $e');
      return Left(ServerFailure('Upload failed'));
    }
  }
}
```

**Error Handling Pattern:**

```
DataSource Error → Catch → Log → Map to Failure → Return Left(Failure)
```

**Why Repository Implementation?**

1. **Error Handling:** Converts exceptions to Failure objects
2. **Logging:** Centralizes operation logging
3. **Abstraction:** Hides datasource implementation from domain
4. **Testability:** Can inject different datasources

---

## Presentation Layer

The Presentation Layer handles UI and user interaction.

### Structure

```
lib/features/nutrition/presentation/
├── bloc/
│   ├── nutrition_bloc.dart
│   ├── nutrition_event.dart
│   └── nutrition_state.dart
├── pages/
│   ├── meal_upload_screen.dart
│   ├── meal_history_screen.dart
│   ├── food_monitoring_screen.dart
│   └── nutrition_shell.dart
└── widgets/
    └── role_switcher.dart
```

### State Management: BLoC Pattern

#### Why BLoC?

1. **Separation:** Business logic separate from UI
2. **Testability:** Pure functions (no UI dependencies)
3. **Reusability:** Same BLoC for multiple screens
4. **Stream-based:** Efficient UI updates via streams
5. **State Management:** Clear state transitions

#### BLoC Architecture

```
User Input → Event → BLoC → State → UI Rebuild
```

#### Event Structure (nutrition_event.dart)

```dart
abstract class NutritionEvent extends Equatable {}

class UploadMealEvent extends NutritionEvent {
  final String studentId;
  final String studentName;
  final MealType mealType;
  final String imagePath;
  final String? comment;

  const UploadMealEvent({...});

  @override
  List<Object?> get props => [studentId, mealType, imagePath, comment];
}

// Similar for other events:
// - FetchMealHistoryEvent
// - FetchPendingSubmissionsEvent
// - ReviewMealEvent
```

**Equatable for Events:**
- Compares events for equality
- BLoC skips processing identical events
- Prevents redundant operations

#### State Structure (nutrition_state.dart)

```dart
abstract class NutritionState extends Equatable {}

class NutritionInitial extends NutritionState {
  @override
  List<Object?> get props => [];
}

class NutritionLoading extends NutritionState {
  @override
  List<Object?> get props => [];
}

class MealHistoryLoadedState extends NutritionState {
  final List<MealSubmissionEntity> meals;

  const MealHistoryLoadedState(this.meals);

  @override
  List<Object?> get props => [meals];
}

class NutritionFailure extends NutritionState {
  final String message;

  const NutritionFailure(this.message);

  @override
  List<Object?> get props => [message];
}
```

**State Transitions:**

```
NutritionInitial
    ↓
UploadMealEvent → NutritionLoading → MealUploadedState
    ↓
FetchMealHistoryEvent → NutritionLoading → MealHistoryLoadedState
    ↓
ReviewMealEvent → NutritionLoading → PendingSubmissionsLoadedState (auto-refresh)
```

#### BLoC Implementation (nutrition_bloc.dart)

```dart
class NutritionBloc extends Bloc<NutritionEvent, NutritionState> {
  final UploadMealUseCase uploadMealUseCase;
  final GetMealHistoryUseCase getMealHistoryUseCase;
  final GetPendingSubmissionsUseCase getPendingSubmissionsUseCase;
  final ReviewMealUseCase reviewMealUseCase;

  NutritionBloc({
    required this.uploadMealUseCase,
    required this.getMealHistoryUseCase,
    required this.getPendingSubmissionsUseCase,
    required this.reviewMealUseCase,
  }) : super(NutritionInitial()) {
    // Register event handlers
    on<UploadMealEvent>(_onUploadMeal);
    on<FetchMealHistoryEvent>(_onFetchMealHistory);
    on<FetchPendingSubmissionsEvent>(_onFetchPendingSubmissions);
    on<ReviewMealEvent>(_onReviewMeal);
  }

  Future<void> _onUploadMeal(
    UploadMealEvent event,
    Emitter<NutritionState> emit,
  ) async {
    emit(NutritionLoading());

    final result = await uploadMealUseCase(UploadMealParams(...));

    result.fold(
      (failure) {
        // Left: Error
        AppLogger.error('Upload failed');
        emit(NutritionFailure('Upload failed'));
      },
      (meal) {
        // Right: Success
        AppLogger.info('Meal uploaded');
        emit(MealUploadedState(meal));
      },
    );
  }

  Future<void> _onReviewMeal(
    ReviewMealEvent event,
    Emitter<NutritionState> emit,
  ) async {
    // After review, auto-fetch pending
    add(FetchPendingSubmissionsEvent());
  }
}
```

**Key Patterns:**

1. **fold():** Pattern matching on Either
   - Left = error case
   - Right = success case
2. **emit():** Emit new state
3. **on<Event>():** Register handler
4. **Auto-refresh:** Review triggers fetch pending

### Screens

#### MealUploadScreen

**Responsibilities:**
- Form UI (camera, gallery, dropdown, comment, button)
- Form validation (meal type required)
- BLoC event dispatch
- State handling (loading, error, success)
- Form reset after success

**State Flow:**
```
Build → User fills form → Submit → BLoC event → Loading state → 
  Upload completes → Success state → Form reset
```

#### MealHistoryScreen

**Responsibilities:**
- Load history on init
- Display meal cards
- Show status badges with color coding
- Display comments and rejection reasons
- Pull-to-refresh

**State Flow:**
```
Init → FetchMealHistoryEvent → Loading → MealHistoryLoadedState → 
  Build list of cards
```

#### FoodMonitoringScreen

**Responsibilities:**
- Load pending meals on init
- Display pending meal cards
- Show approval/rejection buttons
- Handle approval dialog
- Handle rejection dialog with reason
- Auto-refresh after action

**State Flow:**
```
Init → FetchPendingSubmissionsEvent → Loading → 
  PendingSubmissionsLoadedState → Build list → 
  User clicks Tasdiqlash → ReviewMealEvent → Loading → 
  PendingSubmissionsLoadedState (auto-refresh)
```

#### NutritionShell

**Responsibilities:**
- Manage role state (_isTeacher)
- Switch between student and teacher views
- Provide different UIs for each role
- Handle role toggle button
- Provide BLoC to both views

**Layout:**

```
NutritionShell
├── Student View
│   ├── BottomNavigationBar (Yuklash, Tarix)
│   ├── IndexedStack (preserves tab state)
│   │   ├── MealUploadScreen
│   │   └── MealHistoryScreen
│   └── AppBar with swap button
│
└── Teacher View
    ├── FoodMonitoringScreen
    └── AppBar with swap button
```

---

## Dependency Injection

### DI Container Setup (service_locator.dart)

```dart
final getIt = GetIt.instance;

void setupServiceLocator() {
  // Data Sources
  getIt.registerSingleton<NutritionRemoteDataSource>(
    MockNutritionRemoteDataSourceImpl(),
  );

  // Repositories
  getIt.registerSingleton<NutritionRepository>(
    NutritionRepositoryImpl(
      remoteDataSource: getIt<NutritionRemoteDataSource>(),
    ),
  );

  // UseCases
  getIt.registerSingleton<UploadMealUseCase>(
    UploadMealUseCase(getIt<NutritionRepository>()),
  );
  // ... other usecases

  // BLoC
  getIt.registerSingleton<NutritionBloc>(
    NutritionBloc(
      uploadMealUseCase: getIt<UploadMealUseCase>(),
      getMealHistoryUseCase: getIt<GetMealHistoryUseCase>(),
      getPendingSubmissionsUseCase: getIt<GetPendingSubmissionsUseCase>(),
      reviewMealUseCase: getIt<ReviewMealUseCase>(),
    ),
  );
}
```

### Why Singleton?

- Single instance shared across app
- Maintains state (meals in static list)
- Efficient resource usage
- Consistent data

### DI Chain

```
GetIt
  ├── NutritionRemoteDataSource (MockImpl)
  │   └── stored in static list
  ├── NutritionRepository (Impl)
  │   └── depends on → DataSource
  ├── UploadMealUseCase
  │   └── depends on → Repository
  ├── GetMealHistoryUseCase
  │   └── depends on → Repository
  ├── GetPendingSubmissionsUseCase
  │   └── depends on → Repository
  ├── ReviewMealUseCase
  │   └── depends on → Repository
  └── NutritionBloc
      └── depends on → All 4 UseCases
```

---

## State Management

### BLoC Event-State Flow

#### Upload Flow

```
User taps "Davom etish" button
    ↓
UploadMealEvent emitted
    ↓
_onUploadMeal handler called
    ↓
emit(NutritionLoading)
    ↓
uploadMealUseCase called
    ↓
[Success] → emit(MealUploadedState(meal))
          → BlocListener shows snackbar
          → User sees feedback
          → 1-2 seconds later form resets
          
[Error] → emit(NutritionFailure(message))
       → BlocListener shows error snackbar
       → Form NOT reset
       → Can retry
```

#### Review Flow

```
User taps "Tasdiqlash" button
    ↓
Dialog opens
    ↓
User confirms
    ↓
ReviewMealEvent emitted with (mealId, approve: true)
    ↓
_onReviewMeal handler called
    ↓
reviewMealUseCase called
    ↓
[Success] → emit success state
          → _onReviewMeal triggers FetchPendingSubmissionsEvent
          → _onFetchPendingSubmissions called
          → emit(NutritionLoading)
          → emit(PendingSubmissionsLoadedState(newList))
          → List rebuilds without approved meal
```

### State Immutability

```dart
// Correct: Create new instance
state as MealHistoryLoadedState;
final updatedMeals = [...state.meals, newMeal];
emit(MealHistoryLoadedState(updatedMeals));

// Wrong: Mutate existing state (causes issues)
state.meals.add(newMeal); // ❌ Don't do this
```

---

## Data Flow

### Upload Data Flow

```
┌─────────────────┐
│  MealUploadScreen│ (User fills form)
└────────┬────────┘
         │ "Davom etish" button → UploadMealEvent
         ↓
    ┌─────────────┐
    │ NutritionBloc│ (State management)
    └────────┬────┘
             │ Calls UploadMealUseCase
             ↓
    ┌────────────────┐
    │ UploadMealUseCase│ (Business logic)
    └────────┬───────┘
             │ Calls repository.uploadMeal()
             ↓
    ┌──────────────────┐
    │ NutritionRepository│ (Error handling)
    └────────┬─────────┘
             │ Calls datasource.uploadMeal()
             ↓
    ┌──────────────────────────┐
    │ MockRemoteDataSource  │ (Data access)
    │ - Validates input       │
    │ - Simulates delay (2s) │
    │ - Creates new meal      │
    │ - Stores in static list │
    │ - Returns MealModel    │
    └────────┬───────────────┘
             │ Returns Either<Failure, Model>
             ↓
    ┌──────────────────────┐
    │ NutritionRepository  │
    │ - Maps Model → Entity│
    │ - Returns Right(meal)│
    └────────┬──────────────┘
             │ Returns Either<Failure, Entity>
             ↓
    ┌──────────────────────┐
    │ UploadMealUseCase    │
    │ - Unwraps Either     │
    │ - Returns Entity     │
    └────────┬──────────────┘
             │ Returns Entity or throws
             ↓
    ┌──────────────────────┐
    │ NutritionBloc        │
    │ - Catches result     │
    │ - emit(Loading)      │
    │ - result.fold()      │
    │ - emit(Success/Error)│
    └────────┬──────────────┘
             │ Emits MealUploadedState
             ↓
    ┌──────────────────────┐
    │ BlocListener         │
    │ - Listens to state   │
    │ - Shows snackbar     │
    │ - Resets form (later)│
    └──────────────────────┘
```

### Teacher Approval Data Flow

```
┌──────────────────┐
│ FoodMonitoringScreen│ (User clicks "Tasdiqlash")
└────────┬─────────┘
         │ ReviewMealEvent(mealId, approve: true)
         ↓
    ┌──────────────┐
    │ NutritionBloc │
    └────────┬────┘
             │ Calls reviewMealUseCase
             ↓
    ┌────────────────┐
    │ ReviewMealUseCase│
    └────────┬───────┘
             │ Calls repository.reviewMeal()
             ↓
    ┌──────────────────┐
    │ NutritionRepository│
    └────────┬─────────┘
             │ Calls datasource.reviewMeal()
             ↓
    ┌──────────────────────────┐
    │ MockRemoteDataSource  │
    │ - Finds meal in list     │
    │ - Updates status to      │
    │   "approved"            │
    │ - Simulates delay (1s) │
    │ - Returns updated meal  │
    └────────┬───────────────┘
             │ Returns Either<Failure, Model>
             ↓
    ┌──────────────────────┐
    │ NutritionBloc        │
    │ - Emits success      │
    │ - Adds FetchPending  │
    │   event to queue     │
    └────────┬──────────────┘
             │ Events queue:
             │ 1. FetchPendingSubmissionsEvent
             │ 2. emit(NutritionLoading)
             │ 3. Call usecase
             │ 4. emit(PendingLoaded) with new list
             ↓
    ┌──────────────────────┐
    │ FoodMonitoringScreen │
    │ - BlocBuilder        │
    │ - Receives new state │
    │ - Rebuilds list      │
    │ - Approved meal gone │
    │ - Shows snackbar     │
    └──────────────────────┘
```

---

## Design Patterns

### 1. Clean Architecture Pattern

**Benefits:**
- Independence from frameworks
- Testable business logic
- Flexible data sources
- Long-term maintainability

### 2. Repository Pattern

**Benefits:**
- Abstracts data source
- Simplifies switching implementations
- Centralized error handling
- Easy to mock for testing

### 3. UseCase Pattern

**Benefits:**
- One operation per class
- Easily testable
- Reusable across features
- Clear business logic

### 4. BLoC Pattern

**Benefits:**
- Separates logic from UI
- Stream-based updates
- Easily testable
- Clear state transitions

### 5. Dependency Injection Pattern

**Benefits:**
- Loose coupling
- Easy to mock/test
- Runtime configuration
- Multiple implementations

### 6. Either/Result Pattern

**Benefits:**
- Type-safe error handling
- Forces error consideration
- Eliminates null checks
- Functional programming

### 7. Singleton Pattern

**Benefits:**
- Single instance
- Shared state
- Efficient resources
- Consistent data

### 8. Observer Pattern (BLoC)

**Benefits:**
- Decouples data from UI
- Auto-updates on state change
- Efficient re-renders
- Real-time responsiveness

---

## Error Handling

### Exception Hierarchy

```
Exception
  ├── ServerException → ServerFailure
  ├── CacheException → CacheFailure
  ├── AuthException → AuthFailure
  └── GeneralException → GeneralFailure
```

### Error Handling Flow

```
DataSource
  ├── No error → Return model
  └── Error raised → Throw exception
       ↓
Repository
  ├── Catch exception → Map to Failure
  └── Log error → Return Left(Failure)
       ↓
UseCase
  ├── Receive Either
  └── Pass to BLoC
       ↓
BLoC
  ├── fold() on Either
  ├── Left → emit(Failure)
  └── Right → emit(Success)
       ↓
Screen
  ├── BlocListener catches Failure
  └── Shows error snackbar
```

### User-Facing Error Messages

**Principle:** Show helpful, Uzbek-language messages

```dart
// ❌ Bad: Technical message
"ServerException: Connection timeout"

// ✅ Good: User-friendly message
"Ulanish uchun vaqt o'tdi"
```

---

## Integration Points

### 1. Main Application (main.dart)

```dart
runApp(
  MultiBlocProvider(
    providers: [
      // ... other blocs
      BlocProvider<NutritionBloc>(
        create: (context) => getIt<NutritionBloc>(),
      ),
    ],
    child: MaterialApp(...),
  ),
);
```

**Role:** Provides NutritionBloc to entire /home route

### 2. Home Navigation (home_shell.dart)

```dart
BottomNavigationBar(
  items: [
    BottomNavigationBarItem(
      icon: Icon(Icons.home_outlined),
      label: 'Bosh sahifa',
    ),
    // ... other tabs
    BottomNavigationBarItem(
      icon: Icon(Icons.restaurant_outlined),
      activeIcon: Icon(Icons.restaurant),
      label: 'Ovqat',
    ),
  ],
  onTap: (index) {
    _pageController.animateToPage(
      index,
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  },
)
```

**Role:** Fifth navigation tab for nutrition feature

### 3. Screens Integration

```dart
_screens = [
  // ... other screens
  BlocProvider<NutritionBloc>(
    create: (context) => getIt<NutritionBloc>(),
    child: NutritionShell(),
  ),
];
```

**Role:** Provides NutritionBloc to nutrition screens

---

## Performance Considerations

### Optimization Strategies

1. **Efficient Rebuilds:**
   - BlocBuilder only rebuilds on state change
   - Equatable prevents unnecessary comparisons
   - IndexedStack preserves tab state

2. **Simulated Delays:**
   - 2-second upload simulates network
   - 1-second retrieval simulates API
   - Allows testing loading states

3. **Static Data Storage:**
   - In-memory list vs database
   - Acceptable for mock data
   - Would use real DB/API in production

4. **Auto-Refresh:**
   - Teacher review auto-fetches list
   - No manual refresh needed
   - Keeps data in sync

---

## Testing Strategy

### Unit Tests (Domain Layer)

```dart
// Test UseCase
test('uploadMeal returns MealSubmissionEntity', () async {
  // Arrange
  final mockRepository = MockNutritionRepository();
  final usecase = UploadMealUseCase(mockRepository);

  // Act
  final result = await usecase(params);

  // Assert
  expect(result, isRight());
  expect((result as Right).value, isA<MealSubmissionEntity>());
});
```

### Widget Tests (Presentation Layer)

```dart
// Test Screen
testWidgets('MealUploadScreen shows submit button', (tester) async {
  // Arrange
  await tester.pumpWidget(MealUploadScreen());

  // Act & Assert
  expect(find.byText('Davom etish'), findsOneWidget);
});
```

### Integration Tests

```dart
// Test full flow
testWidgets('Student can upload and see in history', 
  (tester) async {
    // Test complete workflow
  }
);
```

---

## Future Enhancement Points

### 1. Real Image Upload

Replace placeholder with actual camera/gallery:
```dart
// Instead of placeholder
Image.network('https://via.placeholder.com/...')

// Real implementation
Image.file(selectedImageFile)
```

### 2. Backend Integration

Replace mock datasource:
```dart
// Instead of Mock
class NutritionRemoteDataSourceImpl 
  extends NutritionRemoteDataSource {
  final http.Client httpClient;
  
  Future<MealSubmissionModel> uploadMeal(...) async {
    // Real API call
    final response = await httpClient.post(
      Uri.parse('$apiUrl/meals'),
      body: ...
    );
  }
}
```

### 3. User Authentication

Link meals to logged-in user:
```dart
// Get current user
final user = AuthRepository().currentUser;

// Use studentId from auth
uploadMeal(studentId: user.id, ...)
```

### 4. Cloud Storage

Store images in Firebase/AWS:
```dart
// Instead of image path
final url = await cloudStorage.upload(imageFile);
```

### 5. Real-time Updates

WebSocket for teacher notifications:
```dart
// Subscribe to pending meals
_socketService.onPendingMeal((meal) {
  add(FetchPendingSubmissionsEvent());
});
```

---

## Conclusion

The Nutrition Module demonstrates:

✅ **Clean Architecture:** 3-layer separation of concerns
✅ **SOLID Principles:** Each class has one responsibility
✅ **Design Patterns:** Repository, UseCase, BLoC, DI
✅ **Error Handling:** Proper exception mapping and logging
✅ **State Management:** Event-driven with BLoC
✅ **Testability:** All layers independently testable
✅ **Scalability:** Easy to add features or switch implementations
✅ **Maintainability:** Clear structure and separation

The architecture is **production-ready** and provides a solid foundation for real backend integration.

---

**Document Version:** 1.0
**Last Updated:** Phase 4 Completion
**Architecture Pattern:** Clean Architecture + BLoC
**Status:** Complete and documented
