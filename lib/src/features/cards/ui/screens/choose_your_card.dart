import 'package:flutter/material.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/custom_app_bar.dart';
import 'package:zyro/src/features/cards/ui/widgets/your_card_widget.dart';

class ChooseYourCard extends StatelessWidget {
  const ChooseYourCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: '',
        leadingType: CustomAppBarLeading.close,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(AppSizes.screenPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Choose your debit card',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const SizedBox(height: AppSizes.lg),
                const YourCardWidget(
                  title: "DIGITAL",
                  description:
                      "A card that lives online and works everywhere. Easy, secure, and always on hand.",
                  priceType: "Free",
                  image: "assets/images/visa/zyro_visa_green_card.png",
                  buttonText: "Get it instantly",
                ),
                const SizedBox(height: AppSizes.xl),
                const YourCardWidget(
                  title: "PHYSICAL",
                  description:
                      "Spend and withdraw money around the world. In your wallet and on your side",
                  priceType: "99 USD",
                  image: "assets/images/physical_card.png",
                  buttonText: "Get it instantly",
                ),
                const SizedBox(height: AppSizes.lg),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
