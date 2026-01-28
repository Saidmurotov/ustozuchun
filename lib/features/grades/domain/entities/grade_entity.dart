import 'package:equatable/equatable.dart';

class GradeEntity extends Equatable {
  final String id;
  final String studentId;
  final String subjectId;
  final double value;
  final DateTime date;

  const GradeEntity({
    required this.id,
    required this.studentId,
    required this.subjectId,
    required this.value,
    required this.date,
  });

  @override
  List<Object?> get props => [id, studentId, subjectId, value, date];
}

class StudentGradeEntity extends Equatable {
  final String studentId;
  final String studentName;
  final String avatarUrl;
  final double averageGrade;
  final int gradeCount;

  const StudentGradeEntity({
    required this.studentId,
    required this.studentName,
    required this.avatarUrl,
    required this.averageGrade,
    required this.gradeCount,
  });

  @override
  List<Object?> get props => [
        studentId,
        studentName,
        avatarUrl,
        averageGrade,
        gradeCount,
      ];
}
