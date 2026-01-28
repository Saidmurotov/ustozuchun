import 'package:fpdart/fpdart.dart';
import 'package:aqlli_maktab/core/error/exceptions.dart';
import 'package:aqlli_maktab/core/error/failures.dart';
import 'package:aqlli_maktab/core/utils/logger.dart';
import 'package:aqlli_maktab/features/schedule/data/datasources/schedule_remote_datasource.dart';
import 'package:aqlli_maktab/features/schedule/domain/entities/schedule_entity.dart';
import 'package:aqlli_maktab/features/schedule/domain/repositories/schedule_repository.dart';

class ScheduleRepositoryImpl implements ScheduleRepository {
  final ScheduleRemoteDataSource remoteDataSource;

  ScheduleRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<ScheduleEntity>>> getWeeklySchedule() async {
    try {
      final schedules = await remoteDataSource.getWeeklySchedule();
      AppLogger.info('Successfully fetched weekly schedule: ${schedules.length} days');
      return Right(schedules);
    } on ServerException catch (e) {
      AppLogger.error('Server error fetching schedule: ${e.message}');
      return Left(
        ServerFailure(
          message: e.message,
          statusCode: e.statusCode,
        ),
      );
    } on NetworkException catch (e) {
      AppLogger.error('Network error fetching schedule: ${e.message}');
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      AppLogger.error('Unexpected error fetching schedule: $e');
      return Left(GenericFailure(message: 'Jadalani yuklashda xatolik yuz berdi'));
    }
  }
}
