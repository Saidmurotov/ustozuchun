import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:aqlli_maktab/core/theme/app_colors.dart';
import 'package:aqlli_maktab/core/theme/app_text_styles.dart';
import 'package:aqlli_maktab/features/dashboard/presentation/bloc/dashboard_bloc.dart';
import 'package:aqlli_maktab/features/dashboard/presentation/pages/dashboard_screen.dart';
import 'package:aqlli_maktab/features/attendance/presentation/bloc/attendance_bloc.dart';
import 'package:aqlli_maktab/features/attendance/presentation/pages/attendance_screen.dart';
import 'package:aqlli_maktab/features/schedule/presentation/bloc/schedule_bloc.dart';
import 'package:aqlli_maktab/features/schedule/presentation/pages/schedule_screen.dart';
import 'package:aqlli_maktab/features/grades/presentation/bloc/grades_bloc.dart';
import 'package:aqlli_maktab/features/grades/presentation/pages/grades_screen.dart';
import 'package:aqlli_maktab/features/nutrition/presentation/bloc/nutrition_bloc.dart';
import 'package:aqlli_maktab/features/nutrition/presentation/pages/nutrition_shell.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({Key? key}) : super(key: key);

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    BlocProvider(
      create: (context) => context.read<DashboardBloc>(),
      child: const DashboardScreen(),
    ),
    BlocProvider(
      create: (context) => context.read<AttendanceBloc>(),
      child: const AttendanceScreen(),
    ),
    BlocProvider(
      create: (context) => context.read<ScheduleBloc>(),
      child: const ScheduleScreen(),
    ),
    BlocProvider(
      create: (context) => context.read<GradesBloc>(),
      child: const GradesScreen(),
    ),
    BlocProvider(
      create: (context) => context.read<NutritionBloc>(),
      child: const NutritionShell(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildBottomNavigationBar() {
    return BottomNavigationBar(
      currentIndex: _currentIndex,
      onTap: (index) {
        setState(() {
          _currentIndex = index;
        });
      },
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      elevation: 8,
      selectedItemColor: AppColors.primary,
      unselectedItemColor: AppColors.grey500,
      selectedLabelStyle: AppTextStyles.labelSmall.copyWith(
        fontWeight: FontWeight.w600,
        color: AppColors.primary,
      ),
      unselectedLabelStyle: AppTextStyles.labelSmall.copyWith(
        color: AppColors.grey500,
      ),
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          activeIcon: Icon(Icons.home),
          label: 'Bosh sahifa',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          activeIcon: Icon(Icons.person),
          label: 'Davomat',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.calendar_today_outlined),
          activeIcon: Icon(Icons.calendar_today),
          label: 'Jadval',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.grade_outlined),
          activeIcon: Icon(Icons.grade),
          label: 'Baholar',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.restaurant_outlined),
          activeIcon: Icon(Icons.restaurant),
          label: 'Ovqat',
        ),
      ],
    );
  }
}
