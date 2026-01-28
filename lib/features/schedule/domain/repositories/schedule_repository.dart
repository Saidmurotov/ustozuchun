import 'package:fpdart/fpdart.dart';
import 'package:aqlli_maktab/core/error/failures.dart';
import 'package:aqlli_maktab/features/schedule/domain/entities/schedule_entity.dart';

abstract class ScheduleRepository {
  Future<Either<Failure, List<ScheduleEntity>>> getWeeklySchedule();
}
