import 'package:flutter/material.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/custom_app_bar.dart';

class TermsOfUseScreen extends StatelessWidget {
  const TermsOfUseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _LegalDocumentScreen(
      title: 'Terms of Use',
      updatedAt: 'Last updated May 16, 2026',
      intro:
          'These terms explain how you can use Zyro safely, responsibly, and with confidence.',
      sections: [
        _LegalSection(
          title: 'Using Zyro',
          body:
              'You agree to use Zyro for lawful personal or business finance activity. Keep your login details private and tell us quickly if you notice activity you do not recognize.',
        ),
        _LegalSection(
          title: 'Your Account',
          body:
              'You are responsible for the information you provide during registration. It should be accurate, current, and belong to you.',
        ),
        _LegalSection(
          title: 'Payments and Transfers',
          body:
              'Before confirming a payment or transfer, review the recipient, amount, fees, and currency details. Completed transactions may not always be reversible.',
        ),
        _LegalSection(
          title: 'Security',
          body:
              'We use security controls to help protect your account. You also agree not to bypass, misuse, or interfere with Zyro systems.',
        ),
        _LegalSection(
          title: 'Changes to Terms',
          body:
              'We may update these terms as Zyro grows. If changes are important, we will make reasonable efforts to notify you before they take effect.',
        ),
      ],
    );
  }
}

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _LegalDocumentScreen(
      title: 'Privacy Policy',
      updatedAt: 'Last updated May 16, 2026',
      intro:
          'This policy explains what information Zyro collects, why we collect it, and how we protect it.',
      sections: [
        _LegalSection(
          title: 'Information We Collect',
          body:
              'We may collect details you provide, such as your name, email, phone number, account preferences, and transaction information needed to deliver Zyro services.',
        ),
        _LegalSection(
          title: 'How We Use Information',
          body:
              'We use information to create your account, secure access, process activity, improve the product, prevent fraud, and provide support.',
        ),
        _LegalSection(
          title: 'Sharing Information',
          body:
              'We do not sell your personal information. We only share information with trusted service providers, legal authorities when required, or partners needed to complete your requested actions.',
        ),
        _LegalSection(
          title: 'Data Protection',
          body:
              'We apply technical and organizational safeguards designed to protect your information from unauthorized access, loss, misuse, or disclosure.',
        ),
        _LegalSection(
          title: 'Your Choices',
          body:
              'You can request updates, corrections, or deletion of eligible personal information. Some records may need to be retained for legal, security, or financial compliance.',
        ),
      ],
    );
  }
}

class _LegalDocumentScreen extends StatelessWidget {
  const _LegalDocumentScreen({
    required this.title,
    required this.updatedAt,
    required this.intro,
    required this.sections,
  });

  final String title;
  final String updatedAt;
  final String intro;
  final List<_LegalSection> sections;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: title,
        leadingType: CustomAppBarLeading.back,
        showBorder: true,
        titleStyle: textTheme.titleMedium?.copyWith(
          color: AppColors.black,
          fontWeight: FontWeight.w700,
        ),
      ),
      body: SafeArea(
        child: ListView.separated(
          padding: const EdgeInsets.fromLTRB(
            AppSizes.screenPadding,
            AppSizes.lg,
            AppSizes.screenPadding,
            AppSizes.xxl,
          ),
          itemBuilder: (context, index) {
            if (index == 0) {
              return _LegalHeader(
                title: title,
                updatedAt: updatedAt,
                intro: intro,
              );
            }

            final section = sections[index - 1];
            return _LegalSectionBlock(section: section);
          },
          separatorBuilder: (context, index) => const SizedBox(
            height: AppSizes.lg,
          ),
          itemCount: sections.length + 1,
        ),
      ),
    );
  }
}

class _LegalHeader extends StatelessWidget {
  const _LegalHeader({
    required this.title,
    required this.updatedAt,
    required this.intro,
  });

  final String title;
  final String updatedAt;
  final String intro;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: textTheme.headlineMedium?.copyWith(
            color: AppColors.black,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: AppSizes.sm),
        Text(
          updatedAt,
          style: textTheme.bodyMedium?.copyWith(
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppSizes.lg),
        DecoratedBox(
          decoration: BoxDecoration(
            color: AppColors.primary.withAlpha((0.18 * 255).round()),
            borderRadius: BorderRadius.circular(AppSizes.radiusSm),
            border: Border.all(color: AppColors.black),
          ),
          child: Padding(
            padding: const EdgeInsets.all(AppSizes.lg),
            child: Text(
              intro,
              style: textTheme.bodyLarge?.copyWith(
                color: AppColors.black,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _LegalSectionBlock extends StatelessWidget {
  const _LegalSectionBlock({required this.section});

  final _LegalSection section;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return DecoratedBox(
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(color: AppColors.border),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: AppSizes.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              section.title,
              style: textTheme.titleMedium?.copyWith(
                color: AppColors.black,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: AppSizes.sm),
            Text(
              section.body,
              style: textTheme.bodyLarge?.copyWith(
                color: AppColors.textSecondary,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LegalSection {
  const _LegalSection({
    required this.title,
    required this.body,
  });

  final String title;
  final String body;
}
