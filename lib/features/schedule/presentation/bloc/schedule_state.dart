part of 'schedule_bloc.dart';

abstract class ScheduleState extends Equatable {
  const ScheduleState();

  @override
  List<Object?> get props => [];
}

class ScheduleInitial extends ScheduleState {
  const ScheduleInitial();
}

class ScheduleLoading extends ScheduleState {
  const ScheduleLoading();
}

class ScheduleLoaded extends ScheduleState {
  final List<ScheduleEntity> schedules;
  final int selectedDayIndex;

  const ScheduleLoaded({
    required this.schedules,
    required this.selectedDayIndex,
  });

  ScheduleEntity get selectedDay => schedules[selectedDayIndex];

  @override
  List<Object?> get props => [schedules, selectedDayIndex];
}

class ScheduleFailure extends ScheduleState {
  final String message;

  const ScheduleFailure({required this.message});

  @override
  List<Object?> get props => [message];
}
