import 'package:flutter/material.dart';
import 'package:zyro/src/core/constants/app_colors.dart';

class NumberPad extends StatelessWidget {
  const NumberPad({
    required this.onNumber,
    required this.onBackspace,
    super.key,
  });

  final ValueChanged<String> onNumber;
  final VoidCallback onBackspace;

  @override
  Widget build(BuildContext context) {
    final keys = ['1', '2', '3', '4', '5', '6', '7', '8', '9', '', '0', 'back'];
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: keys.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 1.7,
      ),
      itemBuilder: (context, index) {
        final key = keys[index];
        if (key.isEmpty) return const SizedBox.shrink();
        return TextButton(
          onPressed: key == 'back' ? onBackspace : () => onNumber(key),
          child: key == 'back'
              ? const Icon(Icons.backspace_outlined,
                  color: AppColors.mutedOnDark)
              : Text(
                  key,
                  style: const TextStyle(
                    color: AppColors.textOnDark,
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                  ),
                ),
        );
      },
    );
  }
}
