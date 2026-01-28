# How to Add a New Feature - Step by Step Guide

This guide shows how to add a new feature following the established Clean Architecture pattern.

## Example: Adding the Dashboard Feature

### Step 1: Create Folder Structure

Create the following directories:

```
lib/features/dashboard/
├── data/
│   ├── datasources/
│   ├── models/
│   └── repositories/
├── domain/
│   ├── entities/
│   ├── repositories/
│   └── usecases/
└── presentation/
    ├── bloc/
    ├── pages/
    └── widgets/
```

### Step 2: Define Domain Layer

#### `domain/entities/dashboard_entities.dart`

```dart
import 'package:equatable/equatable.dart';

class LessonEntity extends Equatable {
  final String id;
  final String subject;
  final String classroom;
  final DateTime startTime;
  final DateTime endTime;
  final int totalStudents;
  final int presentStudents;

  const LessonEntity({
    required this.id,
    required this.subject,
    required this.classroom,
    required this.startTime,
    required this.endTime,
    required this.totalStudents,
    required this.presentStudents,
  });

  @override
  List<Object?> get props => [
    id, subject, classroom, startTime, endTime,
    totalStudents, presentStudents,
  ];
}

class DashboardEntity extends Equatable {
  final String teacherName;
  final List<LessonEntity> todaysLessons;
  final int pendingTasks;

  const DashboardEntity({
    required this.teacherName,
    required this.todaysLessons,
    required this.pendingTasks,
  });

  @override
  List<Object?> get props => [teacherName, todaysLessons, pendingTasks];
}
```

#### `domain/repositories/dashboard_repository.dart`

```dart
import 'package:fpdart/fpdart.dart';
import '../../../core/error/failures.dart';
import '../entities/dashboard_entities.dart';

abstract class DashboardRepository {
  Future<Either<Failure, DashboardEntity>> getDashboard();
  
  Future<Either<Failure, List<LessonEntity>>> getTodaysLessons();
  
  Future<Either<Failure, void>> markLessonAsStarted(String lessonId);
}
```

#### `domain/usecases/dashboard_usecases.dart`

```dart
import 'package:fpdart/fpdart.dart';
import '../../../core/usecase/usecase.dart';
import '../../../core/error/failures.dart';
import '../entities/dashboard_entities.dart';
import '../repositories/dashboard_repository.dart';

class GetDashboardUseCase implements UseCaseNoParams<DashboardEntity> {
  final DashboardRepository repository;

  GetDashboardUseCase(this.repository);

  @override
  Future<Either<Failure, DashboardEntity>> call() async {
    return repository.getDashboard();
  }
}

class GetTodaysLessonsUseCase implements UseCaseNoParams<List<LessonEntity>> {
  final DashboardRepository repository;

  GetTodaysLessonsUseCase(this.repository);

  @override
  Future<Either<Failure, List<LessonEntity>>> call() async {
    return repository.getTodaysLessons();
  }
}

class MarkLessonAsStartedParams extends Equatable {
  final String lessonId;

  const MarkLessonAsStartedParams({required this.lessonId});

  @override
  List<Object?> get props => [lessonId];
}

class MarkLessonAsStartedUseCase 
    implements UseCase<void, MarkLessonAsStartedParams> {
  final DashboardRepository repository;

  MarkLessonAsStartedUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(MarkLessonAsStartedParams params) async {
    return repository.markLessonAsStarted(params.lessonId);
  }
}
```

### Step 3: Implement Data Layer

#### `data/models/dashboard_models.dart`

```dart
import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/dashboard_entities.dart';

part 'dashboard_models.g.dart';

@JsonSerializable(explicitToJson: true)
class LessonModel extends LessonEntity {
  const LessonModel({
    required String id,
    required String subject,
    required String classroom,
    required DateTime startTime,
    required DateTime endTime,
    required int totalStudents,
    required int presentStudents,
  }) : super(
    id: id,
    subject: subject,
    classroom: classroom,
    startTime: startTime,
    endTime: endTime,
    totalStudents: totalStudents,
    presentStudents: presentStudents,
  );

  factory LessonModel.fromJson(Map<String, dynamic> json) {
    return LessonModel(
      id: json['id'] as String,
      subject: json['subject'] as String,
      classroom: json['classroom'] as String,
      startTime: DateTime.parse(json['startTime'] as String),
      endTime: DateTime.parse(json['endTime'] as String),
      totalStudents: json['totalStudents'] as int,
      presentStudents: json['presentStudents'] as int,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'subject': subject,
    'classroom': classroom,
    'startTime': startTime.toIso8601String(),
    'endTime': endTime.toIso8601String(),
    'totalStudents': totalStudents,
    'presentStudents': presentStudents,
  };
}

@JsonSerializable(explicitToJson: true)
class DashboardModel extends DashboardEntity {
  const DashboardModel({
    required String teacherName,
    required List<LessonModel> todaysLessons,
    required int pendingTasks,
  }) : super(
    teacherName: teacherName,
    todaysLessons: todaysLessons,
    pendingTasks: pendingTasks,
  );

  factory DashboardModel.fromJson(Map<String, dynamic> json) {
    return DashboardModel(
      teacherName: json['teacherName'] as String,
      todaysLessons: (json['todaysLessons'] as List)
          .map((e) => LessonModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      pendingTasks: json['pendingTasks'] as int,
    );
  }

  Map<String, dynamic> toJson() => {
    'teacherName': teacherName,
    'todaysLessons': todaysLessons,
    'pendingTasks': pendingTasks,
  };
}
```

#### `data/datasources/dashboard_remote_datasource.dart`

```dart
import '../models/dashboard_models.dart';
import '../../../core/error/exceptions.dart';
import '../../../core/utils/logger.dart';

abstract class DashboardRemoteDataSource {
  Future<DashboardModel> getDashboard();
  
  Future<List<LessonModel>> getTodaysLessons();
  
  Future<void> markLessonAsStarted(String lessonId);
}

class MockDashboardRemoteDataSourceImpl implements DashboardRemoteDataSource {
  @override
  Future<DashboardModel> getDashboard() async {
    await Future.delayed(const Duration(seconds: 1));
    
    AppLogger.info('Fetching dashboard');
    
    return DashboardModel(
      teacherName: 'Abdullayev Alisher',
      todaysLessons: [
        LessonModel(
          id: '1',
          subject: 'Matematika',
          classroom: '10-A',
          startTime: DateTime.now().add(const Duration(hours: 1)),
          endTime: DateTime.now().add(const Duration(hours: 2)),
          totalStudents: 30,
          presentStudents: 28,
        ),
        LessonModel(
          id: '2',
          subject: 'Ingliz tili',
          classroom: '10-B',
          startTime: DateTime.now().add(const Duration(hours: 3)),
          endTime: DateTime.now().add(const Duration(hours: 4)),
          totalStudents: 25,
          presentStudents: 24,
        ),
      ],
      pendingTasks: 5,
    );
  }

  @override
  Future<List<LessonModel>> getTodaysLessons() async {
    await Future.delayed(const Duration(seconds: 1));
    
    final dashboard = await getDashboard();
    return dashboard.todaysLessons as List<LessonModel>;
  }

  @override
  Future<void> markLessonAsStarted(String lessonId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    AppLogger.info('Marking lesson $lessonId as started');
  }
}
```

#### `data/repositories/dashboard_repository_impl.dart`

```dart
import 'package:fpdart/fpdart.dart';
import '../../domain/entities/dashboard_entities.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../../../core/error/failures.dart';
import '../../../core/error/exceptions.dart';
import '../../../core/utils/logger.dart';
import '../datasources/dashboard_remote_datasource.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  final DashboardRemoteDataSource remoteDataSource;

  DashboardRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, DashboardEntity>> getDashboard() async {
    try {
      AppLogger.info('Getting dashboard');
      
      final dashboard = await remoteDataSource.getDashboard();
      
      return Right(dashboard);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } catch (e) {
      return Left(GenericFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<LessonEntity>>> getTodaysLessons() async {
    try {
      AppLogger.info('Getting today\'s lessons');
      
      final lessons = await remoteDataSource.getTodaysLessons();
      
      return Right(lessons);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } catch (e) {
      return Left(GenericFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> markLessonAsStarted(String lessonId) async {
    try {
      await remoteDataSource.markLessonAsStarted(lessonId);
      
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } catch (e) {
      return Left(GenericFailure(e.toString()));
    }
  }
}
```

### Step 4: Create Presentation Layer

#### `presentation/bloc/dashboard_bloc.dart`

```dart
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/dashboard_entities.dart';
import '../../domain/usecases/dashboard_usecases.dart';
import '../../../core/error/failures.dart';
import '../../../core/utils/logger.dart';

// Events
abstract class DashboardEvent extends Equatable {
  const DashboardEvent();
}

class DashboardInitialized extends DashboardEvent {
  const DashboardInitialized();

  @override
  List<Object?> get props => [];
}

class LessonStarted extends DashboardEvent {
  final String lessonId;

  const LessonStarted(this.lessonId);

  @override
  List<Object?> get props => [lessonId];
}

// States
abstract class DashboardState extends Equatable {
  const DashboardState();
}

class DashboardInitial extends DashboardState {
  const DashboardInitial();

  @override
  List<Object?> get props => [];
}

class DashboardLoading extends DashboardState {
  const DashboardLoading();

  @override
  List<Object?> get props => [];
}

class DashboardLoaded extends DashboardState {
  final DashboardEntity dashboard;

  const DashboardLoaded(this.dashboard);

  @override
  List<Object?> get props => [dashboard];
}

class DashboardError extends DashboardState {
  final String message;

  const DashboardError(this.message);

  @override
  List<Object?> get props => [message];
}

// BLoC
class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final GetDashboardUseCase getDashboardUseCase;
  final MarkLessonAsStartedUseCase markLessonAsStartedUseCase;

  DashboardBloc({
    required this.getDashboardUseCase,
    required this.markLessonAsStartedUseCase,
  }) : super(const DashboardInitial()) {
    on<DashboardInitialized>(_onDashboardInitialized);
    on<LessonStarted>(_onLessonStarted);
  }

  Future<void> _onDashboardInitialized(
    DashboardInitialized event,
    Emitter<DashboardState> emit,
  ) async {
    AppLogger.info('Dashboard initialization');
    emit(const DashboardLoading());

    final result = await getDashboardUseCase();

    result.fold(
      (failure) => emit(DashboardError(failure.message)),
      (dashboard) => emit(DashboardLoaded(dashboard)),
    );
  }

  Future<void> _onLessonStarted(
    LessonStarted event,
    Emitter<DashboardState> emit,
  ) async {
    AppLogger.info('Starting lesson: ${event.lessonId}');

    final result = await markLessonAsStartedUseCase(
      MarkLessonAsStartedParams(lessonId: event.lessonId),
    );

    result.fold(
      (failure) => AppLogger.error('Failed to start lesson: ${failure.message}'),
      (_) => AppLogger.info('Lesson started successfully'),
    );
  }
}
```

### Step 5: Register in Dependency Injection

Update `lib/config/service_locator.dart`:

```dart
// Add these to the setupDependencies() function:

// Dashboard Feature
getIt.registerSingleton<DashboardRemoteDataSource>(
  MockDashboardRemoteDataSourceImpl(),
);

getIt.registerSingleton<DashboardRepository>(
  DashboardRepositoryImpl(
    remoteDataSource: getIt<DashboardRemoteDataSource>(),
  ),
);

getIt.registerSingleton<GetDashboardUseCase>(
  GetDashboardUseCase(getIt<DashboardRepository>()),
);

getIt.registerSingleton<GetTodaysLessonsUseCase>(
  GetTodaysLessonsUseCase(getIt<DashboardRepository>()),
);

getIt.registerSingleton<MarkLessonAsStartedUseCase>(
  MarkLessonAsStartedUseCase(getIt<DashboardRepository>()),
);

getIt.registerSingleton<DashboardBloc>(
  DashboardBloc(
    getDashboardUseCase: getIt<GetDashboardUseCase>(),
    markLessonAsStartedUseCase: getIt<MarkLessonAsStartedUseCase>(),
  ),
);
```

### Step 6: Build UI Screen

Create `presentation/pages/dashboard_screen.dart` - implement the UI following the same pattern as LoginScreen.

### Step 7: Generate Code

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

## Key Points to Remember

1. **Always start with Domain layer** - Define entities and abstract contracts first
2. **Follow the three-layer pattern** - Domain → Data → Presentation
3. **Use Either pattern** - Return Either<Failure, Success> from repositories
4. **Keep separation of concerns** - Each layer has a specific responsibility
5. **Use GetIt for DI** - Register all dependencies in service_locator.dart
6. **Validate early** - Do validation at multiple levels
7. **Log operations** - Use AppLogger for debugging
8. **Handle errors** - Map all exceptions to appropriate failures
9. **Use Equatable** - For immutable value comparison
10. **Follow naming conventions** - Use consistent patterns across codebase

## Testing the New Feature

```dart
void main() {
  testWidgets('Dashboard loads successfully', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider(
          create: (_) => getIt<DashboardBloc>(),
          child: const DashboardScreen(),
        ),
      ),
    );

    // Test loading state
    expect(find.byType(CircularProgressIndicator), findsWidgets);

    // Wait for data
    await tester.pumpAndSettle();

    // Test loaded state
    expect(find.byType(Text), findsWidgets);
  });
}
```

---

This guide provides a template for adding any new feature to the application while maintaining clean architecture and SOLID principles.

