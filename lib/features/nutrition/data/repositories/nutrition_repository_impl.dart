import 'package:fpdart/fpdart.dart';
import 'package:aqlli_maktab/core/error/failure.dart';
import 'package:aqlli_maktab/core/logger/app_logger.dart';
import 'package:aqlli_maktab/features/nutrition/data/datasources/nutrition_remote_datasource.dart';
import 'package:aqlli_maktab/features/nutrition/domain/entities/nutrition_entities.dart';
import 'package:aqlli_maktab/features/nutrition/domain/repositories/nutrition_repository.dart';

class NutritionRepositoryImpl implements NutritionRepository {
  final NutritionRemoteDataSource remoteDataSource;

  NutritionRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, MealSubmissionEntity>> uploadMeal(
    String studentId,
    String studentName,
    MealType mealType,
    String imagePath,
    String? comment,
  ) async {
    try {
      AppLogger.info('Ovqat yuklash boshlanmoqda: $studentName');
      final result = await remoteDataSource.uploadMeal(
        studentId,
        studentName,
        mealType,
        imagePath,
        comment,
      );
      return Right(result);
    } catch (e) {
      AppLogger.error('Ovqat yuklash xatosi: $e');
      return Left(
        Failure(message: 'Ovqat yuklashda xatolik yuz berdi'),
      );
    }
  }

  @override
  Future<Either<Failure, List<MealSubmissionEntity>>> getMealHistory(
    String studentId,
  ) async {
    try {
      AppLogger.info('Ovqat tarixini yuklash: $studentId');
      final result = await remoteDataSource.getMealHistory(studentId);
      return Right(result);
    } catch (e) {
      AppLogger.error('Ovqat tarixini yuklash xatosi: $e');
      return Left(
        Failure(message: 'Tarixni yuklashda xatolik yuz berdi'),
      );
    }
  }

  @override
  Future<Either<Failure, List<MealSubmissionEntity>>> getPendingSubmissions() async {
    try {
      AppLogger.info('Kutilayotgan ovqatlarnini yuklash');
      final result = await remoteDataSource.getPendingSubmissions();
      return Right(result);
    } catch (e) {
      AppLogger.error('Kutilayotgan ovqatlarnini yuklash xatosi: $e');
      return Left(
        Failure(message: 'Ovqatlarnini yuklashda xatolik yuz berdi'),
      );
    }
  }

  @override
  Future<Either<Failure, void>> reviewMeal(
    String mealId,
    bool approve,
    String? rejectionReason,
  ) async {
    try {
      AppLogger.info('Ovqat ko\'rib chiqish: $mealId');
      await remoteDataSource.reviewMeal(mealId, approve, rejectionReason);
      return const Right(null);
    } catch (e) {
      AppLogger.error('Ovqat ko\'rib chiqish xatosi: $e');
      return Left(
        Failure(message: 'Ovqat ko\'rib chiqishda xatolik yuz berdi'),
      );
    }
  }
}
