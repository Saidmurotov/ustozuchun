import 'package:fpdart/fpdart.dart';
import 'package:aqlli_maktab/core/error/failure.dart';
import 'nutrition_entities.dart';

abstract class NutritionRepository {
  Future<Either<Failure, MealSubmissionEntity>> uploadMeal(
    String studentId,
    String studentName,
    String mealType,
    String imagePath,
    String? comment,
  );

  Future<Either<Failure, List<MealSubmissionEntity>>> getMealHistory(String studentId);

  Future<Either<Failure, List<MealSubmissionEntity>>> getPendingSubmissions();

  Future<Either<Failure, void>> reviewMeal(
    String mealId,
    bool approve,
    String? rejectionReason,
  );
}
