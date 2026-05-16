import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:zyro/src/features/auth/ui/screens/create_password_screen.dart';
import 'package:zyro/src/features/auth/ui/screens/otp_screen.dart';
import 'package:zyro/src/features/auth/ui/screens/phone_number_screen.dart';
import 'package:zyro/src/features/auth/ui/screens/pin_login_screen.dart';
import 'package:zyro/src/features/auth/ui/screens/pin_setup_screen.dart';
import 'package:zyro/src/features/auth/ui/screens/register_email_phone_screen.dart';
import 'package:zyro/src/features/auth/ui/screens/splash_screen.dart';
import 'package:zyro/src/features/dashboard/ui/screens/dashboard_screen.dart';
import 'package:zyro/src/features/legal/ui/screens/terms_of_use_screen.dart';
import 'package:zyro/src/features/onboarding/ui/screens/onboarding_screen.dart';
import 'package:zyro/src/features/payments/ui/screens/single_payment_screen.dart';
import 'package:zyro/src/features/profile/ui/screens/profile_screen.dart';
import 'package:zyro/src/features/statistics/ui/screens/statistics_screen.dart';
import 'package:zyro/src/features/transactions/ui/screens/transactions_screen.dart';
import 'package:zyro/src/features/transfers/ui/screens/transfer_screen.dart';
import 'package:zyro/src/features/wallet/ui/screens/wallet_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const SplashScreen()),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
          path: '/register',
          builder: (context, state) => const RegisterEmailPhoneScreen()),
      GoRoute(
          path: '/phone',
          builder: (context, state) => const PhoneNumberScreen()),
      GoRoute(
          path: '/terms',
          builder: (context, state) => const TermsOfUseScreen()),
      GoRoute(
          path: '/privacy',
          builder: (context, state) => const PrivacyPolicyScreen()),
      GoRoute(
        path: '/otp',
        builder: (context, state) {
          final extra = state.extra;
          final data = extra is Map ? extra : const {};

          return OtpScreen(
            contact: data['contact']?.toString() ?? '',
            method: data['method']?.toString() ?? 'email',
          );
        },
      ),
      GoRoute(
          path: '/create-password',
          builder: (context, state) => const CreatePasswordScreen()),
      GoRoute(
          path: '/setup-pin',
          builder: (context, state) => const PinSetupScreen()),
      GoRoute(
          path: '/pin-login',
          builder: (context, state) => const PinLoginScreen()),
      GoRoute(
          path: '/dashboard',
          builder: (context, state) => const DashboardScreen()),
      GoRoute(
          path: '/wallet', builder: (context, state) => const WalletScreen()),
      GoRoute(
          path: '/cards', builder: (context, state) => const WalletScreen()),
      GoRoute(
          path: '/transfer',
          builder: (context, state) => const TransferScreen()),
      GoRoute(
          path: '/payment',
          builder: (context, state) => const SinglePaymentScreen()),
      GoRoute(
          path: '/statistics',
          builder: (context, state) => const StatisticsScreen()),
      GoRoute(
          path: '/transactions',
          builder: (context, state) => const TransactionsScreen()),
      GoRoute(
          path: '/profile', builder: (context, state) => const ProfileScreen()),
    ],
  );
});
