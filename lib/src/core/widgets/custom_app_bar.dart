import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:zyro/src/core/constants/app_colors.dart';
import 'package:zyro/src/core/constants/app_sizes.dart';

enum CustomAppBarLeading { auto, none, back, close }

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    this.title,
    this.subtitle,
    this.titleStyle,
    this.subtitleStyle,
    this.titleTextAlign,
    this.leading,
    this.leadingType = CustomAppBarLeading.auto,
    this.actions,
    this.bottom,
    this.backgroundColor = AppColors.background,
    this.foregroundColor = AppColors.textPrimary,
    this.centerTitle = true,
    this.showBorder = false,
    this.onBackPressed,
    this.onClosePressed,
    this.leadingIconSize = 22,
    this.leadingIconStrokeWidth = 2,
  });

  final String? title;
  final String? subtitle;
  final TextStyle? titleStyle;
  final TextStyle? subtitleStyle;
  final TextAlign? titleTextAlign;
  final Widget? leading;
  final CustomAppBarLeading leadingType;
  final List<Widget>? actions;
  final PreferredSizeWidget? bottom;
  final Color backgroundColor;
  final Color foregroundColor;
  final bool centerTitle;
  final bool showBorder;
  final VoidCallback? onBackPressed;
  final VoidCallback? onClosePressed;
  final double leadingIconSize;
  final double leadingIconStrokeWidth;

  @override
  Size get preferredSize {
    final bottomHeight = bottom?.preferredSize.height ?? 0;
    return Size.fromHeight(kToolbarHeight + bottomHeight);
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      centerTitle: centerTitle,
      elevation: 0,
      scrolledUnderElevation: 0,
      surfaceTintColor: Colors.transparent,
      leading: leading ?? _buildLeadingButton(context),
      title: _AppBarTitle(
        title: title,
        subtitle: subtitle,
        foregroundColor: foregroundColor,
        titleStyle: titleStyle,
        subtitleStyle: subtitleStyle,
        textAlign: titleTextAlign,
      ),
      actions: actions == null
          ? null
          : [
              ...actions!,
              const SizedBox(width: AppSizes.sm),
            ],
      bottom: bottom,
      shape: showBorder
          ? const Border(
              bottom: BorderSide(color: AppColors.border),
            )
          : null,
    );
  }

  Widget? _buildLeadingButton(BuildContext context) {
    switch (leadingType) {
      case CustomAppBarLeading.none:
        return null;
      case CustomAppBarLeading.close:
        return _HugeIconButton(
          icon: HugeIcons.strokeRoundedCancel01,
          tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
          color: foregroundColor,
          size: leadingIconSize,
          strokeWidth: leadingIconStrokeWidth,
          onPressed: onClosePressed ?? () => Navigator.maybePop(context),
        );
      case CustomAppBarLeading.back:
        return _HugeIconButton(
          icon: HugeIcons.strokeRoundedArrowLeft02,
          tooltip: MaterialLocalizations.of(context).backButtonTooltip,
          color: foregroundColor,
          size: leadingIconSize,
          strokeWidth: leadingIconStrokeWidth,
          onPressed: onBackPressed ?? () => Navigator.maybePop(context),
        );
      case CustomAppBarLeading.auto:
        if (!Navigator.canPop(context)) {
          return null;
        }

        return _HugeIconButton(
          icon: HugeIcons.strokeRoundedArrowLeft01,
          tooltip: MaterialLocalizations.of(context).backButtonTooltip,
          color: foregroundColor,
          size: leadingIconSize,
          strokeWidth: leadingIconStrokeWidth,
          onPressed: onBackPressed ?? () => Navigator.maybePop(context),
        );
    }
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

    return Center(
      child: Container(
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
      ),
    );
  }
}

class _AppBarTitle extends StatelessWidget {
  const _AppBarTitle({
    required this.title,
    required this.subtitle,
    required this.foregroundColor,
    required this.titleStyle,
    required this.subtitleStyle,
    required this.textAlign,
  });

  final String? title;
  final String? subtitle;
  final Color foregroundColor;
  final TextStyle? titleStyle;
  final TextStyle? subtitleStyle;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) {
    if (title == null && subtitle == null) {
      return const SizedBox.shrink();
    }

    if (subtitle == null) {
      return Text(
        title ?? '',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        textAlign: textAlign,
        style: titleStyle ??
            Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w400,
                ),
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (title != null)
          Text(
            title!,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: textAlign,
            style: titleStyle ?? Theme.of(context).textTheme.bodyLarge,
          ),
        Text(
          subtitle!,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: textAlign,
          style: subtitleStyle ??
              Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: foregroundColor.withAlpha((0.72 * 255).round()),
                  ),
        ),
      ],
    );
  }
}
