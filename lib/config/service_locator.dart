import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/local_storage/local_storage_service.dart';
import 'core/network/http_client.dart';
import 'features/auth/data/datasources/auth_remote_datasource.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/domain/usecases/auth_usecases.dart';
import 'features/auth/presentation/bloc/login_bloc.dart';
import 'features/dashboard/data/datasources/teacher_remote_datasource.dart';
import 'features/dashboard/data/repositories/teacher_repository_impl.dart';
import 'features/dashboard/domain/repositories/teacher_repository.dart';
import 'features/dashboard/domain/usecases/get_today_lessons_usecase.dart';
import 'features/dashboard/domain/usecases/get_pending_tasks_usecase.dart';
import 'features/dashboard/presentation/bloc/dashboard_bloc.dart';
import 'features/attendance/data/datasources/attendance_remote_datasource.dart';
import 'features/attendance/data/repositories/attendance_repository_impl.dart';
import 'features/attendance/domain/repositories/attendance_repository.dart';
import 'features/attendance/domain/usecases/get_students_by_class_usecase.dart';
import 'features/attendance/domain/usecases/submit_attendance_usecase.dart';
import 'features/attendance/presentation/bloc/attendance_bloc.dart';
import 'features/schedule/data/datasources/schedule_remote_datasource.dart';
import 'features/schedule/data/repositories/schedule_repository_impl.dart';
import 'features/schedule/domain/repositories/schedule_repository.dart';
import 'features/schedule/domain/usecases/get_weekly_schedule_usecase.dart';
import 'features/schedule/presentation/bloc/schedule_bloc.dart';
import 'features/grades/data/datasources/grades_remote_datasource.dart';
import 'features/grades/data/repositories/grades_repository_impl.dart';
import 'features/grades/domain/repositories/grades_repository.dart';
import 'features/grades/domain/usecases/get_student_grades_usecase.dart';
import 'features/grades/domain/usecases/add_grade_usecase.dart';
import 'features/grades/presentation/bloc/grades_bloc.dart';
import 'features/nutrition/data/datasources/nutrition_remote_datasource.dart';
import 'features/nutrition/data/repositories/nutrition_repository_impl.dart';
import 'features/nutrition/domain/repositories/nutrition_repository.dart';
import 'features/nutrition/domain/usecases/nutrition_usecases.dart';
import 'features/nutrition/presentation/bloc/nutrition_bloc.dart';

final getIt = GetIt.instance;

/// Initialize all dependencies
Future<void> setupDependencies() async {
  // External dependencies
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(sharedPreferences);

  // Core services
  getIt.registerSingleton<LocalStorageService>(
    LocalStorageServiceImpl(sharedPreferences),
  );

  getIt.registerSingleton<HttpClient>(HttpClient());

  // ==================== Auth Feature ====================
  
  // Data layer - Datasources
  getIt.registerSingleton<AuthRemoteDataSource>(
    MockAuthRemoteDataSourceImpl(),
  );

  // Data layer - Repositories
  getIt.registerSingleton<AuthRepository>(
    AuthRepositoryImpl(
      remoteDataSource: getIt<AuthRemoteDataSource>(),
    ),
  );

  // Domain layer - Usecases
  getIt.registerSingleton<LoginUseCase>(
    LoginUseCase(getIt<AuthRepository>()),
  );

  getIt.registerSingleton<LogoutUseCase>(
    LogoutUseCase(getIt<AuthRepository>()),
  );

  getIt.registerSingleton<RegisterUseCase>(
    RegisterUseCase(getIt<AuthRepository>()),
  );

  getIt.registerSingleton<GetCurrentUserUseCase>(
    GetCurrentUserUseCase(getIt<AuthRepository>()),
  );

  getIt.registerSingleton<CheckAuthenticationUseCase>(
    CheckAuthenticationUseCase(getIt<AuthRepository>()),
  );

  getIt.registerSingleton<ValidatePhoneNumberUseCase>(
    ValidatePhoneNumberUseCase(getIt<AuthRepository>()),
  );

  getIt.registerSingleton<ValidatePasswordUseCase>(
    ValidatePasswordUseCase(getIt<AuthRepository>()),
  );

  // Presentation layer - BLoCs
  getIt.registerSingleton<LoginBloc>(
    LoginBloc(loginUseCase: getIt<LoginUseCase>()),
  );

  // ==================== Dashboard Feature ====================

  // Data layer - Datasources
  getIt.registerSingleton<TeacherRemoteDataSource>(
    MockTeacherRemoteDataSourceImpl(),
  );

  // Data layer - Repositories
  getIt.registerSingleton<TeacherRepository>(
    TeacherRepositoryImpl(
      remoteDataSource: getIt<TeacherRemoteDataSource>(),
    ),
  );

  // Domain layer - Usecases
  getIt.registerSingleton<GetTodayLessonsUseCase>(
    GetTodayLessonsUseCase(getIt<TeacherRepository>()),
  );

  getIt.registerSingleton<GetPendingTasksUseCase>(
    GetPendingTasksUseCase(getIt<TeacherRepository>()),
  );

  // Presentation layer - BLoCs
  getIt.registerSingleton<DashboardBloc>(
    DashboardBloc(
      getTodayLessonsUseCase: getIt<GetTodayLessonsUseCase>(),
      getPendingTasksUseCase: getIt<GetPendingTasksUseCase>(),
    ),
  );

  // ==================== Attendance Feature ====================

  // Data layer - Datasources
  getIt.registerSingleton<AttendanceRemoteDataSource>(
    MockAttendanceRemoteDataSourceImpl(),
  );

  // Data layer - Repositories
  getIt.registerSingleton<AttendanceRepository>(
    AttendanceRepositoryImpl(
      remoteDataSource: getIt<AttendanceRemoteDataSource>(),
    ),
  );

  // Domain layer - Usecases
  getIt.registerSingleton<GetStudentsByClassUseCase>(
    GetStudentsByClassUseCase(getIt<AttendanceRepository>()),
  );

  getIt.registerSingleton<SubmitAttendanceUseCase>(
    SubmitAttendanceUseCase(getIt<AttendanceRepository>()),
  );

  // Presentation layer - BLoCs
  getIt.registerSingleton<AttendanceBloc>(
    AttendanceBloc(
      getStudentsByClassUseCase: getIt<GetStudentsByClassUseCase>(),
      submitAttendanceUseCase: getIt<SubmitAttendanceUseCase>(),
    ),
  );

  // ==================== Schedule Feature ====================

  // Data layer - Datasources
  getIt.registerSingleton<ScheduleRemoteDataSource>(
    MockScheduleRemoteDataSourceImpl(),
  );

  // Data layer - Repositories
  getIt.registerSingleton<ScheduleRepository>(
    ScheduleRepositoryImpl(
      remoteDataSource: getIt<ScheduleRemoteDataSource>(),
    ),
  );

  // Domain layer - Usecases
  getIt.registerSingleton<GetWeeklyScheduleUseCase>(
    GetWeeklyScheduleUseCase(getIt<ScheduleRepository>()),
  );

  // Presentation layer - BLoCs
  getIt.registerSingleton<ScheduleBloc>(
    ScheduleBloc(
      getWeeklyScheduleUseCase: getIt<GetWeeklyScheduleUseCase>(),
    ),
  );

  // ==================== Grades Feature ====================

  // Data layer - Datasources
  getIt.registerSingleton<GradesRemoteDataSource>(
    MockGradesRemoteDataSourceImpl(),
  );

  // Data layer - Repositories
  getIt.registerSingleton<GradesRepository>(
    GradesRepositoryImpl(
      remoteDataSource: getIt<GradesRemoteDataSource>(),
    ),
  );

  // Domain layer - Usecases
  getIt.registerSingleton<GetStudentGradesUseCase>(
    GetStudentGradesUseCase(getIt<GradesRepository>()),
  );

  getIt.registerSingleton<AddGradeUseCase>(
    AddGradeUseCase(getIt<GradesRepository>()),
  );

  // Presentation layer - BLoCs
  getIt.registerSingleton<GradesBloc>(
    GradesBloc(
      getStudentGradesUseCase: getIt<GetStudentGradesUseCase>(),
      addGradeUseCase: getIt<AddGradeUseCase>(),
    ),
  );

  // ==================== Nutrition Feature ====================

  // Data layer - Datasources
  getIt.registerSingleton<NutritionRemoteDataSource>(
    MockNutritionRemoteDataSourceImpl(),
  );

  // Data layer - Repositories
  getIt.registerSingleton<NutritionRepository>(
    NutritionRepositoryImpl(
      remoteDataSource: getIt<NutritionRemoteDataSource>(),
    ),
  );

  // Domain layer - Usecases
  getIt.registerSingleton<UploadMealUseCase>(
    UploadMealUseCase(getIt<NutritionRepository>()),
  );

  getIt.registerSingleton<GetMealHistoryUseCase>(
    GetMealHistoryUseCase(getIt<NutritionRepository>()),
  );

  getIt.registerSingleton<GetPendingSubmissionsUseCase>(
    GetPendingSubmissionsUseCase(getIt<NutritionRepository>()),
  );

  getIt.registerSingleton<ReviewMealUseCase>(
    ReviewMealUseCase(getIt<NutritionRepository>()),
  );

  // Presentation layer - BLoCs
  getIt.registerSingleton<NutritionBloc>(
    NutritionBloc(
      uploadMealUseCase: getIt<UploadMealUseCase>(),
      getMealHistoryUseCase: getIt<GetMealHistoryUseCase>(),
      getPendingSubmissionsUseCase: getIt<GetPendingSubmissionsUseCase>(),
      reviewMealUseCase: getIt<ReviewMealUseCase>(),
    ),
  );
