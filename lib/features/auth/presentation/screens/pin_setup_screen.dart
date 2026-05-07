import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:zyro/app/router/app_routes.dart';
import 'package:zyro/core/constants/app_colors.dart';
import 'package:zyro/core/constants/app_spacing.dart';
import 'package:zyro/core/storage/secure_storage_service.dart';
import 'package:zyro/core/widgets/app_button.dart';
import 'package:zyro/core/widgets/app_text_field.dart';
import 'package:zyro/features/auth/presentation/providers/auth_flow_provider.dart';

class PinSetupScreen extends ConsumerStatefulWidget {
  const PinSetupScreen({super.key});

  @override
  ConsumerState<PinSetupScreen> createState() => _PinSetupScreenState();
}

class _PinSetupScreenState extends ConsumerState<PinSetupScreen> {
  final _pinController = TextEditingController();

  @override
  void dispose() {
    _pinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            Text('Create your PIN',
                style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 8),
            const Text(
              'Use a 4-digit PIN for fast, secure access to Zyro.',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 16),
            ),
            const SizedBox(height: 34),
            AppTextField(
              label: '4-digit PIN',
              hint: '••••',
              controller: _pinController,
              keyboardType: TextInputType.number,
              obscureText: true,
              maxLength: 4,
              prefixIcon: Icons.pin_rounded,
            ),
            const SizedBox(height: 18),
            AppButton(
              label: 'Finish setup',
              icon: Icons.lock_rounded,
              onPressed: () async {
                ref.read(authFlowProvider.notifier).setPin(_pinController.text);
                await ref.read(secureStorageProvider).setPinConfigured();
                if (context.mounted) context.go(AppRoutes.dashboard);
              },
            ),
          ],
        ),
      ),
    );
  }
}
