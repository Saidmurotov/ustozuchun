import 'package:fpdart/fpdart.dart';
import 'package:aqlli_maktab/core/error/failures.dart';
import 'package:aqlli_maktab/features/grades/domain/entities/grade_entity.dart';

abstract class GradesRepository {
  Future<Either<Failure, List<StudentGradeEntity>>> getStudentGrades({
    required String classId,
    required String subjectId,
  });

  Future<Either<Failure, void>> addGrade({
    required String studentId,
    required String subjectId,
    required double gradeValue,
  });
}
