import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:zyro/app/router/app_routes.dart';
import 'package:zyro/features/auth/presentation/screens/login_screen.dart';
import 'package:zyro/features/auth/presentation/screens/otp_verification_screen.dart';
import 'package:zyro/features/auth/presentation/screens/pin_setup_screen.dart';
import 'package:zyro/features/auth/presentation/screens/splash_screen.dart';
import 'package:zyro/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:zyro/features/onboarding/presentation/screens/onboarding_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [
      GoRoute(
          path: AppRoutes.splash,
          builder: (context, state) => const SplashScreen()),
      GoRoute(
          path: AppRoutes.onboarding,
          builder: (context, state) => const OnboardingScreen()),
      GoRoute(
          path: AppRoutes.login,
          builder: (context, state) => const LoginScreen()),
      GoRoute(
          path: AppRoutes.otp,
          builder: (context, state) => const OtpVerificationScreen()),
      GoRoute(
          path: AppRoutes.pinSetup,
          builder: (context, state) => const PinSetupScreen()),
      GoRoute(
          path: AppRoutes.dashboard,
          builder: (context, state) => const DashboardScreen()),
    ],
  );
});
