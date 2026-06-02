import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/mixins/keyboard_done_overlay_mixin.dart';
import 'package:zyro/src/core/widgets/custom_app_bar.dart';

class AddCashBalance extends StatefulWidget {
  const AddCashBalance({super.key});

  @override
  State<AddCashBalance> createState() => _AddCashBalanceState();
}

class _AddCashBalanceState extends State<AddCashBalance>
    with KeyboardDoneOverlayMixin {
  final TextEditingController _amountController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: '',
        leadingType: CustomAppBarLeading.back,
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(AppSizes.screenPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "You add",
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: AppSizes.lg),
                  TextField(
                    controller: _amountController,
                    focusNode: numericFocusNode,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[\d.]')),
                    ],
                    textAlign: TextAlign.end,
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                        fontSize: AppSizes.radius4xl,
                        fontWeight: FontWeight.w900),
                    decoration: const InputDecoration(
                      hintText: "0.00",
                      hintStyle: TextStyle(
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w900,
                      ),
                      contentPadding: EdgeInsets.only(right: AppSizes.xs),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      filled: false,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
