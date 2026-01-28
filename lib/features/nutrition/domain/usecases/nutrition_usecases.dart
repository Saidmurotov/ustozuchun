import 'package:fpdart/fpdart.dart';
import 'package:aqlli_maktab/core/error/failure.dart';
import 'package:aqlli_maktab/core/usecase/usecase.dart';
import '../entities/nutrition_entities.dart';
import '../repositories/nutrition_repository.dart';

class UploadMealUseCase implements UseCase<MealSubmissionEntity, UploadMealParams> {
  final NutritionRepository repository;

  UploadMealUseCase(this.repository);

  @override
  Future<Either<Failure, MealSubmissionEntity>> call(UploadMealParams params) async {
    return await repository.uploadMeal(
      params.studentId,
      params.studentName,
      params.mealType,
      params.imagePath,
      params.comment,
    );
  }
}

class UploadMealParams {
  final String studentId;
  final String studentName;
  final MealType mealType;
  final String imagePath;
  final String? comment;

  UploadMealParams({
    required this.studentId,
    required this.studentName,
    required this.mealType,
    required this.imagePath,
    this.comment,
  });
}

class GetMealHistoryUseCase implements UseCase<List<MealSubmissionEntity>, GetMealHistoryParams> {
  final NutritionRepository repository;

  GetMealHistoryUseCase(this.repository);

  @override
  Future<List<MealSubmissionEntity>> call(GetMealHistoryParams params) async {
    final result = await repository.getMealHistory(params.studentId);
    return result.fold((failure) => [], (meals) => meals);
  }
}

class GetMealHistoryParams {
  final String studentId;

  GetMealHistoryParams({required this.studentId});
}

class GetPendingSubmissionsUseCase implements UseCase<List<MealSubmissionEntity>, NoParams> {
  final NutritionRepository repository;

  GetPendingSubmissionsUseCase(this.repository);

  @override
  Future<List<MealSubmissionEntity>> call(NoParams params) async {
    final result = await repository.getPendingSubmissions();
    return result.fold((failure) => [], (meals) => meals);
  }
}

class ReviewMealUseCase implements UseCase<void, ReviewMealParams> {
  final NutritionRepository repository;

  ReviewMealUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(ReviewMealParams params) async {
    return await repository.reviewMeal(
      params.mealId,
      params.approve,
      params.rejectionReason,
    );
  }
}

class ReviewMealParams {
  final String mealId;
  final bool approve;
  final String? rejectionReason;

  ReviewMealParams({
    required this.mealId,
    required this.approve,
    this.rejectionReason,
  });
}
