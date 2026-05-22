import 'package:flutter/material.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/constants/app_status_type.dart';
import 'package:zyro/src/core/widgets/primary_button.dart';

class AppStatusPage extends StatelessWidget {
  final AppStatusType type;
  final String title;
  final String message;
  final Color backgroundColor;
  final VoidCallback onConfirm;

  const AppStatusPage({
    super.key,
    required this.type,
    required this.title,
    required this.message,
    this.backgroundColor = AppColors.background,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: backgroundColor,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppSizes.screenPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        "assets/images/types/success.png",
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(
                        height: AppSizes.lg,
                      ),
                      Text(
                        title.toUpperCase(),
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.headlineLarge,
                      ),
                      const SizedBox(
                        height: AppSizes.md,
                      ),
                      Text(
                        message,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: AppColors.textSecondary,
                            ),
                      ),
                    ],
                  ),
                ),
                PrimaryButton(label: "Close", onPressed: onConfirm),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
