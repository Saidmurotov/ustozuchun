import 'package:fpdart/fpdart.dart';
import 'package:aqlli_maktab/core/error/failures.dart';
import 'package:aqlli_maktab/features/attendance/domain/entities/student_entity.dart';

abstract class AttendanceRepository {
  Future<Either<Failure, List<StudentEntity>>> getStudentsByClass(String classId);

  Future<Either<Failure, void>> submitAttendance(
    String classId,
    Map<String, String> studentStatuses, // studentId -> status
  );
}
