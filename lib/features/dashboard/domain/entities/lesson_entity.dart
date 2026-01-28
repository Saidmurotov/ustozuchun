import 'package:equatable/equatable.dart';

class LessonEntity extends Equatable {
  final String id;
  final String subjectName;
  final String startTime;
  final String room;
  final String classGroup;
  final int duration; // in minutes

  const LessonEntity({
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
