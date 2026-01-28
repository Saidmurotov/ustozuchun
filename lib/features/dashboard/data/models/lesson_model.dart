import 'package:aqlli_maktab/features/dashboard/domain/entities/lesson_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'lesson_model.g.dart';

@JsonSerializable()
class LessonModel extends LessonEntity {
  const LessonModel({
    required String id,
    required String subjectName,
    required String startTime,
    required String room,
    required String classGroup,
    required int duration,
  }) : super(
    id: id,
    subjectName: subjectName,
    startTime: startTime,
    room: room,
    classGroup: classGroup,
    duration: duration,
  );

  factory LessonModel.fromJson(Map<String, dynamic> json) =>
      _$LessonModelFromJson(json);

  Map<String, dynamic> toJson() => _$LessonModelToJson(this);

  LessonModel copyWith({
    String? id,
    String? subjectName,
    String? startTime,
    String? room,
    String? classGroup,
    int? duration,
  }) {
    return LessonModel(
      id: id ?? this.id,
      subjectName: subjectName ?? this.subjectName,
      startTime: startTime ?? this.startTime,
      room: room ?? this.room,
      classGroup: classGroup ?? this.classGroup,
      duration: duration ?? this.duration,
    );
  }
}
