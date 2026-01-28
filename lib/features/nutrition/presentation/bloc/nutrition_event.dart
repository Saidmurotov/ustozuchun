part of 'nutrition_bloc.dart';

sealed class NutritionEvent extends Equatable {
  const NutritionEvent();

  @override
  List<Object?> get props => [];
}

class UploadMealEvent extends NutritionEvent {
  final String studentId;
  final String studentName;
  final MealType mealType;
  final String imagePath;
  final String? comment;

  const UploadMealEvent({
    required this.studentId,
    required this.studentName,
    required this.mealType,
    required this.imagePath,
    this.comment,
  });

  @override
  List<Object?> get props => [studentId, studentName, mealType, imagePath, comment];
}

class FetchMealHistoryEvent extends NutritionEvent {
  final String studentId;

  const FetchMealHistoryEvent({required this.studentId});

  @override
  List<Object?> get props => [studentId];
}

class FetchPendingSubmissionsEvent extends NutritionEvent {
  const FetchPendingSubmissionsEvent();
}

class ReviewMealEvent extends NutritionEvent {
  final String mealId;
  final bool approve;
  final String? rejectionReason;

  const ReviewMealEvent({
    required this.mealId,
    required this.approve,
    this.rejectionReason,
  });

  @override
  List<Object?> get props => [mealId, approve, rejectionReason];
}
