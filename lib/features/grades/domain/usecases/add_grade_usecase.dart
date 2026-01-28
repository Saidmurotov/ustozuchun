import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:aqlli_maktab/core/error/failures.dart';
import 'package:aqlli_maktab/core/usecase/usecase.dart';
import 'package:aqlli_maktab/features/grades/domain/repositories/grades_repository.dart';

class AddGradeUseCase implements UseCase<void, AddGradeParams> {
  final GradesRepository repository;

  AddGradeUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(AddGradeParams params) async {
    return await repository.addGrade(
      studentId: params.studentId,
      subjectId: params.subjectId,
      gradeValue: params.gradeValue,
    );
  }
}

class AddGradeParams extends Equatable {
  final String studentId;
  final String subjectId;
  final double gradeValue;

  const AddGradeParams({
    required this.studentId,
    required this.subjectId,
    required this.gradeValue,
  });

  @override
  List<Object?> get props => [studentId, subjectId, gradeValue];
}
