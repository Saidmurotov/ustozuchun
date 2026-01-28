import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:aqlli_maktab/core/error/failures.dart';
import 'package:aqlli_maktab/core/usecase/usecase.dart';
import 'package:aqlli_maktab/features/grades/domain/entities/grade_entity.dart';
import 'package:aqlli_maktab/features/grades/domain/repositories/grades_repository.dart';

class GetStudentGradesUseCase
    implements UseCase<List<StudentGradeEntity>, GetStudentGradesParams> {
  final GradesRepository repository;

  GetStudentGradesUseCase(this.repository);

  @override
  Future<List<StudentGradeEntity>> call(GetStudentGradesParams params) async {
    final result = await repository.getStudentGrades(
      classId: params.classId,
      subjectId: params.subjectId,
    );
    return result.fold((failure) => [], (grades) => grades);
  }
}

class GetStudentGradesParams extends Equatable {
  final String classId;
  final String subjectId;

  const GetStudentGradesParams({
    required this.classId,
    required this.subjectId,
  });

  @override
  List<Object?> get props => [classId, subjectId];
}
