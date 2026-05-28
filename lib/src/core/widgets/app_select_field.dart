import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';
import 'package:zyro/src/core/widgets/hugeicon_close_button.dart';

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
    this.showSearch = false,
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
  final bool showSearch;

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
        return _PickerContent<T>(
          items: items,
          value: value,
          title: title,
          label: label,
          showSearch: showSearch,
          displayItem: displayItem,
          onChanged: onChanged,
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

class _PickerContent<T> extends StatefulWidget {
  final List<T> items;
  final T? value;
  final String title;
  final String label;
  final bool showSearch;
  final String Function(T) displayItem;
  final ValueChanged<T?>? onChanged;

  const _PickerContent({
    required this.items,
    required this.value,
    required this.title,
    required this.label,
    required this.showSearch,
    required this.displayItem,
    required this.onChanged,
  });

  @override
  State<_PickerContent<T>> createState() => _PickerContentState<T>();
}

class _PickerContentState<T> extends State<_PickerContent<T>> {
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<T> get _filtered {
    if (!widget.showSearch || _query.isEmpty) return widget.items;
    return widget.items
        .where(
          (item) => widget
              .displayItem(item)
              .toLowerCase()
              .contains(_query.toLowerCase()),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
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
                HugeIconCloseButton(
                  icon: HugeIcons.strokeRoundedCancel01,
                  tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                  color: AppColors.textPrimary,
                  size: 22,
                  strokeWidth: 2,
                  onPressed: () => Navigator.maybePop(context),
                ),
                const SizedBox(height: AppSizes.lg),
                Text(
                  widget.title,
                  textAlign: TextAlign.start,
                  style: Theme.of(context)
                      .textTheme
                      .headlineMedium
                      ?.copyWith(fontWeight: FontWeight.w500),
                ),
                if (widget.label.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 8, bottom: 4),
                    child: Text(
                      widget.label,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                if (widget.showSearch) ...[
                  const SizedBox(height: AppSizes.sm),
                  TextField(
                    controller: _searchController,
                    onChanged: (v) => setState(() => _query = v),
                    cursorColor: AppColors.textPrimary,
                    decoration: const InputDecoration(
                      prefixIcon: CircleAvatar(
                        backgroundColor: Colors.transparent,
                        child: HugeIcon(
                          icon: HugeIcons.strokeRoundedSearch01,
                          color: AppColors.textSecondary,
                          size: 20,
                        ),
                      ),
                      isDense: true,
                      contentPadding: EdgeInsets.symmetric(vertical: 12),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(
                            Radius.circular(AppSizes.radiusXl)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(
                            Radius.circular(AppSizes.radiusXl)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(
                            Radius.circular(AppSizes.radiusXl)),
                      ),
                    ),
                  ),
                ],
                Expanded(
                  child: ListView.builder(
                    controller: scrollController,
                    itemCount: _filtered.length,
                    itemBuilder: (_, i) {
                      final item = _filtered[i];
                      final selected = item == widget.value;
                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(widget.displayItem(item)),
                        trailing:
                            selected ? const Icon(Icons.check, size: 20) : null,
                        onTap: () {
                          Navigator.pop(context);
                          widget.onChanged?.call(item);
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
  }
}
