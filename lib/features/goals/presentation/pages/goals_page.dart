import 'package:bypayed/core/theme/app_colors.dart';
import 'package:bypayed/core/theme/app_spacing.dart';
import 'package:bypayed/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

/// Goals tab — placeholder for Phase 4.
class GoalsPage extends StatelessWidget {
  const GoalsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(AppSpacing.space6),
                decoration: BoxDecoration(
                  color: AppColors.primary10,
                  shape: BoxShape.circle,
                ),
                child: const Text('⭐', style: TextStyle(fontSize: 48)),
              ),
              const SizedBox(height: AppSpacing.space6),
              Text(
                'الأهداف والأولويات',
                style: AppTextStyles.headline.copyWith(
                  color: AppColors.foreground,
                ),
              ),
              const SizedBox(height: AppSpacing.space2),
              Text(
                'صناديق الادخار ومصفوفة الأولويات\nقريباً — المرحلة ٤',
                textAlign: TextAlign.center,
                style: AppTextStyles.body.copyWith(
                  color: AppColors.mutedForeground,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
