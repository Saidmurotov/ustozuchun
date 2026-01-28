import 'package:equatable/equatable.dart';

class StudentEntity extends Equatable {
  final String id;
  final String fullName;
  final String avatarUrl;
  final String attendanceStatus; // 'present', 'late', 'absent', 'none'

  const StudentEntity({
    required this.id,
    required this.fullName,
    required this.avatarUrl,
    required this.attendanceStatus,
  });

  @override
  List<Object?> get props => [
        id,
        fullName,
        avatarUrl,
        attendanceStatus,
      ];
}
