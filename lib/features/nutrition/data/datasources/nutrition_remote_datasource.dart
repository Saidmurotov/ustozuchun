import 'package:aqlli_maktab/core/logger/app_logger.dart';
import 'package:aqlli_maktab/features/nutrition/data/models/meal_submission_model.dart';
import 'package:aqlli_maktab/features/nutrition/domain/entities/nutrition_entities.dart';

abstract class NutritionRemoteDataSource {
  Future<MealSubmissionModel> uploadMeal(
    String studentId,
    String studentName,
    MealType mealType,
    String imagePath,
    String? comment,
  );

  Future<List<MealSubmissionModel>> getMealHistory(String studentId);

  Future<List<MealSubmissionModel>> getPendingSubmissions();

  Future<void> reviewMeal(String mealId, bool approve, String? rejectionReason);
}

class MockNutritionRemoteDataSourceImpl implements NutritionRemoteDataSource {
  // Mock data storage
  static final List<MealSubmissionModel> _allMeals = [
    MealSubmissionModel(
      modelId: '1',
      modelStudentId: 'student_001',
      modelStudentName: 'Aliyev Alisher',
      mealTypeString: 'Nonushta',
      timestampString: DateTime.now().subtract(Duration(days: 2)).toIso8601String(),
      modelImageUrl: 'https://via.placeholder.com/200?text=Nonushta',
      statusString: 'approved',
      modelComment: 'Chegara masala',
    ),
    MealSubmissionModel(
      modelId: '2',
      modelStudentId: 'student_001',
      modelStudentName: 'Aliyev Alisher',
      mealTypeString: 'Tushlik',
      timestampString: DateTime.now().subtract(Duration(days: 1)).toIso8601String(),
      modelImageUrl: 'https://via.placeholder.com/200?text=Tushlik',
      statusString: 'pending',
      modelComment: 'Plov va sabzavot',
    ),
    MealSubmissionModel(
      modelId: '3',
      modelStudentId: 'student_001',
      modelStudentName: 'Aliyev Alisher',
      mealTypeString: 'Kechki ovqat',
      timestampString: DateTime.now().subtract(Duration(hours: 4)).toIso8601String(),
      modelImageUrl: 'https://via.placeholder.com/200?text=Kechki',
      statusString: 'approved',
      modelComment: null,
    ),
    MealSubmissionModel(
      modelId: '4',
      modelStudentId: 'student_002',
      modelStudentName: 'Karimova Mehriban',
      mealTypeString: 'Nonushta',
      timestampString: DateTime.now().subtract(Duration(days: 1)).toIso8601String(),
      modelImageUrl: 'https://via.placeholder.com/200?text=Nonushta',
      statusString: 'rejected',
      modelComment: 'Qora non',
      modelRejectionReason: 'Taom sifati yomon',
    ),
    MealSubmissionModel(
      modelId: '5',
      modelStudentId: 'student_002',
      modelStudentName: 'Karimova Mehriban',
      mealTypeString: 'Tushlik',
      timestampString: DateTime.now().subtract(Duration(hours: 2)).toIso8601String(),
      modelImageUrl: 'https://via.placeholder.com/200?text=Tushlik',
      statusString: 'pending',
      modelComment: 'Sho\'rva va makaron',
    ),
    MealSubmissionModel(
      modelId: '6',
      modelStudentId: 'student_003',
      modelStudentName: 'Ismoilov Javohir',
      mealTypeString: 'Nonushta',
      timestampString: DateTime.now().subtract(Duration(days: 3)).toIso8601String(),
      modelImageUrl: 'https://via.placeholder.com/200?text=Nonushta',
      statusString: 'approved',
      modelComment: 'Tuxum va nonushta',
    ),
    MealSubmissionModel(
      modelId: '7',
      modelStudentId: 'student_003',
      modelStudentName: 'Ismoilov Javohir',
      mealTypeString: 'Tushlik',
      timestampString: DateTime.now().toIso8601String(),
      modelImageUrl: 'https://via.placeholder.com/200?text=Tushlik',
      statusString: 'pending',
      modelComment: 'Qo\'y go\'shti',
    ),
    MealSubmissionModel(
      modelId: '8',
      modelStudentId: 'student_004',
      modelStudentName: 'Salimova Zarina',
      mealTypeString: 'Kechki ovqat',
      timestampString: DateTime.now().subtract(Duration(hours: 12)).toIso8601String(),
      modelImageUrl: 'https://via.placeholder.com/200?text=Kechki',
      statusString: 'approved',
      modelComment: null,
    ),
    MealSubmissionModel(
      modelId: '9',
      modelStudentId: 'student_004',
      modelStudentName: 'Salimova Zarina',
      mealTypeString: 'Nonushta',
      timestampString: DateTime.now().subtract(Duration(days: 1)).toIso8601String(),
      modelImageUrl: 'https://via.placeholder.com/200?text=Nonushta',
      statusString: 'pending',
      modelComment: 'Kakao va lepinja',
    ),
    MealSubmissionModel(
      modelId: '10',
      modelStudentId: 'student_005',
      modelStudentName: 'Abdullayev Mirza',
      mealTypeString: 'Tushlik',
      timestampString: DateTime.now().subtract(Duration(minutes: 30)).toIso8601String(),
      modelImageUrl: 'https://via.placeholder.com/200?text=Tushlik',
      statusString: 'pending',
      modelComment: 'Kuriche va salat',
    ),
  ];

  @override
  Future<MealSubmissionModel> uploadMeal(
    String studentId,
    String studentName,
    MealType mealType,
    String imagePath,
    String? comment,
  ) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));

    AppLogger.info('Ovqat yuklash: $studentName, ${mealType.displayName}');

    final newMeal = MealSubmissionModel(
      modelId: 'meal_${DateTime.now().millisecondsSinceEpoch}',
      modelStudentId: studentId,
      modelStudentName: studentName,
      mealTypeString: mealType.displayName,
      timestampString: DateTime.now().toIso8601String(),
      modelImageUrl: 'https://via.placeholder.com/200?text=${mealType.displayName}',
      statusString: 'pending',
      modelComment: comment,
    );

    _allMeals.add(newMeal);
    return newMeal;
  }

  @override
  Future<List<MealSubmissionModel>> getMealHistory(String studentId) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    AppLogger.info('Ovqat tarixini olish: $studentId');

    final history = _allMeals
        .where((meal) => meal.modelStudentId == studentId)
        .toList()
        ..sort((a, b) => b.timestamp.compareTo(a.timestamp));

    return history;
  }

  @override
  Future<List<MealSubmissionModel>> getPendingSubmissions() async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    AppLogger.info('Kutilayotgan ovqatlarnini olish');

    final pending = _allMeals
        .where((meal) => meal.status == MealStatus.pending)
        .toList()
        ..sort((a, b) => b.timestamp.compareTo(a.timestamp));

    return pending;
  }

  @override
  Future<void> reviewMeal(
    String mealId,
    bool approve,
    String? rejectionReason,
  ) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    AppLogger.info('Ovqat ko\'rib chiqish: $mealId, Tasdiqlash: $approve');

    final mealIndex = _allMeals.indexWhere((meal) => meal.modelId == mealId);
    if (mealIndex != -1) {
      _allMeals[mealIndex] = _allMeals[mealIndex].copyWith(
        status: approve ? 'approved' : 'rejected',
        rejectionReason: rejectionReason,
      );
    }
  }
}
