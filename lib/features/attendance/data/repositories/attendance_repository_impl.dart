import 'package:fpdart/fpdart.dart';
import 'package:aqlli_maktab/core/error/exceptions.dart';
import 'package:aqlli_maktab/core/error/failures.dart';
import 'package:aqlli_maktab/core/utils/logger.dart';
import 'package:aqlli_maktab/features/attendance/data/datasources/attendance_remote_datasource.dart';
import 'package:aqlli_maktab/features/attendance/domain/entities/student_entity.dart';
import 'package:aqlli_maktab/features/attendance/domain/repositories/attendance_repository.dart';

class AttendanceRepositoryImpl implements AttendanceRepository {
  final AttendanceRemoteDataSource remoteDataSource;

  AttendanceRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<StudentEntity>>> getStudentsByClass(
      String classId) async {
    try {
      final students = await remoteDataSource.getStudentsByClass(classId);
      AppLogger.info('Successfully fetched students: ${students.length}');
      return Right(students);
    } on ServerException catch (e) {
      AppLogger.error('Server error fetching students: ${e.message}');
      return Left(
        ServerFailure(
          message: e.message,
          statusCode: e.statusCode,
        ),
      );
    } on NetworkException catch (e) {
      AppLogger.error('Network error fetching students: ${e.message}');
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      AppLogger.error('Unexpected error fetching students: $e');
      return Left(
        GenericFailure(message: 'Talabalarni yuklashda xatolik yuz berdi'),
      );
    }
  }

  @override
  Future<Either<Failure, void>> submitAttendance(
    String classId,
    Map<String, String> studentStatuses,
  ) async {
    try {
      await remoteDataSource.submitAttendance(classId, studentStatuses);
      AppLogger.info('Successfully submitted attendance for class: $classId');
      return const Right(null);
    } on ServerException catch (e) {
      AppLogger.error('Server error submitting attendance: ${e.message}');
      return Left(
        ServerFailure(
          message: e.message,
          statusCode: e.statusCode,
        ),
      );
    } on NetworkException catch (e) {
      AppLogger.error('Network error submitting attendance: ${e.message}');
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      AppLogger.error('Unexpected error submitting attendance: $e');
      return Left(
        GenericFailure(message: 'Davomatni saqlashda xatolik yuz berdi'),
      );
    }
  }
}
