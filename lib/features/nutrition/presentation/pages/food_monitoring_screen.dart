import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:aqlli_maktab/core/theme/app_colors.dart';
import 'package:aqlli_maktab/core/theme/app_text_styles.dart';
import 'package:aqlli_maktab/features/nutrition/domain/entities/nutrition_entities.dart';
import 'package:aqlli_maktab/features/nutrition/presentation/bloc/nutrition_bloc.dart';

class FoodMonitoringScreen extends StatefulWidget {
  const FoodMonitoringScreen({Key? key}) : super(key: key);

  @override
  State<FoodMonitoringScreen> createState() => _FoodMonitoringScreenState();
}

class _FoodMonitoringScreenState extends State<FoodMonitoringScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch pending submissions on init
    context.read<NutritionBloc>().add(
      const FetchPendingSubmissionsEvent(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        title: Text(
          'Ovqat monitoringi',
          style: AppTextStyles.titleLarge.copyWith(
            color: AppColors.grey900,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: BlocBuilder<NutritionBloc, NutritionState>(
        builder: (context, state) {
          if (state is NutritionLoading) {
            return const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation(AppColors.primary),
              ),
            );
          }

          if (state is NutritionFailure) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 48,
                    color: AppColors.error,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    state.message,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.grey500,
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: () {
                      context.read<NutritionBloc>().add(
                        const FetchPendingSubmissionsEvent(),
                      );
                    },
                    icon: const Icon(Icons.refresh),
                    label: const Text('Qayta urinish'),
                  ),
                ],
              ),
            );
          }

          if (state is PendingSubmissionsLoadedState) {
            if (state.meals.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.done_all,
                      size: 48,
                      color: AppColors.success,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Hamma ovqatlar ko\'rib chiqildi',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.grey500,
                      ),
                    ),
                  ],
                ),
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              itemCount: state.meals.length,
              itemBuilder: (context, index) {
                final meal = state.meals[index];
                return _buildMealReviewCard(context, meal);
              },
            );
          }

          return const SizedBox.expand(
            child: Center(
              child: Text('Nomalum holat'),
            ),
          );
        },
      ),
    );
  }

  Widget _buildMealReviewCard(BuildContext context, MealSubmissionEntity meal) {
    final timeFormat = DateFormat('HH:mm', 'uz_UZ');
    final dateFormat = DateFormat('dd/MM/yyyy', 'uz_UZ');
    final formattedTime = timeFormat.format(meal.timestamp);
    final formattedDate = dateFormat.format(meal.timestamp);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Student name and meal type
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        meal.studentName,
                        style: AppTextStyles.titleMedium.copyWith(
                          color: AppColors.grey900,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        meal.mealType.displayName,
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      formattedTime,
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.grey900,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      formattedDate,
                      style: AppTextStyles.labelSmall.copyWith(
                        color: AppColors.grey500,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            // Meal image
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                meal.imageUrl,
                height: 150,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 150,
                    color: AppColors.grey100,
                    child: const Center(
                      child: Icon(Icons.image_not_supported),
                    ),
                  );
                },
              ),
            ),

            // Comment if exists
            if (meal.comment != null) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.grey100,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  meal.comment!,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.grey500,
                  ),
                ),
              ),
            ],

            // Action buttons
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      _showApprovalDialog(context, meal);
                    },
                    icon: const Icon(Icons.check),
                    label: const Text('Tasdiqlash'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.success,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      _showRejectionDialog(context, meal);
                    },
                    icon: const Icon(Icons.close),
                    label: const Text('Qaytarish'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.error,
                      side: const BorderSide(color: AppColors.error),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showApprovalDialog(BuildContext context, MealSubmissionEntity meal) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Tasdiqlash'),
        content: Text('${meal.studentName}ning ${meal.mealType.displayName}ni tasdiqlaysizmi?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Bekor qilish'),
          ),
          ElevatedButton(
            onPressed: () {
              context.read<NutritionBloc>().add(
                ReviewMealEvent(
                  mealId: meal.id,
                  approve: true,
                ),
              );
              Navigator.pop(dialogContext);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Ovqat tasdiqlandi'),
                  backgroundColor: AppColors.success,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.success,
            ),
            child: const Text('Tasdiqlash'),
          ),
        ],
      ),
    );
  }

  void _showRejectionDialog(BuildContext context, MealSubmissionEntity meal) {
    final reasonController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Qaytarish sababi'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('${meal.studentName}ning ${meal.mealType.displayName}ni qaytarasizmi?'),
            const SizedBox(height: 16),
            TextField(
              controller: reasonController,
              decoration: InputDecoration(
                hintText: 'Sabab yozing...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              maxLines: 3,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Bekor qilish'),
          ),
          ElevatedButton(
            onPressed: reasonController.text.isEmpty
                ? null
                : () {
                    context.read<NutritionBloc>().add(
                      ReviewMealEvent(
                        mealId: meal.id,
                        approve: false,
                        rejectionReason: reasonController.text,
                      ),
                    );
                    Navigator.pop(dialogContext);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Ovqat qaytarildi'),
                        backgroundColor: AppColors.error,
                      ),
                    );
                  },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
            ),
            child: const Text('Qaytarish'),
          ),
        ],
      ),
    );
  }
}
