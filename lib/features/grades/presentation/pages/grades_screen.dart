import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:aqlli_maktab/core/theme/app_colors.dart';
import 'package:aqlli_maktab/core/theme/app_text_styles.dart';
import 'package:aqlli_maktab/features/grades/presentation/bloc/grades_bloc.dart';

class GradesScreen extends StatefulWidget {
  const GradesScreen({Key? key}) : super(key: key);

  @override
  State<GradesScreen> createState() => _GradesScreenState();
}

class _GradesScreenState extends State<GradesScreen> {
  String selectedClass = '9-A';
  String selectedSubject = 'Matematika';

  final List<String> classes = ['9-A', '9-B', '10-A', '10-B'];
  final List<String> subjects = [
    'Matematika',
    'Fizika',
    'Kimyo',
    'Biologija',
    'Ingliz tili',
  ];

  @override
  void initState() {
    super.initState();
    _fetchGrades();
  }

  void _fetchGrades() {
    context.read<GradesBloc>().add(
          FetchStudentGrades(
            classId: selectedClass,
            subjectId: selectedSubject,
          ),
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
          'Baholar',
          style: AppTextStyles.titleLarge.copyWith(
            color: AppColors.grey900,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: BlocBuilder<GradesBloc, GradesState>(
        builder: (context, state) {
          if (state is GradesLoading) {
            return const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation(AppColors.primary),
              ),
            );
          }

          if (state is GradesFailure) {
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
                    onPressed: _fetchGrades,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Qayta urinish'),
                  ),
                ],
              ),
            );
          }

          if (state is GradesLoaded) {
            return Column(
              children: [
                // Filter Section
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Sinf',
                        style: AppTextStyles.labelMedium.copyWith(
                          color: AppColors.grey900,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.grey200),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: DropdownButton<String>(
                          value: selectedClass,
                          isExpanded: true,
                          underline: const SizedBox(),
                          items: classes.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 12),
                                child: Text(value),
                              ),
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            if (newValue != null) {
                              setState(() => selectedClass = newValue);
                              _fetchGrades();
                            }
                          },
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Fan',
                        style: AppTextStyles.labelMedium.copyWith(
                          color: AppColors.grey900,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.grey200),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: DropdownButton<String>(
                          value: selectedSubject,
                          isExpanded: true,
                          underline: const SizedBox(),
                          items: subjects.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 12),
                                child: Text(value),
                              ),
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            if (newValue != null) {
                              setState(() => selectedSubject = newValue);
                              _fetchGrades();
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                // Student Grade List
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    itemCount: state.studentGrades.length,
                    itemBuilder: (context, index) {
                      final studentGrade = state.studentGrades[index];
                      return _buildStudentGradeCard(
                        context,
                        studentGrade,
                      );
                    },
                  ),
                ),
              ],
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

  Widget _buildStudentGradeCard(
    BuildContext context,
    dynamic studentGrade,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            // Student Avatar
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.primaryLight,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  studentGrade.studentName.isNotEmpty
                      ? studentGrade.studentName[0].toUpperCase()
                      : '?',
                  style: AppTextStyles.titleMedium.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            // Student Name and Grades Count
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    studentGrade.studentName,
                    style: AppTextStyles.bodyLarge.copyWith(
                      color: AppColors.grey900,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${studentGrade.gradeCount} baho',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.grey500,
                    ),
                  ),
                ],
              ),
            ),
            // Average Grade Badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: _getGradeColor(studentGrade.averageGrade).withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                studentGrade.averageGrade.toStringAsFixed(1),
                style: AppTextStyles.labelMedium.copyWith(
                  color: _getGradeColor(studentGrade.averageGrade),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(width: 8),
            // Add Grade Button
            IconButton(
              onPressed: () {
                _showAddGradeDialog(context, studentGrade);
              },
              icon: const Icon(Icons.add_circle),
              color: AppColors.primary,
              tooltip: 'Baho qo\'shish',
            ),
          ],
        ),
      ),
    );
  }

  Color _getGradeColor(double grade) {
    if (grade >= 4.5) {
      return AppColors.success;
    } else if (grade >= 3.5) {
      return AppColors.primary;
    } else if (grade >= 2.5) {
      return AppColors.warning;
    } else {
      return AppColors.error;
    }
  }

  void _showAddGradeDialog(BuildContext context, dynamic studentGrade) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${studentGrade.studentName}ga baho qo\'shish',
                style: AppTextStyles.titleLarge.copyWith(
                  color: AppColors.grey900,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Bahoni tanlang:',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.grey500,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [2, 3, 4, 5].map((grade) {
                  return ElevatedButton(
                    onPressed: () {
                      context.read<GradesBloc>().add(
                            AddGradeToStudent(
                              studentId: studentGrade.studentId,
                              subjectId: selectedSubject,
                              gradeValue: grade.toDouble(),
                            ),
                          );
                      Navigator.pop(context);
                      _showSuccessSnackbar(context, grade);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _getGradeColor(grade.toDouble()),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      grade.toString(),
                      style: AppTextStyles.titleMedium.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Bekor qilish'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showSuccessSnackbar(BuildContext context, int grade) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Baho $grade qo\'shildi',
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: AppColors.success,
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
