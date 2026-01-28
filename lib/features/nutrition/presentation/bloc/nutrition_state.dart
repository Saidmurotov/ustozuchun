part of 'nutrition_bloc.dart';

sealed class NutritionState extends Equatable {
  const NutritionState();

  @override
  List<Object?> get props => [];
}

class NutritionInitial extends NutritionState {
  const NutritionInitial();
}

class NutritionLoading extends NutritionState {
  const NutritionLoading();
}

class MealUploadedState extends NutritionState {
  final MealSubmissionEntity meal;

  const MealUploadedState({required this.meal});

  @override
  List<Object?> get props => [meal];
}

class MealHistoryLoadedState extends NutritionState {
  final List<MealSubmissionEntity> meals;

  const MealHistoryLoadedState({required this.meals});

  @override
  List<Object?> get props => [meals];
}

class PendingSubmissionsLoadedState extends NutritionState {
  final List<MealSubmissionEntity> meals;

  const PendingSubmissionsLoadedState({required this.meals});

  @override
  List<Object?> get props => [meals];
}

class NutritionFailure extends NutritionState {
  final String message;

  const NutritionFailure({required this.message});

  @override
  List<Object?> get props => [message];
}
