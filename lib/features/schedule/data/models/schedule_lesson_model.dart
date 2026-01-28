import 'package:aqlli_maktab/features/schedule/domain/entities/schedule_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'schedule_lesson_model.g.dart';

@JsonSerializable()
class ScheduleLessonModel extends ScheduleLessonEntity {
  const ScheduleLessonModel({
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

  factory ScheduleLessonModel.fromJson(Map<String, dynamic> json) =>
      _$ScheduleLessonModelFromJson(json);

  Map<String, dynamic> toJson() => _$ScheduleLessonModelToJson(this);

  ScheduleLessonModel copyWith({
    String? id,
    String? subjectName,
    String? startTime,
    String? room,
    String? classGroup,
    int? duration,
  }) {
    return ScheduleLessonModel(
      id: id ?? this.id,
      subjectName: subjectName ?? this.subjectName,
      startTime: startTime ?? this.startTime,
      room: room ?? this.room,
      classGroup: classGroup ?? this.classGroup,
      duration: duration ?? this.duration,
    );
  }
}
