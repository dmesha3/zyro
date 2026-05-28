import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:zyro/src/app/app_routes.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/custom_app_bar.dart';
import 'package:zyro/src/core/widgets/primary_button.dart';
import 'package:zyro/src/core/widgets/secondary_button.dart';

class ConfirmYourDoc extends StatefulWidget {
  const ConfirmYourDoc({super.key});

  @override
  State<ConfirmYourDoc> createState() => _ConfirmYourDocState();
}

class _ConfirmYourDocState extends State<ConfirmYourDoc> {
  final ScrollController _scrollController = ScrollController();
  bool _showAppBarTitle = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      final show = _scrollController.offset > 80;
      if (show != _showAppBarTitle) {
        setState(() => _showAppBarTitle = show);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: _showAppBarTitle ? 'Is everything okay?' : '',
        leadingType: CustomAppBarLeading.back,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          controller: _scrollController,
          child: Padding(
            padding: const EdgeInsets.all(AppSizes.screenPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Is everything okay?',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const SizedBox(height: AppSizes.md),
                Text(
                  "Check that all the details are easy to read with no glare or blur.",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(),
                ),
                const SizedBox(height: AppSizes.xxl),
                Text(
                  "Front side of your ID.",
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: AppSizes.xs),
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppSizes.radiusSm),
                  child: Image.asset(
                    "assets/images/national_id.png",
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: AppSizes.xxl),
                Text(
                  "Back side of your ID.",
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: AppSizes.xs),
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppSizes.radiusSm),
                  child: Image.asset(
                    "assets/images/national_id.png",
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: AppSizes.xxl),
                PrimaryButton(
                  label: "Submit",
                  onPressed: () {
                    context.push(AppRoutes.whatsYourAccountFor);
                  },
                ),
                const SizedBox(height: AppSizes.md),
                SecondaryButton(
                  label: "Retake front side",
                  onPressed: () {
                    // context.push(AppRoutes.verificationWays);
                  },
                ),
                const SizedBox(height: AppSizes.md),
                SecondaryButton(
                  label: "Retake back side",
                  onPressed: () {
                    // context.push(AppRoutes.verificationWays);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
