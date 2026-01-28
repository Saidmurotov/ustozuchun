import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:aqlli_maktab/core/logger/app_logger.dart';
import 'package:aqlli_maktab/features/grades/domain/entities/grade_entity.dart';
import 'package:aqlli_maktab/features/grades/domain/usecases/add_grade_usecase.dart';
import 'package:aqlli_maktab/features/grades/domain/usecases/get_student_grades_usecase.dart';

part 'grades_event.dart';
part 'grades_state.dart';

class GradesBloc extends Bloc<GradesEvent, GradesState> {
  final GetStudentGradesUseCase getStudentGradesUseCase;
  final AddGradeUseCase addGradeUseCase;

  GradesBloc({
    required this.getStudentGradesUseCase,
    required this.addGradeUseCase,
  }) : super(const GradesInitial()) {
    on<FetchStudentGrades>(_onFetchStudentGrades);
    on<UpdateGradesFilter>(_onUpdateGradesFilter);
    on<AddGradeToStudent>(_onAddGradeToStudent);
  }

  Future<void> _onFetchStudentGrades(
    FetchStudentGrades event,
    Emitter<GradesState> emit,
  ) async {
    emit(const GradesLoading());
    AppLogger.info('Studentlar baholarini yuklash: ${event.classId}, ${event.subjectId}');
    
    final result = await getStudentGradesUseCase(
      GetStudentGradesParams(
        classId: event.classId,
        subjectId: event.subjectId,
      ),
    );

    result.fold(
      (failure) {
        AppLogger.error('Baholar yuklash xatosi: ${failure.message}');
        emit(GradesFailure(message: failure.message));
      },
      (studentGrades) {
        emit(
          GradesLoaded(
            studentGrades: studentGrades,
            selectedClassId: event.classId,
            selectedSubjectId: event.subjectId,
          ),
        );
      },
    );
  }

  Future<void> _onUpdateGradesFilter(
    UpdateGradesFilter event,
    Emitter<GradesState> emit,
  ) async {
    final currentState = state;
    if (currentState is GradesLoaded) {
      emit(
        currentState.copyWith(
          selectedClassId: event.classId,
          selectedSubjectId: event.subjectId,
        ),
      );
      // Automatically fetch new grades with updated filter
      add(FetchStudentGrades(classId: event.classId, subjectId: event.subjectId));
    }
  }

  Future<void> _onAddGradeToStudent(
    AddGradeToStudent event,
    Emitter<GradesState> emit,
  ) async {
    AppLogger.info('Baho qo\'shish: ${event.studentId}, ${event.subjectId}, ${event.gradeValue}');
    
    final result = await addGradeUseCase(
      AddGradeParams(
        studentId: event.studentId,
        subjectId: event.subjectId,
        gradeValue: event.gradeValue,
      ),
    );

    result.fold(
      (failure) {
        AppLogger.error('Baho qo\'shish xatosi: ${failure.message}');
        emit(GradesFailure(message: failure.message));
      },
      (_) {
        AppLogger.info('Baho muvaffaqiyatli qo\'shildi');
        // Fetch grades again after adding
        final currentState = state;
        if (currentState is GradesLoaded) {
          add(FetchStudentGrades(
            classId: currentState.selectedClassId,
            subjectId: currentState.selectedSubjectId,
          ));
        }
      },
    );
  }
}
