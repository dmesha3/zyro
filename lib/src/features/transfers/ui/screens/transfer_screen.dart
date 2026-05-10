import 'package:flutter/material.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/app_text_field.dart';
import 'package:zyro/src/core/widgets/primary_button.dart';
import 'package:zyro/src/core/widgets/secondary_button.dart';

class TransferScreen extends StatefulWidget {
  const TransferScreen({super.key});

  @override
  State<TransferScreen> createState() => _TransferScreenState();
}

class _TransferScreenState extends State<TransferScreen> {
  final _fromController = TextEditingController(text: '038-302-12');
  final _toController = TextEditingController();
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();

  @override
  void dispose() {
    _fromController.dispose();
    _toController.dispose();
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Transfer')),
      body: ListView(
        padding: const EdgeInsets.all(AppSizes.screenPadding),
        children: [
          SegmentedButton<int>(
            segments: const [
              ButtonSegment(value: 0, label: Text('Account')),
              ButtonSegment(value: 1, label: Text('Bank')),
            ],
            selected: const {0},
            onSelectionChanged: (_) {},
          ),
          const SizedBox(height: AppSizes.xl),
          AppTextField(label: 'From', controller: _fromController),
          const SizedBox(height: AppSizes.lg),
          AppTextField(
              label: 'To', hint: 'Select recipient', controller: _toController),
          const SizedBox(height: AppSizes.lg),
          AppTextField(
            label: 'Amount',
            hint: 'TZS 0',
            controller: _amountController,
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: AppSizes.lg),
          AppTextField(
            label: 'Transaction details',
            controller: _noteController,
            maxLines: 4,
          ),
          const SizedBox(height: AppSizes.xxl),
          PrimaryButton(label: 'Send money', onPressed: () {}),
          const SizedBox(height: AppSizes.md),
          SecondaryButton(label: 'Preview transfer', onPressed: () {}),
        ],
      ),
    );
  }
}
