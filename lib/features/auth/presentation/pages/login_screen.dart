import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/login_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/constants/app_constants.dart';

/// Login Screen UI
class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late TextEditingController _phoneController;
  late TextEditingController _passwordController;

  @override
  void initState() {
    super.initState();
    _phoneController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: BlocListener<LoginBloc, LoginState>(
        listener: (context, state) {
          if (state is LoginSuccess) {
            // Navigate to dashboard on successful login
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Xush kelibsiz, ${state.response.user.name}!'),
                backgroundColor: AppColors.success,
                duration: const Duration(seconds: 2),
              ),
            );
            // TODO: Navigate to dashboard
          } else if (state is LoginFailure) {
            // Show error message
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.error,
                duration: const Duration(seconds: 3),
              ),
            );
          }
        },
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppConstants.defaultPadding),
            child: SizedBox(
              height: MediaQuery.of(context).size.height -
                  MediaQuery.of(context).padding.top -
                  MediaQuery.of(context).padding.bottom,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Top section with logo and title
                  Column(
                    children: [
                      // Logo placeholder
                      Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          color: AppColors.primaryLight,
                          borderRadius: BorderRadius.circular(
                            AppConstants.largeBorderRadius,
                          ),
                        ),
                        child: Icon(
                          Icons.school,
                          size: 50,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: 24),

                      // App title
                      Text(
                        'Aqlli Maktab',
                        style: AppTextStyles.displaySmall.copyWith(
                          color: AppColors.grey900,
                        ),
                      ),
                      const SizedBox(height: 8),

                      // Subtitle
                      Text(
                        'Ta\'lim boshqaruv tizimi',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.grey500,
                        ),
                      ),
                      const SizedBox(height: 32),

                      // Login form
                      _buildLoginForm(),
                    ],
                  ),

                  // Bottom section with forgot password link
                  TextButton(
                    onPressed: () {
                      // TODO: Navigate to forgot password screen
                    },
                    child: Text(
                      'Parolni unutdingizmi?',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Build login form widget
  Widget _buildLoginForm() {
    return Column(
      children: [
        // Phone number field
        BlocBuilder<LoginBloc, LoginState>(
          builder: (context, state) {
            final isPhoneValid = state is LoginFormState ? state.isPhoneValid : true;

            return TextField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                hintText: '+998 90 123 45 67',
                labelText: 'Telefon raqami',
                prefixIcon: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    '+998',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.grey700,
                    ),
                  ),
                ),
                prefixIconConstraints: const BoxConstraints(
                  minWidth: 0,
                  minHeight: 0,
                ),
                errorText: state is LoginFormState && _phoneController.text.isNotEmpty && !isPhoneValid
                    ? 'Telefon raqami noto\'g\'ri'
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
                ),
              ),
              onChanged: (value) {
                context.read<LoginBloc>().add(PhoneNumberChanged(value));
              },
            );
          },
        ),
        const SizedBox(height: 16),

        // Password field
        BlocBuilder<LoginBloc, LoginState>(
          builder: (context, state) {
            final isPasswordVisible = state is LoginFormState ? state.isPasswordVisible : false;
            final isPasswordValid = state is LoginFormState ? state.isPasswordValid : true;

            return TextField(
              controller: _passwordController,
              obscureText: !isPasswordVisible,
              decoration: InputDecoration(
                hintText: 'Parolingizni kiriting',
                labelText: 'Parol',
                prefixIcon: const Icon(Icons.lock_outline),
                suffixIcon: IconButton(
                  icon: Icon(
                    isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                    color: AppColors.grey500,
                  ),
                  onPressed: () {
                    context.read<LoginBloc>().add(const PasswordVisibilityToggled());
                  },
                ),
                errorText: state is LoginFormState && _passwordController.text.isNotEmpty && !isPasswordValid
                    ? 'Parol kamida 6 belgi bo\'lishi kerak'
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
                ),
              ),
              onChanged: (value) {
                context.read<LoginBloc>().add(PasswordChanged(value));
              },
            );
          },
        ),
        const SizedBox(height: 24),

        // Login button
        BlocBuilder<LoginBloc, LoginState>(
          builder: (context, state) {
            final isFormValid = state is LoginFormState ? state.isFormValid : false;
            final isLoading = state is LoginLoading;

            return SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isFormValid && !isLoading
                    ? () {
                        context.read<LoginBloc>().add(const LoginSubmitted());
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  backgroundColor: isFormValid ? AppColors.primary : AppColors.grey300,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
                  ),
                ),
                child: isLoading
                    ? SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            isFormValid ? AppColors.white : AppColors.grey600,
                          ),
                        ),
                      )
                    : Text(
                        'Kirish',
                        style: AppTextStyles.labelLarge.copyWith(
                          color: AppColors.white,
                          fontSize: 16,
                        ),
                      ),
              ),
            );
          },
        ),
        const SizedBox(height: 16),

        // Demo credentials hint
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.grey100,
            borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Demo ma\'lumotlari:',
                style: AppTextStyles.labelSmall.copyWith(
                  color: AppColors.grey700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Telefon: +998901234567',
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.grey600,
                  fontFamily: 'monospace',
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'Parol: 123456',
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.grey600,
                  fontFamily: 'monospace',
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
