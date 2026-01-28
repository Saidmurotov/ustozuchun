import 'package:aqlli_maktab/features/grades/domain/entities/grade_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'grade_model.g.dart';

@JsonSerializable()
class GradeModel extends GradeEntity {
  const GradeModel({
    required String id,
    required String studentId,
    required String subjectId,
    required double value,
    required DateTime date,
  }) : super(
    id: id,
    studentId: studentId,
    subjectId: subjectId,
    value: value,
    date: date,
  );

  factory GradeModel.fromJson(Map<String, dynamic> json) =>
      _$GradeModelFromJson(json);

  Map<String, dynamic> toJson() => _$GradeModelToJson(this);

  GradeModel copyWith({
    String? id,
    String? studentId,
    String? subjectId,
    double? value,
    DateTime? date,
  }) {
    return GradeModel(
      id: id ?? this.id,
      studentId: studentId ?? this.studentId,
      subjectId: subjectId ?? this.subjectId,
      value: value ?? this.value,
      date: date ?? this.date,
    );
  }
}
