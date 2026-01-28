part of 'dashboard_bloc.dart';

abstract class DashboardState extends Equatable {
  const DashboardState();

  @override
  List<Object?> get props => [];
}

class DashboardInitial extends DashboardState {
  const DashboardInitial();
}

class DashboardLoading extends DashboardState {
  const DashboardLoading();
}

class DashboardLoaded extends DashboardState {
  final List<LessonEntity> lessons;
  final List<PendingTaskEntity> pendingTasks;

  const DashboardLoaded({
    required this.lessons,
    required this.pendingTasks,
  });

  @override
  List<Object?> get props => [lessons, pendingTasks];
}

class DashboardFailure extends DashboardState {
  final String message;

  const DashboardFailure({required this.message});

  @override
  List<Object?> get props => [message];
}
