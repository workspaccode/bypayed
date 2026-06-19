import 'package:bypayed/core/constants/app_routes.dart';
import 'package:bypayed/core/theme/app_colors.dart';
import 'package:bypayed/core/theme/app_radius.dart';
import 'package:bypayed/core/theme/app_spacing.dart';
import 'package:bypayed/features/main_layout/presentation/widgets/custom_bottom_nav_item.dart';
import 'package:bypayed/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomBottomNav extends StatefulWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const CustomBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  State<CustomBottomNav> createState() => _CustomBottomNavState();
}

class _CustomBottomNavState extends State<CustomBottomNav> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return SizedBox(
      height: 80,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.card95,
                border: Border(
                  top: BorderSide(color: AppColors.border50, width: 1),
                ),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(AppRadius.xxxl),
                  topRight: Radius.circular(AppRadius.xxxl),
                ),
                boxShadow: const [
                  BoxShadow(
                    color: AppColors.border50,
                    blurRadius: 20,
                    offset: Offset(0, -4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  // 🏠 الرئيسية
                  Expanded(
                    child: CustomBottomNavItem(
                      icon: Icons.home_rounded,
                      label: l10n.home,
                      isSelected: widget.currentIndex == 0,
                      onTap: () => widget.onTap(0),
                    ),
                  ),
                  // 💰 المالية
                  Expanded(
                    child: CustomBottomNavItem(
                      icon: Icons.account_balance_wallet_rounded,
                      label: l10n.finance,
                      isSelected: widget.currentIndex == 1,
                      onTap: () => widget.onTap(1),
                    ),
                  ),
                  // FAB spacer
                  const SizedBox(width: AppSpacing.space10 * 1.8),
                  // ⭐ الأهداف
                  Expanded(
                    child: CustomBottomNavItem(
                      icon: Icons.flag_rounded,
                      label: l10n.goals,
                      isSelected: widget.currentIndex == 2,
                      onTap: () => widget.onTap(2),
                    ),
                  ),
                  // 🛒 المستلزمات
                  Expanded(
                    child: CustomBottomNavItem(
                      icon: Icons.shopping_bag_rounded,
                      label: l10n.supplies,
                      isSelected: widget.currentIndex == 3,
                      onTap: () => widget.onTap(3),
                    ),
                  ),
                  // 👤 الملف
                  Expanded(
                    child: CustomBottomNavItem(
                      icon: Icons.person_rounded,
                      label: l10n.profile,
                      isSelected: widget.currentIndex == 4,
                      onTap: () => widget.onTap(4),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: -30,
            left: 0,
            right: 0,
            child: Center(
              child: GestureDetector(
                onTap: () {
                  context.push(
                    AppRoutes.addTransaction,
                    extra: {'isExpense': true},
                  );
                },
                child: Container(
                  width: 68,
                  height: 68,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: AppColors.ctaGradientLinear,
                    boxShadow: const [
                      BoxShadow(
                        color: AppColors.fabGlow,
                        blurRadius: 30,
                        spreadRadius: 6,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.add_rounded,
                    color: AppColors.primaryForeground,
                    size: 30,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
