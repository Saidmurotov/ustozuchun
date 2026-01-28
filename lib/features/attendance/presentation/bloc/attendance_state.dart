part of 'attendance_bloc.dart';

abstract class AttendanceState extends Equatable {
  const AttendanceState();

  @override
  List<Object?> get props => [];
}

class AttendanceInitial extends AttendanceState {
  const AttendanceInitial();
}

class AttendanceLoading extends AttendanceState {
  const AttendanceLoading();
}

class AttendanceLoaded extends AttendanceState {
  final List<StudentEntity> students;
  final Map<String, String> studentStatuses; // studentId -> status
  final bool isSubmitted;
  final String? submitError;

  const AttendanceLoaded({
    required this.students,
    required this.studentStatuses,
    this.isSubmitted = false,
    this.submitError,
  });

  @override
  List<Object?> get props => [students, studentStatuses, isSubmitted, submitError];

  // Calculated properties
  int get presentCount =>
      studentStatuses.values.where((s) => s == 'present').length;

  int get lateCount => studentStatuses.values.where((s) => s == 'late').length;

  int get absentCount =>
      studentStatuses.values.where((s) => s == 'absent').length;

  int get totalMarked =>
      presentCount + lateCount + absentCount;
}

class AttendanceSubmitting extends AttendanceState {
  const AttendanceSubmitting();
}

class AttendanceFailure extends AttendanceState {
  final String message;

  const AttendanceFailure({required this.message});

  @override
  List<Object?> get props => [message];
}
