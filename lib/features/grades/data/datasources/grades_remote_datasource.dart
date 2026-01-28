import 'package:aqlli_maktab/features/grades/data/models/student_grade_model.dart';

abstract class GradesRemoteDataSource {
  Future<List<StudentGradeModel>> getStudentGrades({
    required String classId,
    required String subjectId,
  });

  Future<void> addGrade({
    required String studentId,
    required String subjectId,
    required double gradeValue,
  });
}

class MockGradesRemoteDataSourceImpl implements GradesRemoteDataSource {
  @override
  Future<List<StudentGradeModel>> getStudentGrades({
    required String classId,
    required String subjectId,
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    return [
      StudentGradeModel(
        studentId: '1',
        studentName: 'Aliyev Alisher',
        avatarUrl: 'https://i.pravatar.cc/150?img=1',
        averageGrade: 4.5,
        gradeCount: 8,
      ),
      StudentGradeModel(
        studentId: '2',
        studentName: 'Karimova Mehriban',
        avatarUrl: 'https://i.pravatar.cc/150?img=2',
        averageGrade: 4.7,
        gradeCount: 9,
      ),
      StudentGradeModel(
        studentId: '3',
        studentName: 'Ismoilov Javohir',
        avatarUrl: 'https://i.pravatar.cc/150?img=3',
        averageGrade: 3.9,
        gradeCount: 7,
      ),
      StudentGradeModel(
        studentId: '4',
        studentName: 'Salimova Zarina',
        avatarUrl: 'https://i.pravatar.cc/150?img=4',
        averageGrade: 4.2,
        gradeCount: 8,
      ),
      StudentGradeModel(
        studentId: '5',
        studentName: 'Abdullayev Mirza',
        avatarUrl: 'https://i.pravatar.cc/150?img=5',
        averageGrade: 4.8,
        gradeCount: 10,
      ),
      StudentGradeModel(
        studentId: '6',
        studentName: 'Rahimova Nodira',
        avatarUrl: 'https://i.pravatar.cc/150?img=6',
        averageGrade: 4.1,
        gradeCount: 7,
      ),
      StudentGradeModel(
        studentId: '7',
        studentName: 'Qodirov Asad',
        avatarUrl: 'https://i.pravatar.cc/150?img=7',
        averageGrade: 3.8,
        gradeCount: 6,
      ),
      StudentGradeModel(
        studentId: '8',
        studentName: 'Hasanova Laylo',
        avatarUrl: 'https://i.pravatar.cc/150?img=8',
        averageGrade: 4.6,
        gradeCount: 9,
      ),
      StudentGradeModel(
        studentId: '9',
        studentName: 'Nazarov Dilshod',
        avatarUrl: 'https://i.pravatar.cc/150?img=9',
        averageGrade: 4.3,
        gradeCount: 8,
      ),
      StudentGradeModel(
        studentId: '10',
        studentName: 'Shodmonova Gulnoza',
        avatarUrl: 'https://i.pravatar.cc/150?img=10',
        averageGrade: 4.9,
        gradeCount: 11,
      ),
    ];
  }

  @override
  Future<void> addGrade({
    required String studentId,
    required String subjectId,
    required double gradeValue,
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    // In mock, we just return success
  }
}
