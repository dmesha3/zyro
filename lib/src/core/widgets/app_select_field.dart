import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';

class AppSelectField<T> extends StatelessWidget {
  const AppSelectField({
    required this.label,
    required this.items,
    required this.displayItem,
    this.value,
    this.onChanged,
    this.hint,
    this.prefixIcon,
    this.errorText,
    this.title = "Select",
    super.key,
  });

  final String label;
  final T? value;
  final List<T> items;
  final String Function(T) displayItem;
  final ValueChanged<T?>? onChanged;
  final String? hint;
  final IconData? prefixIcon;
  final String title;
  final String? errorText;

  void _showPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.background,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSizes.radiusSm),
        ),
      ),
      builder: (sheetContext) {
        return DraggableScrollableSheet(
          initialChildSize: 0.92,
          minChildSize: 0.5,
          maxChildSize: 0.95,
          expand: false,
          builder: (_, scrollController) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSizes.screenPadding,
                  vertical: AppSizes.md,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _HugeIconButton(
                      icon: HugeIcons.strokeRoundedCancel01,
                      tooltip:
                          MaterialLocalizations.of(context).closeButtonTooltip,
                      color: AppColors.textPrimary,
                      size: 22,
                      strokeWidth: 2,
                      onPressed: () => Navigator.maybePop(context),
                    ),
                    const SizedBox(
                      height: AppSizes.lg,
                    ),
                    Text(
                      title,
                      textAlign: TextAlign.start,
                      style: Theme.of(context)
                          .textTheme
                          .headlineMedium
                          ?.copyWith(fontWeight: FontWeight.w500),
                    ),
                    if (label.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 8, bottom: 4),
                        child: Text(
                          label,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                    Expanded(
                      child: ListView.builder(
                        controller: scrollController,
                        itemCount: items.length,
                        itemBuilder: (_, i) {
                          final item = items[i];
                          final selected = item == value;
                          return ListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Text(displayItem(item)),
                            trailing: selected
                                ? const Icon(Icons.check, size: 20)
                                : null,
                            onTap: () {
                              Navigator.pop(sheetContext);
                              onChanged?.call(item);
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    const borderRadius = BorderRadius.all(
      Radius.circular(AppSizes.radiusSm),
    );
    const inactiveBorder = OutlineInputBorder(
      borderRadius: borderRadius,
      borderSide: BorderSide(
        color: AppColors.black,
        width: 0.6,
      ),
    );
    const activeBorder = OutlineInputBorder(
      borderRadius: borderRadius,
      borderSide: BorderSide(
        color: AppColors.black,
        width: 1.4,
      ),
    );

    final displayText = value != null ? displayItem(value!) : null;

    return GestureDetector(
      onTap: () => _showPicker(context),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          isDense: true,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 12,
          ),
          labelStyle: const TextStyle(color: AppColors.black),
          floatingLabelStyle: const TextStyle(color: AppColors.black),
          hintStyle: const TextStyle(color: AppColors.black),
          prefixIcon: prefixIcon == null
              ? null
              : Icon(prefixIcon, color: AppColors.black),
          errorText: errorText,
          filled: false,
          enabledBorder: inactiveBorder,
          disabledBorder: inactiveBorder,
          border: inactiveBorder,
          focusedBorder: activeBorder,
          errorBorder: inactiveBorder,
          focusedErrorBorder: activeBorder,
          suffixIcon: const Icon(
            Icons.keyboard_arrow_down,
            color: AppColors.black,
          ),
        ),
        child: Text(
          displayText ?? '',
          style: TextStyle(
            color: displayText != null ? AppColors.black : null,
          ),
        ),
      ),
    );
  }
}

class _HugeIconButton extends StatelessWidget {
  const _HugeIconButton({
    required this.icon,
    required this.tooltip,
    required this.color,
    required this.size,
    required this.strokeWidth,
    required this.onPressed,
  });

  final List<List<dynamic>> icon;
  final String tooltip;
  final Color color;
  final double size;
  final double strokeWidth;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    const double internalPadding = 18.0;
    final double totalSize = size + internalPadding;

    return Container(
      height: totalSize,
      width: totalSize,
      decoration: BoxDecoration(
        color: AppColors.black.withAlpha((0.05 * 255).toInt()),
        shape: BoxShape.circle,
      ),
      child: IconButton(
        onPressed: onPressed,
        tooltip: tooltip,
        padding: EdgeInsets.zero,
        icon: HugeIcon(
          icon: icon,
          color: color.withAlpha((0.8 * 255).toInt()),
          size: size,
        ),
      ),
    );
  }
}
