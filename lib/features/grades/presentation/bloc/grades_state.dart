part of 'grades_bloc.dart';

sealed class GradesState extends Equatable {
  const GradesState();

  @override
  List<Object?> get props => [];
}

class GradesInitial extends GradesState {
  const GradesInitial();
}

class GradesLoading extends GradesState {
  const GradesLoading();
}

class GradesLoaded extends GradesState {
  final List<StudentGradeEntity> studentGrades;
  final String selectedClassId;
  final String selectedSubjectId;

  const GradesLoaded({
    required this.studentGrades,
    required this.selectedClassId,
    required this.selectedSubjectId,
  });

  @override
  List<Object?> get props => [studentGrades, selectedClassId, selectedSubjectId];

  GradesLoaded copyWith({
    List<StudentGradeEntity>? studentGrades,
    String? selectedClassId,
    String? selectedSubjectId,
  }) {
    return GradesLoaded(
      studentGrades: studentGrades ?? this.studentGrades,
      selectedClassId: selectedClassId ?? this.selectedClassId,
      selectedSubjectId: selectedSubjectId ?? this.selectedSubjectId,
    );
  }
}

class GradesFailure extends GradesState {
  final String message;

  const GradesFailure({required this.message});

  @override
  List<Object?> get props => [message];
}

class GradeAdded extends GradesState {
  final String studentName;
  final double gradeValue;

  const GradeAdded({
    required this.studentName,
    required this.gradeValue,
  });

  @override
  List<Object?> get props => [studentName, gradeValue];
}
