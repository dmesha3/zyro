import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zyro/src/app/app_routes.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/custom_app_bar.dart';
import 'package:zyro/src/core/widgets/primary_button.dart';
import 'package:zyro/src/features/cards/ui/widgets/your_card_widget.dart';

class CustomizeYourCard extends StatefulWidget {
  const CustomizeYourCard({super.key});

  @override
  State<CustomizeYourCard> createState() => _CustomizeYourCardState();
}

class _CustomizeYourCardState extends State<CustomizeYourCard> {
  static const _cardAssets = [
    "assets/images/visa/zyro_visa_green_card.png",
    "assets/images/visa/zyro_visa_blue_card.png",
    "assets/images/visa/zyro_visa_orange_card.png",
    "assets/images/visa/zyro_visa_red_card.png",
  ];

  int _selectedIndex = 0;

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
                'Customize your card',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: AppSizes.lg),
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        _cardAssets[_selectedIndex],
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(height: AppSizes.lg),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          _cardAssets.length,
                          (index) => _CardColorAvatar(
                            assetPath: _cardAssets[index],
                            isSelected: index == _selectedIndex,
                            onTap: () => setState(() => _selectedIndex = index),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const Spacer(),
              PrimaryButton(
                label: "Confirm",
                onPressed: () {
                  context.push(AppRoutes.addMoneyToZyro);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CardColorAvatar extends StatelessWidget {
  final String assetPath;
  final bool isSelected;
  final VoidCallback onTap;

  const _CardColorAvatar({
    required this.assetPath,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.sm),
      child: GestureDetector(
        onTap: onTap,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  // Thin border as requested
                  color: isSelected ? AppColors.secondary : AppColors.gray,
                  width: 1,
                ),
              ),
              child: ClipOval(
                child: Transform.scale(
                  scale: 2.2,
                  child: Image.asset(
                    assetPath,
                    fit: BoxFit.fitHeight,
                  ),
                ),
              ),
            ),
            if (isSelected)
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  padding: const EdgeInsets.all(1),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                  child: const HugeIcon(
                    icon: HugeIcons.strokeRoundedCheckmarkCircle01,
                    color: AppColors.secondary,
                    size: 18,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
