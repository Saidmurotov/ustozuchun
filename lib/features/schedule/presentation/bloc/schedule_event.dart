part of 'schedule_bloc.dart';

abstract class ScheduleEvent extends Equatable {
  const ScheduleEvent();

  @override
  List<Object?> get props => [];
}

class FetchWeeklySchedule extends ScheduleEvent {
  const FetchWeeklySchedule();
}

class SelectDay extends ScheduleEvent {
  final int dayIndex;

  const SelectDay({required this.dayIndex});

  @override
  List<Object?> get props => [dayIndex];
}
