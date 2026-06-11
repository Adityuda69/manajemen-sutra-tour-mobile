import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/dashboard_statistic.dart';

class StatisticCard extends StatelessWidget {
  const StatisticCard({super.key, required this.statistic});

  final DashboardStatistic statistic;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: statistic.color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(statistic.icon, color: statistic.color, size: 22),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              '${statistic.value}',
              style: AppTextStyles.heading2.copyWith(
                color: statistic.color,
                height: 1.1,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              statistic.label,
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.textMedium,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
