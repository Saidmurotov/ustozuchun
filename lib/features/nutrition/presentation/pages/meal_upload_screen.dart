import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:aqlli_maktab/core/theme/app_colors.dart';
import 'package:aqlli_maktab/core/theme/app_text_styles.dart';
import 'package:aqlli_maktab/features/nutrition/domain/entities/nutrition_entities.dart';
import 'package:aqlli_maktab/features/nutrition/presentation/bloc/nutrition_bloc.dart';

class MealUploadScreen extends StatefulWidget {
  const MealUploadScreen({Key? key}) : super(key: key);

  @override
  State<MealUploadScreen> createState() => _MealUploadScreenState();
}

class _MealUploadScreenState extends State<MealUploadScreen> {
  MealType? _selectedMealType;
  final _commentController = TextEditingController();
  String? _selectedImagePath;

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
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
          'Ovqat yuklash',
          style: AppTextStyles.titleLarge.copyWith(
            color: AppColors.grey900,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Camera Placeholder
            _buildCameraPlaceholder(),
            const SizedBox(height: 24),

            // Gallery Button
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Galereyadan tanlash')),
                  );
                },
                icon: const Icon(Icons.image),
                label: const Text('Galereyadan tanlash'),
              ),
            ),
            const SizedBox(height: 24),

            // Meal Type Dropdown
            Text(
              'Ovqat turi',
              style: AppTextStyles.bodyMedium.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.grey900,
              ),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<MealType>(
              value: _selectedMealType,
              hint: const Text('Ovqat turini tanlang'),
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: AppColors.grey200),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              ),
              items: [
                DropdownMenuItem(
                  value: MealType.nonushta,
                  child: Text(MealType.nonushta.displayName),
                ),
                DropdownMenuItem(
                  value: MealType.tushlik,
                  child: Text(MealType.tushlik.displayName),
                ),
                DropdownMenuItem(
                  value: MealType.kechkiOvqat,
                  child: Text(MealType.kechkiOvqat.displayName),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  _selectedMealType = value;
                });
              },
            ),
            const SizedBox(height: 24),

            // Comment Field
            Text(
              'Izoh (ixtiyoriy)',
              style: AppTextStyles.bodyMedium.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.grey900,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _commentController,
              decoration: InputDecoration(
                hintText: 'Tafsil yozing...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: AppColors.grey200),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 32),

            // Submit Button
            BlocListener<NutritionBloc, NutritionState>(
              listener: (context, state) {
                if (state is MealUploadedState) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${state.meal.mealType.displayName} muvaffaqiyatli yuklandi'),
                      backgroundColor: AppColors.success,
                    ),
                  );
                  // Reset form
                  setState(() {
                    _selectedMealType = null;
                    _commentController.clear();
                    _selectedImagePath = null;
                  });
                } else if (state is NutritionFailure) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(state.message),
                      backgroundColor: AppColors.error,
                    ),
                  );
                }
              },
              child: BlocBuilder<NutritionBloc, NutritionState>(
                builder: (context, state) {
                  final isLoading = state is NutritionLoading;

                  return SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: isLoading || _selectedMealType == null
                          ? null
                          : () {
                              context.read<NutritionBloc>().add(
                                UploadMealEvent(
                                  studentId: 'student_001',
                                  studentName: 'Aliyev Alisher',
                                  mealType: _selectedMealType!,
                                  imagePath: '/path/to/image',
                                  comment: _commentController.text.isEmpty
                                      ? null
                                      : _commentController.text,
                                ),
                              );
                            },
                      child: isLoading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                valueColor: AlwaysStoppedAnimation(Colors.white),
                                strokeWidth: 2,
                              ),
                            )
                          : const Text('Davom etish'),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCameraPlaceholder() {
    return Container(
      height: 250,
      decoration: BoxDecoration(
        color: AppColors.grey100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.grey200,
          width: 2,
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.camera_alt,
              size: 64,
              color: AppColors.grey500,
            ),
            const SizedBox(height: 12),
            Text(
              'Kamera orqali rasm olish',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.grey500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
