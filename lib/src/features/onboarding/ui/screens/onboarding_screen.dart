import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:zyro/src/app/app_routes.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/primary_button.dart';
import 'package:zyro/src/core/widgets/secondary_button.dart';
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
        title: "160 Countries, 40 Currencies. One Account",
        description: "Check our rates",
        image: "assets/images/onboarding_1.png"),
    OnboardingPage(
        title: "Disappoint Thieves",
        description: "",
        image: "assets/images/onboarding_2.png"),
    OnboardingPage(
        title: "One Account for the all Money in the World",
        description: "",
        image: "assets/images/onboarding_3.png"),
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
              Expanded(
                child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: AppSizes.xl),
                    child: PageView(
                      controller: _pageController,
                      onPageChanged: (index) {
                        ref.read(onboardingStepProvider.notifier).state = index;
                      },
                      children: pages,
                    )),
              ),
              if (!isLastStep) ...{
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
                    if (context.mounted) context.go(AppRoutes.phone);
                  },
                ),
              } else ...{
                Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: PrimaryButton(
                            label: 'Log in',
                            onPressed: () async {
                              await ref
                                  .read(authFlowControllerProvider.notifier)
                                  .completeOnboarding();

                              if (context.mounted) {
                                context.go(AppRoutes.pinLogin);
                              }
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: PrimaryButton(
                            label: 'Register',
                            onPressed: () async {
                              await ref
                                  .read(authFlowControllerProvider.notifier)
                                  .completeOnboarding();

                              if (context.mounted) {
                                context.go(AppRoutes.register);
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    SecondaryButton(
                      label: 'Sign in with Google',
                      prefix: Image.asset(
                        'assets/images/sign_with_google.png',
                        width: 20,
                        height: 20,
                      ),
                      onPressed: () async {
                        await ref
                            .read(authFlowControllerProvider.notifier)
                            .completeOnboarding();

                        // TODO: implement google sign in
                      },
                    ),
                  ],
                )
              }
            ],
          ),
        ),
      ),
    );
  }
}
