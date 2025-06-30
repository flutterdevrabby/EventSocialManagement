import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../constants/text_font_style.dart';
import '../gen/colors.gen.dart';
import '../helpers/navigation_service.dart';
import '../provider/theme_provider.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? titleText;
  final Widget? title;
  final bool automaticallyImplyLeading;
  final List<Widget>? actions;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final TextStyle? style;
  final bool centerTitle;
  final double height;
  final Widget? leading;
  final bool isDarkMode;

  const CustomAppBar({
    super.key,
    this.titleText,
    this.title,
    this.centerTitle = true,
    this.automaticallyImplyLeading = false,
    this.actions,
    this.backgroundColor,
    this.foregroundColor,
    this.style,
    this.leading,
    required this.isDarkMode,
    this.height = 60,
  });

  @override
  Widget build(BuildContext context) {
    final isDarkMode = context.read<ThemeProvider>().isDarkMode;
    return AppBar(
      leading:
          leading ??
          (automaticallyImplyLeading
              ? BackButton(
                color: isDarkMode ? AppColors.cffffff : AppColors.c000000,
                onPressed: () {
                  NavigationService.goBack;
                },
              )
              : null),

      title:
          title ??
          Text(
            titleText ?? '',
            style:
                style ??
                TextFontStyle.textStyle20c212B36PoppinsW600.copyWith(
                  color: isDarkMode ? AppColors.cFFFFFF : AppColors.c212B36,
                ),
          ),
      centerTitle: centerTitle,
      automaticallyImplyLeading: automaticallyImplyLeading,
      // foregroundColor: foregroundColor ?? AppColors.c000000,
      actions: actions,

      backgroundColor:
          backgroundColor ??
          (isDarkMode ? AppColors.c000000 : AppColors.cF0F0F0),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height.h);
}
