import 'package:aqlli_maktab/features/schedule/data/models/schedule_model.dart';
import 'package:aqlli_maktab/features/schedule/data/models/schedule_lesson_model.dart';

abstract class ScheduleRemoteDataSource {
  Future<List<ScheduleModel>> getWeeklySchedule();
}

class MockScheduleRemoteDataSourceImpl implements ScheduleRemoteDataSource {
  @override
  Future<List<ScheduleModel>> getWeeklySchedule() async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    return [
      // Monday
      ScheduleModel(
        dayOfWeek: 'Du',
        lessons: [
          ScheduleLessonModel(
            id: '1',
            subjectName: 'Matematika',
            startTime: '08:30',
            room: '101',
            classGroup: '7-A',
            duration: 45,
          ),
          ScheduleLessonModel(
            id: '2',
            subjectName: 'Fizika',
            startTime: '09:25',
            room: '102',
            classGroup: '7-A',
            duration: 45,
          ),
          ScheduleLessonModel(
            id: '3',
            subjectName: 'Ingliz tili',
            startTime: '10:20',
            room: '103',
            classGroup: '7-A',
            duration: 40,
          ),
          ScheduleLessonModel(
            id: '4',
            subjectName: 'Biologija',
            startTime: '11:10',
            room: '104',
            classGroup: '7-A',
            duration: 45,
          ),
        ],
      ),
      // Tuesday
      ScheduleModel(
        dayOfWeek: 'Se',
        lessons: [
          ScheduleLessonModel(
            id: '5',
            subjectName: 'Ingliz tili',
            startTime: '08:30',
            room: '103',
            classGroup: '7-A',
            duration: 40,
          ),
          ScheduleLessonModel(
            id: '6',
            subjectName: 'Tarix',
            startTime: '09:25',
            room: '105',
            classGroup: '7-A',
            duration: 45,
          ),
          ScheduleLessonModel(
            id: '7',
            subjectName: 'Matematika',
            startTime: '10:20',
            room: '101',
            classGroup: '7-A',
            duration: 45,
          ),
          ScheduleLessonModel(
            id: '8',
            subjectName: 'Jismoniy tarbiya',
            startTime: '11:10',
            room: 'Zal',
            classGroup: '7-A',
            duration: 45,
          ),
        ],
      ),
      // Wednesday
      ScheduleModel(
        dayOfWeek: 'Ch',
        lessons: [
          ScheduleLessonModel(
            id: '9',
            subjectName: 'Fizika',
            startTime: '08:30',
            room: '102',
            classGroup: '7-A',
            duration: 45,
          ),
          ScheduleLessonModel(
            id: '10',
            subjectName: 'Kimyo',
            startTime: '09:25',
            room: '106',
            classGroup: '7-A',
            duration: 45,
          ),
          ScheduleLessonModel(
            id: '11',
            subjectName: 'Informatika',
            startTime: '10:20',
            room: '107',
            classGroup: '7-A',
            duration: 45,
          ),
          ScheduleLessonModel(
            id: '12',
            subjectName: 'San\'at',
            startTime: '11:10',
            room: '108',
            classGroup: '7-A',
            duration: 45,
          ),
        ],
      ),
      // Thursday
      ScheduleModel(
        dayOfWeek: 'Pa',
        lessons: [
          ScheduleLessonModel(
            id: '13',
            subjectName: 'Matematika',
            startTime: '08:30',
            room: '101',
            classGroup: '7-A',
            duration: 45,
          ),
          ScheduleLessonModel(
            id: '14',
            subjectName: 'Biologija',
            startTime: '09:25',
            room: '104',
            classGroup: '7-A',
            duration: 45,
          ),
          ScheduleLessonModel(
            id: '15',
            subjectName: 'O\'zbek tili',
            startTime: '10:20',
            room: '109',
            classGroup: '7-A',
            duration: 45,
          ),
          ScheduleLessonModel(
            id: '16',
            subjectName: 'Juga kuni',
            startTime: '11:10',
            room: '101',
            classGroup: '7-A',
            duration: 10,
          ),
        ],
      ),
      // Friday
      ScheduleModel(
        dayOfWeek: 'Ju',
        lessons: [
          ScheduleLessonModel(
            id: '17',
            subjectName: 'Ingliz tili',
            startTime: '08:30',
            room: '103',
            classGroup: '7-A',
            duration: 40,
          ),
          ScheduleLessonModel(
            id: '18',
            subjectName: 'Jismoniy tarbiya',
            startTime: '09:25',
            room: 'Zal',
            classGroup: '7-A',
            duration: 45,
          ),
          ScheduleLessonModel(
            id: '19',
            subjectName: 'Informatika',
            startTime: '10:20',
            room: '107',
            classGroup: '7-A',
            duration: 45,
          ),
        ],
      ),
      // Saturday
      ScheduleModel(
        dayOfWeek: 'Sh',
        lessons: [
          ScheduleLessonModel(
            id: '20',
            subjectName: 'Matematika',
            startTime: '08:30',
            room: '101',
            classGroup: '7-A',
            duration: 45,
          ),
          ScheduleLessonModel(
            id: '21',
            subjectName: 'Ingliz tili',
            startTime: '09:25',
            room: '103',
            classGroup: '7-A',
            duration: 40,
          ),
          ScheduleLessonModel(
            id: '22',
            subjectName: 'Fizika',
            startTime: '10:20',
            room: '102',
            classGroup: '7-A',
            duration: 45,
          ),
        ],
      ),
    ];
  }
}
