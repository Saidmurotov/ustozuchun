part of 'grades_bloc.dart';

sealed class GradesEvent extends Equatable {
  const GradesEvent();

  @override
  List<Object?> get props => [];
}

class FetchStudentGrades extends GradesEvent {
  final String classId;
  final String subjectId;

  const FetchStudentGrades({
    required this.classId,
    required this.subjectId,
  });

  @override
  List<Object?> get props => [classId, subjectId];
}

class UpdateGradesFilter extends GradesEvent {
  final String classId;
  final String subjectId;

  const UpdateGradesFilter({
    required this.classId,
    required this.subjectId,
  });

  @override
  List<Object?> get props => [classId, subjectId];
}

class AddGradeToStudent extends GradesEvent {
  final String studentId;
  final String subjectId;
  final double gradeValue;

  const AddGradeToStudent({
    required this.studentId,
    required this.subjectId,
    required this.gradeValue,
  });

  @override
  List<Object?> get props => [studentId, subjectId, gradeValue];
}
