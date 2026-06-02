import 'dart:io' show Platform;

import 'package:flutter/material.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';

mixin KeyboardDoneOverlayMixin<T extends StatefulWidget> on State<T> {
  OverlayEntry? _overlayEntry;
  final FocusNode numericFocusNode = FocusNode();
  VoidCallback? _focusListener;

  @override
  void initState() {
    super.initState();
    if (!Platform.isIOS) return;

    _focusListener = () {
      numericFocusNode.hasFocus ? _showDoneButtonOverlay() : _removeOverlay();
    };
    numericFocusNode.addListener(_focusListener!);
  }

  void _showDoneButtonOverlay() {
    if (_overlayEntry != null) return;

    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 0,
        right: 0,
        child: Container(
          decoration: BoxDecoration(
            color: isDarkMode ? Colors.black54 : AppColors.bgGray100,
            border: const Border(
              top: BorderSide(
                color: AppColors.bgGray300,
                width: 1,
              ),
            ),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ElevatedButton(
                onPressed: () {
                  numericFocusNode.unfocus();
                  _removeOverlay();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSizes.radius2xl),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 0,
                  ),
                ),
                child: const Text(
                  'Done',
                  style: TextStyle(
                    color: AppColors.black,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  @override
  void dispose() {
    if (_focusListener != null) {
      numericFocusNode.removeListener(_focusListener!);
    }
    _removeOverlay();
    numericFocusNode.dispose();
    super.dispose();
  }
}
