import 'package:bypayed/core/constants/app_routes.dart';
import 'package:bypayed/core/di/injection_container.dart';
import 'package:bypayed/core/theme/app_colors.dart';
import 'package:bypayed/core/theme/app_spacing.dart';
import 'package:bypayed/core/theme/app_text_styles.dart';
import 'package:bypayed/features/onboarding/data/models/onboarding_data.dart';
import 'package:bypayed/features/onboarding/presentation/widgets/onboarding_button.dart';
import 'package:bypayed/features/onboarding/presentation/widgets/onboarding_illustration.dart';
import 'package:bypayed/features/onboarding/presentation/widgets/onboarding_indicator.dart';
import 'package:bypayed/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _completeOnboarding() async {
    final prefs = sl<SharedPreferences>();
    await prefs.setBool('has_seen_onboarding', true);
    if (mounted) {
      context.go(AppRoutes.main);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLastPage = _currentIndex == OnboardingData.pages.length - 1;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // ── Skip button ──
            Padding(
              padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () {
                      _completeOnboarding();
                    },
                    child: Text(AppLocalizations.of(context)!.onboardingSkip),
                  ),
                ],
              ),
            ),

            // ── PageView ──
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
                itemCount: OnboardingData.pages.length,
                itemBuilder: (context, index) {
                  final page = OnboardingData.pages[index];
                  final l10n = AppLocalizations.of(context)!;
                  final titles = [
                    l10n.onboardingTitle1,
                    l10n.onboardingTitle2,
                    l10n.onboardingTitle3,
                  ];
                  final descriptions = [
                    l10n.onboardingDesc1,
                    l10n.onboardingDesc2,
                    l10n.onboardingDesc3,
                  ];
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.screenHorizontal,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        OnboardingIllustration(
                          pageNumber: page.pageNumber,
                          icon: page.icon,
                        ),
                        const SizedBox(height: AppSpacing.space8),
                        Text(
                          titles[index],
                          style: AppTextStyles.title.copyWith(
                            color: AppColors.foreground,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppSpacing.space4),
                        Text(
                          descriptions[index],
                          style: AppTextStyles.body.copyWith(
                            color: AppColors.mutedForeground,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // ── Indicator ──
            OnboardingIndicator(
              currentIndex: _currentIndex,
              totalPages: OnboardingData.pages.length,
            ),

            const SizedBox(height: AppSpacing.space8),

            // ── CTA button ──
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.screenHorizontal,
              ),

              child: OnboardingButton(
                text: isLastPage
                    ? AppLocalizations.of(context)!.onboardingStart
                    : AppLocalizations.of(context)!.onboardingNext,
                onPressed: () {
                  if (isLastPage) {
                    _completeOnboarding();
                  } else {
                    _pageController.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  }
                },
              ),
            ),

            const SizedBox(height: AppSpacing.space8),
            const SizedBox(height: AppSpacing.space8),

            const SizedBox(height: AppSpacing.space8),
          ],
        ),
      ),
    );
  }
}
