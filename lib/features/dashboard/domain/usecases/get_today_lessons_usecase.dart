import 'package:fpdart/fpdart.dart';
import 'package:aqlli_maktab/core/error/failures.dart';
import 'package:aqlli_maktab/core/usecase/usecase.dart';
import 'package:aqlli_maktab/features/dashboard/domain/entities/lesson_entity.dart';
import 'package:aqlli_maktab/features/dashboard/domain/repositories/teacher_repository.dart';

class GetTodayLessonsUseCase implements UseCase<List<LessonEntity>, NoParams> {
  final TeacherRepository repository;

  GetTodayLessonsUseCase(this.repository);

  @override
  Future<List<LessonEntity>> call(NoParams params) async {
    final result = await repository.getTodayLessons();
    return result.fold((failure) => [], (lessons) => lessons);
  }
}
