import 'package:aqlli_maktab/features/attendance/domain/entities/student_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'student_model.g.dart';

@JsonSerializable()
class StudentModel extends StudentEntity {
  const StudentModel({
    required String id,
    required String fullName,
    required String avatarUrl,
    required String attendanceStatus,
  }) : super(
    id: id,
    fullName: fullName,
    avatarUrl: avatarUrl,
    attendanceStatus: attendanceStatus,
  );

  factory StudentModel.fromJson(Map<String, dynamic> json) =>
      _$StudentModelFromJson(json);

  Map<String, dynamic> toJson() => _$StudentModelToJson(this);

  StudentModel copyWith({
    String? id,
    String? fullName,
    String? avatarUrl,
    String? attendanceStatus,
  }) {
    return StudentModel(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      attendanceStatus: attendanceStatus ?? this.attendanceStatus,
    );
  }
}
