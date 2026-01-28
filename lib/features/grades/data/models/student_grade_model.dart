import 'package:aqlli_maktab/features/grades/domain/entities/grade_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'student_grade_model.g.dart';

@JsonSerializable()
class StudentGradeModel extends StudentGradeEntity {
  const StudentGradeModel({
    required String studentId,
    required String studentName,
    required String avatarUrl,
    required double averageGrade,
    required int gradeCount,
  }) : super(
    studentId: studentId,
    studentName: studentName,
    avatarUrl: avatarUrl,
    averageGrade: averageGrade,
    gradeCount: gradeCount,
  );

  factory StudentGradeModel.fromJson(Map<String, dynamic> json) =>
      _$StudentGradeModelFromJson(json);

  Map<String, dynamic> toJson() => _$StudentGradeModelToJson(this);

  StudentGradeModel copyWith({
    String? studentId,
    String? studentName,
    String? avatarUrl,
    double? averageGrade,
    int? gradeCount,
  }) {
    return StudentGradeModel(
      studentId: studentId ?? this.studentId,
      studentName: studentName ?? this.studentName,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      averageGrade: averageGrade ?? this.averageGrade,
      gradeCount: gradeCount ?? this.gradeCount,
    );
  }
}
