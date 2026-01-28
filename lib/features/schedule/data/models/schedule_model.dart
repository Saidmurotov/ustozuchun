import 'package:aqlli_maktab/features/schedule/domain/entities/schedule_entity.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:aqlli_maktab/features/schedule/data/models/schedule_lesson_model.dart';

part 'schedule_model.g.dart';

@JsonSerializable()
class ScheduleModel extends ScheduleEntity {
  const ScheduleModel({
    required String dayOfWeek,
    required List<ScheduleLessonModel> lessons,
  }) : super(
    dayOfWeek: dayOfWeek,
    lessons: lessons,
  );

  factory ScheduleModel.fromJson(Map<String, dynamic> json) =>
      _$ScheduleModelFromJson(json);

  Map<String, dynamic> toJson() => _$ScheduleModelToJson(this);

  ScheduleModel copyWith({
    String? dayOfWeek,
    List<ScheduleLessonModel>? lessons,
  }) {
    return ScheduleModel(
      dayOfWeek: dayOfWeek ?? this.dayOfWeek,
      lessons: lessons ?? this.lessons as List<ScheduleLessonModel>,
    );
  }
}
