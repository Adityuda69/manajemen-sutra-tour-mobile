import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';

class DashboardHeader extends StatelessWidget {
  const DashboardHeader({
    super.key,
    required this.namaUser,
    required this.role,
  });

  final String namaUser;
  final String role;

  String get _roleLabel {
    switch (role.toLowerCase()) {
      case 'owner':
        return 'Owner';
      case 'admin':
        return 'Admin';
      default:
        return role;
    }
  }

  Color get _roleColor {
    switch (role.toLowerCase()) {
      case 'owner':
        return AppColors.primary;
      case 'admin':
        return AppColors.accent;
      default:
        return AppColors.textMedium;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.xl,
      ),
      decoration: const BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Halo, $namaUser!',
            style: AppTextStyles.heading3.copyWith(color: AppColors.surface),
          ),
          const SizedBox(height: AppSpacing.xs),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: 3,
            ),
            decoration: BoxDecoration(
              color: _roleColor.withValues(alpha: 0.25),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: AppColors.surface.withValues(alpha: 0.4),
              ),
            ),
            child: Text(
              _roleLabel,
              style: AppTextStyles.label.copyWith(
                color: AppColors.surface,
                fontSize: 11,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
