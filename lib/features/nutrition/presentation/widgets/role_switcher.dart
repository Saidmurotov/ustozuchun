import 'package:flutter/material.dart';
import 'package:aqlli_maktab/core/theme/app_colors.dart';
import 'package:aqlli_maktab/core/theme/app_text_styles.dart';

class RoleSwitcher extends StatefulWidget {
  final ValueChanged<bool> onRoleChanged; // true = teacher, false = student
  final bool initialRole; // true = teacher, false = student

  const RoleSwitcher({
    Key? key,
    required this.onRoleChanged,
    this.initialRole = false,
  }) : super(key: key);

  @override
  State<RoleSwitcher> createState() => _RoleSwitcherState();
}

class _RoleSwitcherState extends State<RoleSwitcher> {
  late bool _isTeacher;

  @override
  void initState() {
    super.initState();
    _isTeacher = widget.initialRole;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.grey200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Rol tanlang',
            style: AppTextStyles.labelSmall.copyWith(
              color: AppColors.grey500,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              color: AppColors.grey100,
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.all(4),
            child: Row(
              children: [
                Expanded(
                  child: _buildRoleButton(
                    label: 'O\'quvchi',
                    isSelected: !_isTeacher,
                    onTap: () {
                      setState(() {
                        _isTeacher = false;
                      });
                      widget.onRoleChanged(false);
                    },
                  ),
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: _buildRoleButton(
                    label: 'O\'qituvchi',
                    isSelected: _isTeacher,
                    onTap: () {
                      setState(() {
                        _isTeacher = true;
                      });
                      widget.onRoleChanged(true);
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRoleButton({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Center(
          child: Text(
            label,
            style: AppTextStyles.labelSmall.copyWith(
              color: isSelected ? Colors.white : AppColors.grey900,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
