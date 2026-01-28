import 'package:aqlli_maktab/features/attendance/data/models/student_model.dart';

abstract class AttendanceRemoteDataSource {
  Future<List<StudentModel>> getStudentsByClass(String classId);

  Future<void> submitAttendance(
    String classId,
    Map<String, String> studentStatuses,
  );
}

class MockAttendanceRemoteDataSourceImpl implements AttendanceRemoteDataSource {
  @override
  Future<List<StudentModel>> getStudentsByClass(String classId) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    return [
      StudentModel(
        id: '1',
        fullName: 'Aliyev Alisher',
        avatarUrl: 'https://i.pravatar.cc/150?img=1',
        attendanceStatus: 'none',
      ),
      StudentModel(
        id: '2',
        fullName: 'Karimova Mehriban',
        avatarUrl: 'https://i.pravatar.cc/150?img=2',
        attendanceStatus: 'none',
      ),
      StudentModel(
        id: '3',
        fullName: 'Ismoilov Javohir',
        avatarUrl: 'https://i.pravatar.cc/150?img=3',
        attendanceStatus: 'none',
      ),
      StudentModel(
        id: '4',
        fullName: 'Salimova Zarina',
        avatarUrl: 'https://i.pravatar.cc/150?img=4',
        attendanceStatus: 'none',
      ),
      StudentModel(
        id: '5',
        fullName: 'Abdullayev Mirza',
        avatarUrl: 'https://i.pravatar.cc/150?img=5',
        attendanceStatus: 'none',
      ),
      StudentModel(
        id: '6',
        fullName: 'Rahimova Nodira',
        avatarUrl: 'https://i.pravatar.cc/150?img=6',
        attendanceStatus: 'none',
      ),
      StudentModel(
        id: '7',
        fullName: 'Qodirov Asad',
        avatarUrl: 'https://i.pravatar.cc/150?img=7',
        attendanceStatus: 'none',
      ),
      StudentModel(
        id: '8',
        fullName: 'Hasanova Laylo',
        avatarUrl: 'https://i.pravatar.cc/150?img=8',
        attendanceStatus: 'none',
      ),
      StudentModel(
        id: '9',
        fullName: 'Nazarov Dilshod',
        avatarUrl: 'https://i.pravatar.cc/150?img=9',
        attendanceStatus: 'none',
      ),
      StudentModel(
        id: '10',
        fullName: 'Shodmonova Gulnoza',
        avatarUrl: 'https://i.pravatar.cc/150?img=10',
        attendanceStatus: 'none',
      ),
      StudentModel(
        id: '11',
        fullName: 'Murodov Ilyos',
        avatarUrl: 'https://i.pravatar.cc/150?img=11',
        attendanceStatus: 'none',
      ),
      StudentModel(
        id: '12',
        fullName: 'Xodjaeva Malika',
        avatarUrl: 'https://i.pravatar.cc/150?img=12',
        attendanceStatus: 'none',
      ),
      StudentModel(
        id: '13',
        fullName: 'Isrofilov Dovud',
        avatarUrl: 'https://i.pravatar.cc/150?img=13',
        attendanceStatus: 'none',
      ),
      StudentModel(
        id: '14',
        fullName: 'Rasulov Shoxrux',
        avatarUrl: 'https://i.pravatar.cc/150?img=14',
        attendanceStatus: 'none',
      ),
      StudentModel(
        id: '15',
        fullName: 'Rustamova Ozoda',
        avatarUrl: 'https://i.pravatar.cc/150?img=15',
        attendanceStatus: 'none',
      ),
      StudentModel(
        id: '16',
        fullName: 'Turayev Rustam',
        avatarUrl: 'https://i.pravatar.cc/150?img=16',
        attendanceStatus: 'none',
      ),
      StudentModel(
        id: '17',
        fullName: 'Sultonova Yasmin',
        avatarUrl: 'https://i.pravatar.cc/150?img=17',
        attendanceStatus: 'none',
      ),
      StudentModel(
        id: '18',
        fullName: 'Habibullo NUR',
        avatarUrl: 'https://i.pravatar.cc/150?img=18',
        attendanceStatus: 'none',
      ),
      StudentModel(
        id: '19',
        fullName: 'Farmonova Sugd',
        avatarUrl: 'https://i.pravatar.cc/150?img=19',
        attendanceStatus: 'none',
      ),
      StudentModel(
        id: '20',
        fullName: 'Raximboyev Orol',
        avatarUrl: 'https://i.pravatar.cc/150?img=20',
        attendanceStatus: 'none',
      ),
      StudentModel(
        id: '21',
        fullName: 'Usmonova Gulbahor',
        avatarUrl: 'https://i.pravatar.cc/150?img=21',
        attendanceStatus: 'none',
      ),
      StudentModel(
        id: '22',
        fullName: 'Mirzoev Doniyor',
        avatarUrl: 'https://i.pravatar.cc/150?img=22',
        attendanceStatus: 'none',
      ),
      StudentModel(
        id: '23',
        fullName: 'Holova Marvarid',
        avatarUrl: 'https://i.pravatar.cc/150?img=23',
        attendanceStatus: 'none',
      ),
      StudentModel(
        id: '24',
        fullName: 'Ermilov Eldar',
        avatarUrl: 'https://i.pravatar.cc/150?img=24',
        attendanceStatus: 'none',
      ),
      StudentModel(
        id: '25',
        fullName: 'Sharipova Farida',
        avatarUrl: 'https://i.pravatar.cc/150?img=25',
        attendanceStatus: 'none',
      ),
      StudentModel(
        id: '26',
        fullName: 'Zoirova Mohira',
        avatarUrl: 'https://i.pravatar.cc/150?img=26',
        attendanceStatus: 'none',
      ),
    ];
  }

  @override
  Future<void> submitAttendance(
    String classId,
    Map<String, String> studentStatuses,
  ) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    // In mock, we just return success
  }
}
