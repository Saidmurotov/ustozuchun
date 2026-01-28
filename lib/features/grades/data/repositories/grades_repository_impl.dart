import 'package:fpdart/fpdart.dart';
import 'package:aqlli_maktab/core/error/exceptions.dart';
import 'package:aqlli_maktab/core/error/failures.dart';
import 'package:aqlli_maktab/core/utils/logger.dart';
import 'package:aqlli_maktab/features/grades/data/datasources/grades_remote_datasource.dart';
import 'package:aqlli_maktab/features/grades/domain/entities/grade_entity.dart';
import 'package:aqlli_maktab/features/grades/domain/repositories/grades_repository.dart';

class GradesRepositoryImpl implements GradesRepository {
  final GradesRemoteDataSource remoteDataSource;

  GradesRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<StudentGradeEntity>>> getStudentGrades({
    required String classId,
    required String subjectId,
  }) async {
    try {
      final grades = await remoteDataSource.getStudentGrades(
        classId: classId,
        subjectId: subjectId,
      );
      AppLogger.info('Successfully fetched student grades: ${grades.length}');
      return Right(grades);
    } on ServerException catch (e) {
      AppLogger.error('Server error fetching grades: ${e.message}');
      return Left(
        ServerFailure(
          message: e.message,
          statusCode: e.statusCode,
        ),
      );
    } on NetworkException catch (e) {
      AppLogger.error('Network error fetching grades: ${e.message}');
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      AppLogger.error('Unexpected error fetching grades: $e');
      return Left(GenericFailure(message: 'Bahorni yuklashda xatolik yuz berdi'));
    }
  }

  @override
  Future<Either<Failure, void>> addGrade({
    required String studentId,
    required String subjectId,
    required double gradeValue,
  }) async {
    try {
      await remoteDataSource.addGrade(
        studentId: studentId,
        subjectId: subjectId,
        gradeValue: gradeValue,
      );
      AppLogger.info('Successfully added grade for student: $studentId');
      return const Right(null);
    } on ServerException catch (e) {
      AppLogger.error('Server error adding grade: ${e.message}');
      return Left(
        ServerFailure(
          message: e.message,
          statusCode: e.statusCode,
        ),
      );
    } on NetworkException catch (e) {
      AppLogger.error('Network error adding grade: ${e.message}');
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      AppLogger.error('Unexpected error adding grade: $e');
      return Left(GenericFailure(message: 'Bahorni saqlashda xatolik yuz berdi'));
    }
  }
}
