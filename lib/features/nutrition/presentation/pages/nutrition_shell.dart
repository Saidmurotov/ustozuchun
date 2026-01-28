import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:aqlli_maktab/core/theme/app_colors.dart';
import 'package:aqlli_maktab/core/theme/app_text_styles.dart';
import 'package:aqlli_maktab/features/nutrition/presentation/bloc/nutrition_bloc.dart';
import 'package:aqlli_maktab/features/nutrition/presentation/pages/meal_upload_screen.dart';
import 'package:aqlli_maktab/features/nutrition/presentation/pages/meal_history_screen.dart';
import 'package:aqlli_maktab/features/nutrition/presentation/pages/food_monitoring_screen.dart';
import 'package:aqlli_maktab/features/nutrition/presentation/widgets/role_switcher.dart';

class NutritionShell extends StatefulWidget {
  const NutritionShell({Key? key}) : super(key: key);

  @override
  State<NutritionShell> createState() => _NutritionShellState();
}

class _NutritionShellState extends State<NutritionShell> {
  bool _isTeacher = false;
  int _studentTabIndex = 0;

  @override
  Widget build(BuildContext context) {
    if (_isTeacher) {
      return _buildTeacherView();
    } else {
      return _buildStudentView();
    }
  }

  Widget _buildStudentView() {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        title: Text(
          'Nutrition',
          style: AppTextStyles.titleLarge.copyWith(
            color: AppColors.grey900,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Center(
              child: Text(
                'O\'quvchi',
                style: AppTextStyles.labelSmall.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          IconButton(
            onPressed: _toggleRole,
            icon: const Icon(Icons.swap_horiz),
            tooltip: 'O\'qituvchi ko\'rinishiga o\'tish',
          ),
        ],
      ),
      body: IndexedStack(
        index: _studentTabIndex,
        children: [
          BlocProvider(
            create: (context) => context.read<NutritionBloc>(),
            child: const MealUploadScreen(),
          ),
          BlocProvider(
            create: (context) => context.read<NutritionBloc>(),
            child: const MealHistoryScreen(),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _studentTabIndex,
        onTap: (index) {
          setState(() {
            _studentTabIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        elevation: 8,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.grey500,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.upload_outlined),
            activeIcon: Icon(Icons.upload),
            label: 'Yuklash',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history_outlined),
            activeIcon: Icon(Icons.history),
            label: 'Tarix',
          ),
        ],
      ),
    );
  }

  Widget _buildTeacherView() {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        title: Text(
          'Nutrition',
          style: AppTextStyles.titleLarge.copyWith(
            color: AppColors.grey900,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Center(
              child: Text(
                'O\'qituvchi',
                style: AppTextStyles.labelSmall.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          IconButton(
            onPressed: _toggleRole,
            icon: const Icon(Icons.swap_horiz),
            tooltip: 'O\'quvchi ko\'rinishiga o\'tish',
          ),
        ],
      ),
      body: BlocProvider(
        create: (context) => context.read<NutritionBloc>(),
        child: const FoodMonitoringScreen(),
      ),
    );
  }

  void _toggleRole() {
    setState(() {
      _isTeacher = !_isTeacher;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isTeacher ? 'O\'qituvchi ko\'rinishi' : 'O\'quvchi ko\'rinishi'),
        duration: const Duration(seconds: 1),
      ),
    );
  }
}
