import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:aqlli_maktab/core/theme/app_colors.dart';
import 'package:aqlli_maktab/core/theme/app_text_styles.dart';
import 'package:aqlli_maktab/features/attendance/presentation/bloc/attendance_bloc.dart';

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({Key? key}) : super(key: key);

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  @override
  void initState() {
    super.initState();
    context.read<AttendanceBloc>().add(
      const FetchStudentsByClass(classId: '7-A'),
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
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Davomat',
              style: AppTextStyles.titleLarge.copyWith(
                color: AppColors.grey900,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              '7-A sinf',
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.grey500,
              ),
            ),
          ],
        ),
      ),
      body: BlocBuilder<AttendanceBloc, AttendanceState>(
        builder: (context, state) {
          if (state is AttendanceLoading) {
            return const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation(AppColors.primary),
              ),
            );
          }

          if (state is AttendanceFailure) {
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
                      context.read<AttendanceBloc>().add(
                        const FetchStudentsByClass(classId: '7-A'),
                      );
                    },
                    icon: const Icon(Icons.refresh),
                    label: const Text('Qayta urinish'),
                  ),
                ],
              ),
            );
          }

          if (state is AttendanceLoaded) {
            return Column(
              children: [
                // Progress Indicator
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: _buildProgressIndicator(state),
                ),
                // Student List
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: state.students.length,
                    itemBuilder: (context, index) {
                      final student = state.students[index];
                      final status = state.studentStatuses[student.id] ?? 'none';
                      return _buildStudentCard(context, student, status, index);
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
      bottomNavigationBar: BlocBuilder<AttendanceBloc, AttendanceState>(
        builder: (context, state) {
          if (state is AttendanceLoaded) {
            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                top: 12,
                bottom: MediaQuery.of(context).padding.bottom + 12,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        context.read<AttendanceBloc>().add(const ResetAttendance());
                      },
                      icon: const Icon(Icons.refresh),
                      label: const Text('Qayta'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: state.totalMarked > 0
                          ? () {
                              context.read<AttendanceBloc>().add(
                                const SubmitAttendance(classId: '7-A'),
                              );
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Davomat saqlandi!'),
                                  backgroundColor: AppColors.success,
                                ),
                              );
                            }
                          : null,
                      icon: const Icon(Icons.save),
                      label: const Text('Saqlash'),
                    ),
                  ),
                ],
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildProgressIndicator(AttendanceLoaded state) {
    final total = state.students.length;
    final marked = state.totalMarked;
    final percentage = total > 0 ? (marked / total * 100).toStringAsFixed(0) : '0';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Bajarilgan',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.grey500,
              ),
            ),
            Text(
              '$marked/$total (%$percentage)',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            minHeight: 8,
            value: total > 0 ? marked / total : 0,
            backgroundColor: AppColors.grey100,
            valueColor: const AlwaysStoppedAnimation(AppColors.primary),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildStatusBadge('Keldi', state.presentCount, AppColors.success),
            _buildStatusBadge('Kechikdi', state.lateCount, AppColors.warning),
            _buildStatusBadge('Kelmadi', state.absentCount, AppColors.error),
          ],
        ),
      ],
    );
  }

  Widget _buildStatusBadge(String label, int count, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Text(
            count.toString(),
            style: AppTextStyles.titleSmall.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            label,
            style: AppTextStyles.labelSmall.copyWith(
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStudentCard(
    BuildContext context,
    dynamic student,
    String status,
    int index,
  ) {
    Color statusColor;
    String statusLabel;

    switch (status) {
      case 'present':
        statusColor = AppColors.success;
        statusLabel = 'Keldi';
        break;
      case 'late':
        statusColor = AppColors.warning;
        statusLabel = 'Kechikdi';
        break;
      case 'absent':
        statusColor = AppColors.error;
        statusLabel = 'Kelmadi';
        break;
      default:
        statusColor = AppColors.grey300;
        statusLabel = 'Belgilanmagan';
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: statusColor.withOpacity(0.2),
            width: 1,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              // Avatar
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primaryLight,
                ),
                child: ClipOval(
                  child: Image.network(
                    student.avatarUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Center(
                      child: Text(
                        student.fullName[0].toUpperCase(),
                        style: AppTextStyles.titleMedium.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // Student Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      student.fullName,
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.grey900,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      statusLabel,
                      style: AppTextStyles.labelSmall.copyWith(
                        color: statusColor,
                      ),
                    ),
                  ],
                ),
              ),
              // Status Buttons
              PopupMenuButton<String>(
                initialValue: status,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: statusColor.withOpacity(0.3)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        _getStatusIcon(status),
                        size: 16,
                        color: statusColor,
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        Icons.arrow_drop_down,
                        size: 16,
                        color: statusColor,
                      ),
                    ],
                  ),
                ),
                onSelected: (value) {
                  context.read<AttendanceBloc>().add(
                    UpdateStudentStatus(
                      studentId: student.id,
                      status: value,
                    ),
                  );
                },
                itemBuilder: (BuildContext context) => [
                  PopupMenuItem(
                    value: 'present',
                    child: Row(
                      children: [
                        Icon(
                          Icons.check_circle,
                          size: 18,
                          color: AppColors.success,
                        ),
                        const SizedBox(width: 8),
                        const Text('Keldi'),
                      ],
                    ),
                  ),
                  PopupMenuItem(
                    value: 'late',
                    child: Row(
                      children: [
                        Icon(
                          Icons.schedule,
                          size: 18,
                          color: AppColors.warning,
                        ),
                        const SizedBox(width: 8),
                        const Text('Kechikdi'),
                      ],
                    ),
                  ),
                  PopupMenuItem(
                    value: 'absent',
                    child: Row(
                      children: [
                        Icon(
                          Icons.cancel_rounded,
                          size: 18,
                          color: AppColors.error,
                        ),
                        const SizedBox(width: 8),
                        const Text('Kelmadi'),
                      ],
                    ),
                  ),
                  PopupMenuItem(
                    value: 'none',
                    child: Row(
                      children: [
                        Icon(
                          Icons.radio_button_unchecked,
                          size: 18,
                          color: AppColors.grey400,
                        ),
                        const SizedBox(width: 8),
                        const Text('Belgilanmagan'),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getStatusIcon(String status) {
    switch (status) {
      case 'present':
        return Icons.check_circle;
      case 'late':
        return Icons.schedule;
      case 'absent':
        return Icons.cancel_rounded;
      default:
        return Icons.radio_button_unchecked;
    }
  }
}
