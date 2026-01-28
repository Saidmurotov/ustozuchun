import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'config/service_locator.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/presentation/bloc/login_bloc.dart';
import 'features/auth/presentation/pages/login_screen.dart';
import 'features/dashboard/presentation/bloc/dashboard_bloc.dart';
import 'features/attendance/presentation/bloc/attendance_bloc.dart';
import 'features/schedule/presentation/bloc/schedule_bloc.dart';
import 'features/grades/presentation/bloc/grades_bloc.dart';
import 'features/nutrition/presentation/bloc/nutrition_bloc.dart';
import 'features/home/presentation/pages/home_shell.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aqlli Maktab',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/':
            return MaterialPageRoute(
              builder: (context) => BlocProvider(
                create: (context) => getIt<LoginBloc>(),
                child: const _AuthWrapper(),
              ),
            );
          case '/home':
            return MaterialPageRoute(
              builder: (context) => MultiBlocProvider(
                providers: [
                  BlocProvider(
                    create: (context) => getIt<DashboardBloc>(),
                  ),
                  BlocProvider(
                    create: (context) => getIt<AttendanceBloc>(),
                  ),
                  BlocProvider(
                    create: (context) => getIt<ScheduleBloc>(),
                  ),
                  BlocProvider(
                    create: (context) => getIt<GradesBloc>(),
                  ),
                  BlocProvider(
                    create: (context) => getIt<NutritionBloc>(),
                  ),
                ],
                child: const HomeShell(),
              ),
            );
          default:
            return MaterialPageRoute(
              builder: (context) => BlocProvider(
                create: (context) => getIt<LoginBloc>(),
                child: const _AuthWrapper(),
              ),
            );
        }
      },
      home: BlocProvider(
        create: (context) => getIt<LoginBloc>(),
        child: const _AuthWrapper(),
      ),
    );
  }
}

class _AuthWrapper extends StatelessWidget {
  const _AuthWrapper({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginBloc, LoginState>(
      listener: (context, state) {
        if (state is LoginSuccess) {
          // Navigate to home shell on successful login
          Navigator.of(context).pushNamedAndRemoveUntil('/home', (_) => false);
        }
      },
      child: const LoginScreen(),
    );
  }
}
