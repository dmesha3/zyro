import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/primary_button.dart';
import 'package:zyro/src/features/auth/ui/controllers/auth_flow_controller.dart';
import 'package:zyro/src/features/onboarding/ui/widgets/onboarding_page.dart';
import 'package:zyro/src/features/onboarding/ui/widgets/step_progress_bar.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final PageController _pageController = PageController();
  final onboardingStepProvider = StateProvider<int>((ref) => 0);

  final pages = const [
    OnboardingPage(
        title: "Page 1",
        description: "Description 1",
        image: "assets/images/onboarding_1.png"),
    OnboardingPage(
        title: "Page 2",
        description: "Description 2",
        image: "assets/images/onboarding_1.png"),
    OnboardingPage(
        title: "Page 3",
        description: "Description 3",
        image: "assets/images/onboarding_1.png"),
  ];

  @override
  Widget build(BuildContext context) {
    final currentStep = ref.watch(onboardingStepProvider);
    final isLastStep = currentStep == pages.length - 1;

    return Scaffold(
      backgroundColor: AppColors.bgGray100,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.screenPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              StepProgressBar(
                currentStep: currentStep,
                totalSteps: pages.length,
              ),
              const SizedBox(
                height: AppSizes.lg,
              ),
              Container(
                  height: 310,
                  width: double.infinity,
                  padding: const EdgeInsets.all(AppSizes.xl),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(32),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.12),
                    ),
                  ),
                  child: PageView(
                    controller: _pageController,
                    onPageChanged: (index) {
                      ref.read(onboardingStepProvider.notifier).state = index;
                    },
                    children: pages,
                  )),
              const Spacer(),
              PrimaryButton(
                label: 'Get Started',
                onPressed: () async {
                  if (!isLastStep) {
                    _pageController.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.ease,
                    );
                    return;
                  }
                  await ref
                      .read(authFlowControllerProvider.notifier)
                      .completeOnboarding();
                  if (context.mounted) context.go('/phone');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
