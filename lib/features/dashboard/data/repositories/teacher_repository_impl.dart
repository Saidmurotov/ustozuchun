import 'package:fpdart/fpdart.dart';
import 'package:aqlli_maktab/core/error/exceptions.dart';
import 'package:aqlli_maktab/core/error/failures.dart';
import 'package:aqlli_maktab/core/utils/logger.dart';
import 'package:aqlli_maktab/features/dashboard/data/datasources/teacher_remote_datasource.dart';
import 'package:aqlli_maktab/features/dashboard/domain/entities/lesson_entity.dart';
import 'package:aqlli_maktab/features/dashboard/domain/entities/pending_task_entity.dart';
import 'package:aqlli_maktab/features/dashboard/domain/repositories/teacher_repository.dart';

class TeacherRepositoryImpl implements TeacherRepository {
  final TeacherRemoteDataSource remoteDataSource;

  TeacherRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<LessonEntity>>> getTodayLessons() async {
    try {
      final lessons = await remoteDataSource.getTodayLessons();
      AppLogger.info('Successfully fetched today\'s lessons: ${lessons.length}');
      return Right(lessons);
    } on ServerException catch (e) {
      AppLogger.error('Server error fetching lessons: ${e.message}');
      return Left(
        ServerFailure(
          message: e.message,
          statusCode: e.statusCode,
        ),
      );
    } on NetworkException catch (e) {
      AppLogger.error('Network error fetching lessons: ${e.message}');
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      AppLogger.error('Unexpected error fetching lessons: $e');
      return Left(GenericFailure(message: 'Darslarni yuklashda xatolik yuz berdi'));
    }
  }

  @override
  Future<Either<Failure, List<PendingTaskEntity>>> getPendingTasks() async {
    try {
      final tasks = await remoteDataSource.getPendingTasks();
      AppLogger.info('Successfully fetched pending tasks: ${tasks.length}');
      return Right(tasks);
    } on ServerException catch (e) {
      AppLogger.error('Server error fetching tasks: ${e.message}');
      return Left(
        ServerFailure(
          message: e.message,
          statusCode: e.statusCode,
        ),
      );
    } on NetworkException catch (e) {
      AppLogger.error('Network error fetching tasks: ${e.message}');
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      AppLogger.error('Unexpected error fetching tasks: $e');
      return Left(GenericFailure(message: 'Vazifalarni yuklashda xatolik yuz berdi'));
    }
  }
}
