import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:zyro/src/app/app_routes.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/app_label_field.dart';
import 'package:zyro/src/core/widgets/app_select_field.dart';
import 'package:zyro/src/core/widgets/custom_app_bar.dart';
import 'package:zyro/src/core/widgets/primary_button.dart';

class VerifyYourIdentity extends StatefulWidget {
  const VerifyYourIdentity({super.key});

  @override
  State<VerifyYourIdentity> createState() => _VerifyYourIdentityState();
}

class _VerifyYourIdentityState extends State<VerifyYourIdentity> {
  static const _countries = [
    'Singapore',
    'United States',
    'United Kingdom',
    'Australia',
    'Malaysia',
    'India',
  ];

  static const _documentTypes = [
    "Passport",
    "Driver's License",
    "National ID",
    "Refugee identity document",
  ];

  String? _selectedCountry;
  String? _selectedDocumentType;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: '',
        leadingType: CustomAppBarLeading.back,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.screenPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Verify your identity',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: AppSizes.md),
              Text(
                "This means you'll have money in your account to spend as soon as your card arrives.",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(),
              ),
              const SizedBox(height: AppSizes.xl),
              const AppLabelField("ID issuing country"),
              const SizedBox(height: AppSizes.xs),
              AppSelectField<String>(
                label: '',
                items: _countries,
                value: _selectedCountry,
                displayItem: (c) => c,
                onChanged: (c) => setState(() => _selectedCountry = c),
              ),
              const SizedBox(height: AppSizes.xxl),
              const AppLabelField("Document type"),
              const SizedBox(height: AppSizes.xs),
              AppSelectField<String>(
                label: '',
                items: _documentTypes,
                value: _selectedDocumentType,
                displayItem: (c) => c,
                onChanged: (c) => setState(() => _selectedDocumentType = c),
              ),
              const Spacer(),
              PrimaryButton(
                label: "Next",
                onPressed: () {
                  context.push(AppRoutes.verificationWays);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
