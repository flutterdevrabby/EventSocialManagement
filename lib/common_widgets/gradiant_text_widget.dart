import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:text_gradiate/text_gradiate.dart';

import '../constants/text_font_style.dart';

class GradiantTextWidget extends StatelessWidget {
  final String text;
  final double? fontSize;
  final TextStyle? style;
  const GradiantTextWidget({
    super.key,
    required this.text,
     this.fontSize,
     this.style,
  });

  @override
  Widget build(BuildContext context) {
    return TextGradiate(
      text: Text(
        text,
        style: style ??  TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
          fontSize: fontSize ?? 16.sp,
        ),
      ),
      colors: [
        const Color(0xFF38B7FF),
        const Color(0xFFCD6AD2),
        const Color(0xFFF54550),
      ],
      gradientType: GradientType.linear,
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
      tileMode: TileMode.clamp,
    );
  }
}
