import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:aqlli_maktab/core/error/failures.dart';
import 'package:aqlli_maktab/core/usecase/usecase.dart';
import 'package:aqlli_maktab/features/attendance/domain/repositories/attendance_repository.dart';

class SubmitAttendanceUseCase
    implements UseCase<void, SubmitAttendanceParams> {
  final AttendanceRepository repository;

  SubmitAttendanceUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(SubmitAttendanceParams params) async {
    return await repository.submitAttendance(
      params.classId,
      params.studentStatuses,
    );
  }
}

class SubmitAttendanceParams extends Equatable {
  final String classId;
  final Map<String, String> studentStatuses; // studentId -> status

  const SubmitAttendanceParams({
    required this.classId,
    required this.studentStatuses,
  });

  @override
  List<Object?> get props => [classId, studentStatuses];
}
