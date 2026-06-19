import 'package:bypayed/core/theme/app_colors.dart';
import 'package:bypayed/core/theme/app_radius.dart';
import 'package:bypayed/core/theme/app_spacing.dart';
import 'package:bypayed/core/theme/app_text_styles.dart';
import 'package:bypayed/features/income/domain/entities/income_source_entity.dart';
import 'package:flutter/material.dart';

/// A horizontal timeline showing when each income source is received
/// throughout the month.
class IncomeTimelineWidget extends StatelessWidget {
  final List<IncomeSourceEntity> sources;

  const IncomeTimelineWidget({super.key, required this.sources});

  @override
  Widget build(BuildContext context) {
    // Filter to only sources with a dayOfMonth
    final scheduled =
        sources.where((s) => s.dayOfMonth != null && s.isRecurring).toList()
          ..sort((a, b) => a.dayOfMonth!.compareTo(b.dayOfMonth!));

    if (scheduled.isEmpty) {
      return const SizedBox.shrink();
    }

    final today = DateTime.now().day;
    final daysInMonth =
        DateTime(DateTime.now().year, DateTime.now().month + 1, 0).day;

    return Container(
      margin:
          const EdgeInsets.symmetric(horizontal: AppSpacing.screenHorizontal),
      padding: const EdgeInsets.all(AppSpacing.space4),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadius.xxl),
        border: Border.all(color: AppColors.border, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.timeline_rounded,
                size: 18,
                color: AppColors.primary,
              ),
              const SizedBox(width: AppSpacing.space2),
              Text(
                'جدول الدخل الشهري',
                style: AppTextStyles.bodyLarge.copyWith(
                  color: AppColors.foreground,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.space4),

          // Timeline bar
          SizedBox(
            height: 80,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth;
                final todayPosition = (today / daysInMonth) * width;

                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                    // Background track
                    Positioned(
                      top: 30,
                      left: 0,
                      right: 0,
                      child: Container(
                        height: 4,
                        decoration: BoxDecoration(
                          color: AppColors.muted,
                          borderRadius:
                              BorderRadius.circular(AppRadius.full),
                        ),
                      ),
                    ),

                    // Progress fill (elapsed portion)
                    Positioned(
                      top: 30,
                      left: 0,
                      child: Container(
                        width: todayPosition.clamp(0.0, width),
                        height: 4,
                        decoration: BoxDecoration(
                          gradient: AppColors.heroGradientLinear,
                          borderRadius:
                              BorderRadius.circular(AppRadius.full),
                        ),
                      ),
                    ),

                    // Today marker
                    Positioned(
                      top: 22,
                      left: todayPosition.clamp(8.0, width - 8),
                      child: Container(
                        width: 8,
                        height: 20,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius:
                              BorderRadius.circular(AppRadius.full),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primary.withValues(alpha: 0.3),
                              blurRadius: 6,
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                      ),
                    ),

                    // "اليوم" label
                    Positioned(
                      top: 46,
                      left: todayPosition.clamp(0.0, width - 30) - 10,
                      child: Text(
                        'اليوم',
                        style: AppTextStyles.micro.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                    ),

                    // Income source markers
                    ...scheduled.map((source) {
                      final position =
                          (source.dayOfMonth! / daysInMonth) * width;
                      final isPast = source.dayOfMonth! <= today;

                      return Positioned(
                        top: 0,
                        left: position.clamp(12.0, width - 12) - 12,
                        child: _IncomeMarker(
                          source: source,
                          isPast: isPast,
                        ),
                      );
                    }),
                  ],
                );
              },
            ),
          ),

          const SizedBox(height: AppSpacing.space2),

          // Month day labels
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '١',
                style: AppTextStyles.micro.copyWith(
                  color: AppColors.mutedForeground,
                ),
              ),
              Text(
                '$daysInMonth',
                style: AppTextStyles.micro.copyWith(
                  color: AppColors.mutedForeground,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _IncomeMarker extends StatelessWidget {
  final IncomeSourceEntity source;
  final bool isPast;

  const _IncomeMarker({required this.source, required this.isPast});

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message:
          '${source.name} — يوم ${source.dayOfMonth}',
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: isPast
                  ? AppColors.success.withValues(alpha: 0.15)
                  : AppColors.primary.withValues(alpha: 0.15),
              shape: BoxShape.circle,
              border: Border.all(
                color: isPast ? AppColors.success : AppColors.primary,
                width: 2,
              ),
            ),
            child: Center(
              child: Text(
                source.type.icon,
                style: const TextStyle(fontSize: 10),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
