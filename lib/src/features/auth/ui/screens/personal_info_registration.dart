import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:zyro/src/app/app_routes.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/constants/app_status_type.dart';
import 'package:zyro/src/core/widgets/app_label_field.dart';
import 'package:zyro/src/core/widgets/app_select_field.dart';
import 'package:zyro/src/core/widgets/app_status_page.dart';
import 'package:zyro/src/core/widgets/app_text_field.dart';
import 'package:zyro/src/core/widgets/custom_app_bar.dart';
import 'package:zyro/src/core/widgets/primary_button.dart';
import 'package:zyro/src/features/auth/ui/widgets/date_of_birth_field.dart';

class PersonalInfoRegistration extends StatefulWidget {
  const PersonalInfoRegistration({super.key});

  @override
  State<PersonalInfoRegistration> createState() =>
      _PersonalInfoRegistrationState();
}

class _PersonalInfoRegistrationState extends State<PersonalInfoRegistration> {
  String? _selectedCountry;
  late final TextEditingController _firstNameController;
  late final TextEditingController _lastNameController;
  late final TextEditingController _phoneController;

  @override
  void initState() {
    super.initState();
    _firstNameController = TextEditingController();
    _lastNameController = TextEditingController();
    _phoneController = TextEditingController();
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        leadingType: CustomAppBarLeading.close,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.screenPadding),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Tell us about yourself',
                        style:
                            Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                      ),
                      const SizedBox(height: AppSizes.md),
                      const AppLabelField('Country of residence'),
                      const SizedBox(height: AppSizes.xs),
                      AppSelectField<String>(
                        label: '',
                        title: 'Country of residence',
                        value: _selectedCountry,
                        items: const ['Kenya', 'Uganda', 'Tanzania'],
                        displayItem: (country) => country,
                        onChanged: (value) =>
                            setState(() => _selectedCountry = value),
                      ),
                      const SizedBox(height: AppSizes.md),
                      const AppLabelField(
                          'Full legal first and middle name(s)'),
                      const SizedBox(height: AppSizes.xs),
                      AppTextField(
                        label: '',
                        controller: _firstNameController,
                        keyboardType: TextInputType.text,
                      ),
                      const SizedBox(height: AppSizes.md),
                      const AppLabelField('Full legal last name(s)'),
                      const SizedBox(height: AppSizes.xs),
                      AppTextField(
                        label: '',
                        controller: _lastNameController,
                        keyboardType: TextInputType.text,
                      ),
                      const SizedBox(height: AppSizes.md),
                      const AppLabelField('Date of birth'),
                      const SizedBox(height: AppSizes.xs),
                      const DateOfBirthField(),
                      const SizedBox(height: AppSizes.md),
                      const AppLabelField('Phone number'),
                      const SizedBox(height: AppSizes.xs),
                      AppTextField(
                        label: '',
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                      ),
                      const SizedBox(height: AppSizes.md),
                      const SizedBox(height: AppSizes.lg),
                    ],
                  ),
                ),
              ),
              PrimaryButton(
                label: 'Done',
                onPressed: () {
                  // context.push(AppRoutes.setupPin);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => AppStatusPage(
                          type: AppStatusType.success,
                          title: "Password set",
                          message:
                              "Use this password next time you need to unlock this app",
                          onConfirm: () {
                            context.push(AppRoutes.personalInfoRegistration);
                          }),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
