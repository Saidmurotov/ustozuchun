import 'package:fpdart/fpdart.dart';
import 'package:aqlli_maktab/core/error/failures.dart';
import 'package:aqlli_maktab/core/usecase/usecase.dart';
import 'package:aqlli_maktab/features/schedule/domain/entities/schedule_entity.dart';
import 'package:aqlli_maktab/features/schedule/domain/repositories/schedule_repository.dart';

class GetWeeklyScheduleUseCase implements UseCase<List<ScheduleEntity>, NoParams> {
  final ScheduleRepository repository;

  GetWeeklyScheduleUseCase(this.repository);

  @override
  Future<List<ScheduleEntity>> call(NoParams params) async {
    final result = await repository.getWeeklySchedule();
    return result.fold((failure) => [], (schedules) => schedules);
  }
}
