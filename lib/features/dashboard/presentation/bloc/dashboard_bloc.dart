import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:aqlli_maktab/core/error/failures.dart';
import 'package:aqlli_maktab/core/usecase/usecase.dart';
import 'package:aqlli_maktab/features/dashboard/domain/entities/lesson_entity.dart';
import 'package:aqlli_maktab/features/dashboard/domain/entities/pending_task_entity.dart';
import 'package:aqlli_maktab/features/dashboard/domain/usecases/get_today_lessons_usecase.dart';
import 'package:aqlli_maktab/features/dashboard/domain/usecases/get_pending_tasks_usecase.dart';

part 'dashboard_event.dart';
part 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final GetTodayLessonsUseCase getTodayLessonsUseCase;
  final GetPendingTasksUseCase getPendingTasksUseCase;

  DashboardBloc({
    required this.getTodayLessonsUseCase,
    required this.getPendingTasksUseCase,
  }) : super(const DashboardInitial()) {
    on<FetchDashboardData>(_onFetchDashboardData);
    on<RefreshDashboard>(_onRefreshDashboard);
  }

  Future<void> _onFetchDashboardData(
    FetchDashboardData event,
    Emitter<DashboardState> emit,
  ) async {
    emit(const DashboardLoading());

    // Fetch lessons
    final lessonsResult = await getTodayLessonsUseCase(NoParams());
    // Fetch pending tasks
    final tasksResult = await getPendingTasksUseCase(NoParams());

    // Handle both results
    lessonsResult.fold(
      (failure) => emit(DashboardFailure(message: failure.message)),
      (lessons) {
        tasksResult.fold(
          (failure) => emit(DashboardFailure(message: failure.message)),
          (tasks) => emit(
            DashboardLoaded(
              lessons: lessons,
              pendingTasks: tasks,
            ),
          ),
        );
      },
    );
  }

  Future<void> _onRefreshDashboard(
    RefreshDashboard event,
    Emitter<DashboardState> emit,
  ) async {
    // Get current state lessons/tasks if available
    final currentState = state;
    List<LessonEntity>? currentLessons;
    List<PendingTaskEntity>? currentTasks;

    if (currentState is DashboardLoaded) {
      currentLessons = currentState.lessons;
      currentTasks = currentState.pendingTasks;
    }

    emit(const DashboardLoading());

    // Fetch lessons
    final lessonsResult = await getTodayLessonsUseCase(NoParams());
    // Fetch pending tasks
    final tasksResult = await getPendingTasksUseCase(NoParams());

    // Handle both results
    lessonsResult.fold(
      (failure) => emit(
        currentLessons != null && currentTasks != null
            ? DashboardLoaded(
                lessons: currentLessons,
                pendingTasks: currentTasks,
              )
            : DashboardFailure(message: failure.message),
      ),
      (lessons) {
        tasksResult.fold(
          (failure) => emit(
            DashboardLoaded(
              lessons: lessons,
              pendingTasks: currentTasks ?? [],
            ),
          ),
          (tasks) => emit(
            DashboardLoaded(
              lessons: lessons,
              pendingTasks: tasks,
            ),
          ),
        );
      },
    );
  }
}
