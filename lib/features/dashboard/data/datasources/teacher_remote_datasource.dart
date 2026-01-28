import 'package:aqlli_maktab/features/dashboard/data/models/lesson_model.dart';
import 'package:aqlli_maktab/features/dashboard/data/models/pending_task_model.dart';

abstract class TeacherRemoteDataSource {
  Future<List<LessonModel>> getTodayLessons();

  Future<List<PendingTaskModel>> getPendingTasks();
}

class MockTeacherRemoteDataSourceImpl implements TeacherRemoteDataSource {
  @override
  Future<List<LessonModel>> getTodayLessons() async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    return [
      LessonModel(
        id: '1',
        subjectName: 'Matematika',
        startTime: '08:30',
        room: '101',
        classGroup: '7-A',
        duration: 45,
      ),
      LessonModel(
        id: '2',
        subjectName: 'Fizika',
        startTime: '09:25',
        room: '102',
        classGroup: '8-B',
        duration: 45,
      ),
      LessonModel(
        id: '3',
        subjectName: 'Ingliz tili',
        startTime: '10:20',
        room: '103',
        classGroup: '9-A',
        duration: 40,
      ),
    ];
  }

  @override
  Future<List<PendingTaskModel>> getPendingTasks() async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    return [
      PendingTaskModel(
        id: '1',
        title: 'Imtihonni tekshirish',
        count: 12,
      ),
      PendingTaskModel(
        id: '2',
        title: 'Vazifalarni qayta ko\'rish',
        count: 8,
      ),
      PendingTaskModel(
        id: '3',
        title: 'Ota-onalar uchun xabar',
        count: 5,
      ),
    ];
  }
}
