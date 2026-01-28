import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:aqlli_maktab/core/error/failures.dart';
import 'package:aqlli_maktab/core/usecase/usecase.dart';
import 'package:aqlli_maktab/features/schedule/domain/entities/schedule_entity.dart';
import 'package:aqlli_maktab/features/schedule/domain/usecases/get_weekly_schedule_usecase.dart';

part 'schedule_event.dart';
part 'schedule_state.dart';

class ScheduleBloc extends Bloc<ScheduleEvent, ScheduleState> {
  final GetWeeklyScheduleUseCase getWeeklyScheduleUseCase;

  ScheduleBloc({required this.getWeeklyScheduleUseCase})
      : super(const ScheduleInitial()) {
    on<FetchWeeklySchedule>(_onFetchWeeklySchedule);
    on<SelectDay>(_onSelectDay);
  }

  Future<void> _onFetchWeeklySchedule(
    FetchWeeklySchedule event,
    Emitter<ScheduleState> emit,
  ) async {
    emit(const ScheduleLoading());

    final result = await getWeeklyScheduleUseCase(NoParams());

    result.fold(
      (failure) => emit(ScheduleFailure(message: failure.message)),
      (schedules) => emit(
        ScheduleLoaded(
          schedules: schedules,
          selectedDayIndex: 0,
        ),
      ),
    );
  }

  Future<void> _onSelectDay(
    SelectDay event,
    Emitter<ScheduleState> emit,
  ) async {
    final currentState = state;
    if (currentState is ScheduleLoaded) {
      emit(
        ScheduleLoaded(
          schedules: currentState.schedules,
          selectedDayIndex: event.dayIndex,
        ),
      );
    }
  }
}
