import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinput/pinput.dart';

import '../../../../constants/text_font_style.dart';

// defaultPin Theme
final defaultPinTheme = PinTheme(
  width: 100.w,
  height: 60.h,
  textStyle: TextFontStyle.textStyle14c0C0C26Poppins400.copyWith(
   color: const Color(0xFF212B36),
fontSize: 20.sp,
fontWeight: FontWeight.w600,

  ),
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(8.r),
    border: Border.all(color: Colors.grey), 
  ),
);

// focusedPinTheme
final focusedPinTheme = defaultPinTheme.copyDecorationWith(
  border: Border.all(color: Colors.black),
  borderRadius: BorderRadius.circular(8.r),
);

// focusedPinTheme
final submittedPinTheme = defaultPinTheme.copyWith(
  decoration: defaultPinTheme.decoration!.copyWith(
    color: const Color.fromARGB(255, 13, 90, 153),
  ),
);
// errrorPin Theme
final errorPinTheme = defaultPinTheme.copyDecorationWith(
  border: Border.all(color: Colors.red),
  borderRadius: BorderRadius.circular(8.r),
);
