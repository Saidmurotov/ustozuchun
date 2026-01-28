part of 'attendance_bloc.dart';

abstract class AttendanceEvent extends Equatable {
  const AttendanceEvent();

  @override
  List<Object?> get props => [];
}

class FetchStudentsByClass extends AttendanceEvent {
  final String classId;

  const FetchStudentsByClass({required this.classId});

  @override
  List<Object?> get props => [classId];
}

class UpdateStudentStatus extends AttendanceEvent {
  final String studentId;
  final String status; // 'present', 'late', 'absent'

  const UpdateStudentStatus({
    required this.studentId,
    required this.status,
  });

  @override
  List<Object?> get props => [studentId, status];
}

class SubmitAttendance extends AttendanceEvent {
  final String classId;

  const SubmitAttendance({required this.classId});

  @override
  List<Object?> get props => [classId];
}

class ResetAttendance extends AttendanceEvent {
  const ResetAttendance();
}
