import 'package:equatable/equatable.dart';

class ScheduleLessonEntity extends Equatable {
  final String id;
  final String subjectName;
  final String startTime;
  final String room;
  final String classGroup;
  final int duration;

  const ScheduleLessonEntity({
    required this.id,
    required this.subjectName,
    required this.startTime,
    required this.room,
    required this.classGroup,
    required this.duration,
  });

  @override
  List<Object?> get props => [
        id,
        subjectName,
        startTime,
        room,
        classGroup,
        duration,
      ];
}

class ScheduleEntity extends Equatable {
  final String dayOfWeek;
  final List<ScheduleLessonEntity> lessons;

  const ScheduleEntity({
    required this.dayOfWeek,
    required this.lessons,
  });

  @override
  List<Object?> get props => [dayOfWeek, lessons];
}
