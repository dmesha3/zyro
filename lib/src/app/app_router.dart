import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:zyro/src/app/app_routes.dart';
import 'package:zyro/src/features/auth/ui/screens/choose_verification_method.dart';
import 'package:zyro/src/features/auth/ui/screens/create_password_screen.dart';
import 'package:zyro/src/features/auth/ui/screens/login_screen.dart';
import 'package:zyro/src/features/auth/ui/screens/otp_screen.dart';
import 'package:zyro/src/features/auth/ui/screens/personal_info_registration.dart';
import 'package:zyro/src/features/auth/ui/screens/phone_number_screen.dart';
import 'package:zyro/src/features/auth/ui/screens/pin_login_screen.dart';
import 'package:zyro/src/features/auth/ui/screens/pin_setup_screen.dart';
import 'package:zyro/src/features/auth/ui/screens/register_email_phone_screen.dart';
import 'package:zyro/src/features/auth/ui/screens/splash_screen.dart';
import 'package:zyro/src/features/cards/ui/screens/add_money_to_zyro.dart';
import 'package:zyro/src/features/cards/ui/screens/card_screen.dart';
import 'package:zyro/src/features/cards/ui/screens/choose_your_card.dart';
import 'package:zyro/src/features/cards/ui/screens/confirm_your_doc.dart';
import 'package:zyro/src/features/cards/ui/screens/customize_your_card.dart';
import 'package:zyro/src/features/cards/ui/screens/order_your_card.dart';
import 'package:zyro/src/features/cards/ui/screens/pay_with_new_card.dart';
import 'package:zyro/src/features/cards/ui/screens/source_of_income.dart';
import 'package:zyro/src/features/cards/ui/screens/take_your_photo.dart';
import 'package:zyro/src/features/cards/ui/screens/verification_ways.dart';
import 'package:zyro/src/features/cards/ui/screens/verify_your_identity.dart';
import 'package:zyro/src/features/cards/ui/screens/whats_your_account_for.dart';
import 'package:zyro/src/features/cards/ui/screens/yearly_volume.dart';
import 'package:zyro/src/features/home/ui/screens/add_cash_balance_screen.dart';
import 'package:zyro/src/features/home/ui/screens/cash_balance_screen.dart';
import 'package:zyro/src/features/home/ui/screens/cash_payment_details.dart';
import 'package:zyro/src/features/home/ui/screens/home_screen.dart';
import 'package:zyro/src/features/home/ui/screens/interest_screen.dart';
import 'package:zyro/src/features/home/ui/screens/pay_qr_code_screen.dart';
import 'package:zyro/src/features/home/ui/screens/total_balance_screen.dart';
import 'package:zyro/src/features/legal/ui/screens/terms_of_use_screen.dart';
import 'package:zyro/src/features/main/ui/screens/main_screen.dart';
import 'package:zyro/src/features/onboarding/ui/screens/onboarding_screen.dart';
import 'package:zyro/src/features/payments/ui/screens/single_payment_screen.dart';
import 'package:zyro/src/features/profile/ui/screens/profile_screen.dart';
import 'package:zyro/src/features/statistics/ui/screens/statistics_screen.dart';
import 'package:zyro/src/features/transactions/ui/screens/transactions_screen.dart';
import 'package:zyro/src/features/transfers/ui/screens/transfer_screen.dart';
import 'package:zyro/src/features/wallet/ui/screens/wallet_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.onboarding,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) => const RegisterEmailPhoneScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.chooseVerificationMethod,
        builder: (context, state) => const ChooseVerificationMethod(),
      ),
      GoRoute(
        path: AppRoutes.phone,
        builder: (context, state) => const PhoneNumberScreen(),
      ),
      GoRoute(
        path: AppRoutes.terms,
        builder: (context, state) => const TermsOfUseScreen(),
      ),
      GoRoute(
        path: AppRoutes.privacy,
        builder: (context, state) => const PrivacyPolicyScreen(),
      ),
      GoRoute(
        path: AppRoutes.otp,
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
        path: AppRoutes.createPassword,
        builder: (context, state) => const CreatePasswordScreen(),
      ),
      GoRoute(
        path: AppRoutes.personalInfoRegistration,
        builder: (context, state) => const PersonalInfoRegistration(),
      ),
      GoRoute(
        path: AppRoutes.setupPin,
        builder: (context, state) => const PinSetupScreen(),
      ),
      GoRoute(
        path: AppRoutes.pinLogin,
        builder: (context, state) => const PinLoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.main,
        builder: (context, state) => const MainScreen(),
      ),
      GoRoute(
          path: AppRoutes.home,
          builder: (context, state) => const HomeScreen()),
      GoRoute(
        path: AppRoutes.wallet,
        builder: (context, state) => const WalletScreen(),
      ),
      GoRoute(
        path: AppRoutes.totalBalance,
        builder: (context, state) => const TotalBalanceScreen(),
      ),
      GoRoute(
        path: AppRoutes.cashBalance,
        builder: (context, state) => const CashBalanceScreen(),
      ),
      GoRoute(
        path: AppRoutes.addCashBalance,
        builder: (context, state) => const AddCashBalanceScreen(),
      ),
      GoRoute(
        path: AppRoutes.payQrCode,
        builder: (context, state) => const PayQrCodeScreen(),
      ),
      GoRoute(
        path: AppRoutes.cashPaymentDetails,
        builder: (context, state) => const CashPaymentDetails(),
      ),
      GoRoute(
        path: AppRoutes.interestBalacne,
        builder: (context, state) => const InterestScreen(),
      ),
      GoRoute(
        path: AppRoutes.cards,
        builder: (context, state) => const CardScreen(),
      ),
      GoRoute(
        path: AppRoutes.chooseYourCard,
        builder: (context, state) => const ChooseYourCard(),
      ),
      GoRoute(
        path: AppRoutes.orderYourCard,
        builder: (context, state) => const OrderYourCard(),
      ),
      GoRoute(
        path: AppRoutes.customizeYourCard,
        builder: (context, state) => const CustomizeYourCard(),
      ),
      GoRoute(
        path: AppRoutes.addMoneyToZyro,
        builder: (context, state) => const AddMoneyToZyro(),
      ),
      GoRoute(
        path: AppRoutes.verificationWays,
        builder: (context, state) => const VerificationWays(),
      ),
      GoRoute(
        path: AppRoutes.verifyYourIdentity,
        builder: (context, state) => const VerifyYourIdentity(),
      ),
      GoRoute(
        path: AppRoutes.takeYourPhoto,
        builder: (context, state) => const TakeYourPhoto(),
      ),
      GoRoute(
        path: AppRoutes.confirmYourDoc,
        builder: (context, state) => const ConfirmYourDoc(),
      ),
      GoRoute(
        path: AppRoutes.whatsYourAccountFor,
        builder: (context, state) => const WhatsYourAccountFor(),
      ),
      GoRoute(
        path: AppRoutes.yearlyVolume,
        builder: (context, state) => const YearlyVolume(),
      ),
      GoRoute(
        path: AppRoutes.sourceOfIncome,
        builder: (context, state) => const SourceOfIncome(),
      ),
      GoRoute(
        path: AppRoutes.payWithNewCard,
        builder: (context, state) => const PayWithNewCard(),
      ),
      GoRoute(
        path: AppRoutes.transfer,
        builder: (context, state) => const TransferScreen(),
      ),
      GoRoute(
        path: AppRoutes.payment,
        builder: (context, state) => const SinglePaymentScreen(),
      ),
      GoRoute(
        path: AppRoutes.statistics,
        builder: (context, state) => const StatisticsScreen(),
      ),
      GoRoute(
        path: AppRoutes.transactions,
        builder: (context, state) => const TransactionsScreen(),
      ),
      GoRoute(
        path: AppRoutes.profile,
        builder: (context, state) => const ProfileScreen(),
      ),
    ],
  );
});
