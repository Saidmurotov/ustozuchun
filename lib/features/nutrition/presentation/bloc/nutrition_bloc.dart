import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:aqlli_maktab/core/logger/app_logger.dart';
import 'package:aqlli_maktab/features/nutrition/domain/entities/nutrition_entities.dart';
import 'package:aqlli_maktab/features/nutrition/domain/usecases/nutrition_usecases.dart';

part 'nutrition_event.dart';
part 'nutrition_state.dart';

class NutritionBloc extends Bloc<NutritionEvent, NutritionState> {
  final UploadMealUseCase uploadMealUseCase;
  final GetMealHistoryUseCase getMealHistoryUseCase;
  final GetPendingSubmissionsUseCase getPendingSubmissionsUseCase;
  final ReviewMealUseCase reviewMealUseCase;

  NutritionBloc({
    required this.uploadMealUseCase,
    required this.getMealHistoryUseCase,
    required this.getPendingSubmissionsUseCase,
    required this.reviewMealUseCase,
  }) : super(const NutritionInitial()) {
    on<UploadMealEvent>(_onUploadMeal);
    on<FetchMealHistoryEvent>(_onFetchMealHistory);
    on<FetchPendingSubmissionsEvent>(_onFetchPendingSubmissions);
    on<ReviewMealEvent>(_onReviewMeal);
  }

  Future<void> _onUploadMeal(
    UploadMealEvent event,
    Emitter<NutritionState> emit,
  ) async {
    emit(const NutritionLoading());
    AppLogger.info('Ovqat yuklash boshlanmoqda');

    final result = await uploadMealUseCase(
      UploadMealParams(
        studentId: event.studentId,
        studentName: event.studentName,
        mealType: event.mealType,
        imagePath: event.imagePath,
        comment: event.comment,
      ),
    );

    result.fold(
      (failure) {
        AppLogger.error('Ovqat yuklash xatosi: ${failure.message}');
        emit(NutritionFailure(message: failure.message));
      },
      (meal) {
        AppLogger.info('Ovqat muvaffaqiyatli yuklandi');
        emit(MealUploadedState(meal: meal));
      },
    );
  }

  Future<void> _onFetchMealHistory(
    FetchMealHistoryEvent event,
    Emitter<NutritionState> emit,
  ) async {
    emit(const NutritionLoading());
    AppLogger.info('Ovqat tarixini yuklash: ${event.studentId}');

    final result = await getMealHistoryUseCase(
      GetMealHistoryParams(studentId: event.studentId),
    );

    result.fold(
      (failure) {
        AppLogger.error('Ovqat tarixini yuklash xatosi: ${failure.message}');
        emit(NutritionFailure(message: failure.message));
      },
      (meals) {
        AppLogger.info('Ovqat tarixi yuklandi: ${meals.length} ta ovqat');
        emit(MealHistoryLoadedState(meals: meals));
      },
    );
  }

  Future<void> _onFetchPendingSubmissions(
    FetchPendingSubmissionsEvent event,
    Emitter<NutritionState> emit,
  ) async {
    emit(const NutritionLoading());
    AppLogger.info('Kutilayotgan ovqatlarnini yuklash');

    final result = await getPendingSubmissionsUseCase(NoParams());

    result.fold(
      (failure) {
        AppLogger.error('Kutilayotgan ovqatlarnini yuklash xatosi: ${failure.message}');
        emit(NutritionFailure(message: failure.message));
      },
      (meals) {
        AppLogger.info('Kutilayotgan ovqatlar yuklandi: ${meals.length} ta ovqat');
        emit(PendingSubmissionsLoadedState(meals: meals));
      },
    );
  }

  Future<void> _onReviewMeal(
    ReviewMealEvent event,
    Emitter<NutritionState> emit,
  ) async {
    AppLogger.info('Ovqat ko\'rib chiqish: ${event.mealId}');

    final result = await reviewMealUseCase(
      ReviewMealParams(
        mealId: event.mealId,
        approve: event.approve,
        rejectionReason: event.rejectionReason,
      ),
    );

    result.fold(
      (failure) {
        AppLogger.error('Ovqat ko\'rib chiqish xatosi: ${failure.message}');
        emit(NutritionFailure(message: failure.message));
      },
      (_) {
        AppLogger.info('Ovqat ko\'rib chiqildi');
        // Refresh pending submissions after review
        add(const FetchPendingSubmissionsEvent());
      },
    );
  }
}
