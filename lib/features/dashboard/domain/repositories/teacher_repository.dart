import 'package:fpdart/fpdart.dart';
import 'package:aqlli_maktab/core/error/failures.dart';
import 'package:aqlli_maktab/features/dashboard/domain/entities/lesson_entity.dart';
import 'package:aqlli_maktab/features/dashboard/domain/entities/pending_task_entity.dart';

abstract class TeacherRepository {
  Future<Either<Failure, List<LessonEntity>>> getTodayLessons();

  Future<Either<Failure, List<PendingTaskEntity>>> getPendingTasks();
}
