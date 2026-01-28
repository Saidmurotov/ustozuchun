import 'package:fpdart/fpdart.dart';
import 'package:aqlli_maktab/core/error/failures.dart';
import 'package:aqlli_maktab/core/usecase/usecase.dart';
import 'package:aqlli_maktab/features/dashboard/domain/entities/pending_task_entity.dart';
import 'package:aqlli_maktab/features/dashboard/domain/repositories/teacher_repository.dart';

class GetPendingTasksUseCase implements UseCase<List<PendingTaskEntity>, NoParams> {
  final TeacherRepository repository;

  GetPendingTasksUseCase(this.repository);

  @override
  Future<List<PendingTaskEntity>> call(NoParams params) async {
    final result = await repository.getPendingTasks();
    return result.fold((failure) => [], (tasks) => tasks);
  }
}
