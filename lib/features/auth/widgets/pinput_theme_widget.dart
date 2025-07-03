import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';

import '../../../constants/text_font_style.dart';
import '../../../provider/theme_provider.dart';

class PinputThemeWidget {
  static PinTheme defaultTheme(BuildContext context) {
    final isDarkMode = Provider.of<ThemeProvider>(context, listen: false).isDarkMode;
    return PinTheme(
      width: 100.w,
      height: 60.h,
      textStyle: TextFontStyle.textStyle14c0C0C26Poppins400.copyWith(
        color: isDarkMode ? Colors.white : const Color(0xFF212B36),
        fontSize: 20.sp,
        fontWeight: FontWeight.w600,
      ),
      decoration: BoxDecoration(
        color: isDarkMode ? Colors.black : Colors.white,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: Colors.grey),
      ),
    );
  }

  static PinTheme focusedTheme(BuildContext context) {
    final isDarkMode = Provider.of<ThemeProvider>(context, listen: false).isDarkMode;
    return defaultTheme(context).copyDecorationWith(
      border: Border.all(color: isDarkMode ? Colors.white : Colors.black),
      borderRadius: BorderRadius.circular(8.r),
    );
  }

  static PinTheme submittedTheme(BuildContext context) {
    final isDarkMode = Provider.of<ThemeProvider>(context, listen: false).isDarkMode;
    return defaultTheme(context).copyWith(
      decoration: defaultTheme(context).decoration!.copyWith(
        color: isDarkMode ? Colors.grey[900] : const Color.fromARGB(255, 13, 90, 153),
      ),
    );
  }

  static PinTheme errorTheme(BuildContext context) {
    return defaultTheme(context).copyDecorationWith(
      border: Border.all(color: Colors.red),
      borderRadius: BorderRadius.circular(8.r),
    );
  }
}