import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:aqlli_maktab/core/error/failures.dart';
import 'package:aqlli_maktab/features/attendance/domain/entities/student_entity.dart';
import 'package:aqlli_maktab/features/attendance/domain/usecases/get_students_by_class_usecase.dart';
import 'package:aqlli_maktab/features/attendance/domain/usecases/submit_attendance_usecase.dart';

part 'attendance_event.dart';
part 'attendance_state.dart';

class AttendanceBloc extends Bloc<AttendanceEvent, AttendanceState> {
  final GetStudentsByClassUseCase getStudentsByClassUseCase;
  final SubmitAttendanceUseCase submitAttendanceUseCase;

  AttendanceBloc({
    required this.getStudentsByClassUseCase,
    required this.submitAttendanceUseCase,
  }) : super(const AttendanceInitial()) {
    on<FetchStudentsByClass>(_onFetchStudentsByClass);
    on<UpdateStudentStatus>(_onUpdateStudentStatus);
    on<SubmitAttendance>(_onSubmitAttendance);
    on<ResetAttendance>(_onResetAttendance);
  }

  Future<void> _onFetchStudentsByClass(
    FetchStudentsByClass event,
    Emitter<AttendanceState> emit,
  ) async {
    emit(const AttendanceLoading());

    final result = await getStudentsByClassUseCase(
      GetStudentsByClassParams(classId: event.classId),
    );

    result.fold(
      (failure) => emit(AttendanceFailure(message: failure.message)),
      (students) => emit(
        AttendanceLoaded(
          students: students,
          studentStatuses: {for (var s in students) s.id: 'none'},
        ),
      ),
    );
  }

  Future<void> _onUpdateStudentStatus(
    UpdateStudentStatus event,
    Emitter<AttendanceState> emit,
  ) async {
    final currentState = state;
    if (currentState is AttendanceLoaded) {
      final updatedStatuses = Map<String, String>.from(currentState.studentStatuses);
      updatedStatuses[event.studentId] = event.status;

      emit(
        AttendanceLoaded(
          students: currentState.students,
          studentStatuses: updatedStatuses,
        ),
      );
    }
  }

  Future<void> _onSubmitAttendance(
    SubmitAttendance event,
    Emitter<AttendanceState> emit,
  ) async {
    final currentState = state;
    if (currentState is AttendanceLoaded) {
      emit(const AttendanceSubmitting());

      final result = await submitAttendanceUseCase(
        SubmitAttendanceParams(
          classId: event.classId,
          studentStatuses: currentState.studentStatuses,
        ),
      );

      result.fold(
        (failure) => emit(
          AttendanceLoaded(
            students: currentState.students,
            studentStatuses: currentState.studentStatuses,
            submitError: failure.message,
          ),
        ),
        (_) => emit(
          AttendanceLoaded(
            students: currentState.students,
            studentStatuses: currentState.studentStatuses,
            isSubmitted: true,
          ),
        ),
      );
    }
  }

  Future<void> _onResetAttendance(
    ResetAttendance event,
    Emitter<AttendanceState> emit,
  ) async {
    final currentState = state;
    if (currentState is AttendanceLoaded) {
      emit(
        AttendanceLoaded(
          students: currentState.students,
          studentStatuses: {for (var s in currentState.students) s.id: 'none'},
        ),
      );
    }
  }
}
