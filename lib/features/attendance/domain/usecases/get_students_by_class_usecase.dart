import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:aqlli_maktab/core/error/failures.dart';
import 'package:aqlli_maktab/core/usecase/usecase.dart';
import 'package:aqlli_maktab/features/attendance/domain/entities/student_entity.dart';
import 'package:aqlli_maktab/features/attendance/domain/repositories/attendance_repository.dart';

class GetStudentsByClassUseCase
    implements UseCase<List<StudentEntity>, GetStudentsByClassParams> {
  final AttendanceRepository repository;

  GetStudentsByClassUseCase(this.repository);

  @override
  Future<List<StudentEntity>> call(GetStudentsByClassParams params) async {
    final result = await repository.getStudentsByClass(params.classId);
    return result.fold((failure) => [], (students) => students);
  }
}

class GetStudentsByClassParams extends Equatable {
  final String classId;

  const GetStudentsByClassParams({required this.classId});

  @override
  List<Object?> get props => [classId];
}
