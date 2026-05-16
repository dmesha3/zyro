import 'package:flutter/material.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/app_text_field.dart';
import 'package:zyro/src/core/widgets/custom_app_bar.dart';

class RegisterEmailPhoneScreen extends StatelessWidget {
  const RegisterEmailPhoneScreen({super.key});

  // final TextEditingController _phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final TextEditingController _emailController = TextEditingController();
    
    return Scaffold(
      appBar: const CustomAppBar(
        leadingType: CustomAppBarLeading.close,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.screenPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Enter your email address',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              
              const SizedBox(height: AppSizes.sm),

              Text(
                'Your email',
                style: Theme.of(context).textTheme.bodyMedium,
              ),

              const SizedBox(height: AppSizes.sm),

              AppTextField(
                label: 'Mobile number',
                controller: _emailController,
                keyboardType: TextInputType.phone,
                prefixIcon: Icons.phone_rounded,
              ),
              
            ],
          )
        ),
      ),
    );
  }
}
