import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:text_gradiate/text_gradiate.dart';

import '../constants/text_font_style.dart';

class CustomGradiantOuterButton extends StatelessWidget {
  final String buttonName;
  final VoidCallback? onPressed;
  final double? width;
  final double? borderRadius;
  final TextStyle? textStyle;
  final EdgeInsetsGeometry? padding;
  final Color? boxDecorateColor;

  const CustomGradiantOuterButton({
    required this.buttonName,
    required this.onPressed,
    this.width,
    this.borderRadius,
    this.textStyle,
    this.padding,
    this.boxDecorateColor,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: width ?? double.infinity,
        padding: EdgeInsets.all(1.5.sp),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
             begin: Alignment(1.00, 1.22),
            end: Alignment(-1.50, -0.24),
            colors: [Color(0xFFF54550), Color(0xFFCD6AD2), Color(0xFF38B7FF)],
          ),
          borderRadius: BorderRadius.circular(borderRadius ?? 99.r),
        ),
        child: Container(
          padding: padding ?? EdgeInsets.symmetric(vertical: 12.h),
          decoration: BoxDecoration(
            color: boxDecorateColor ?? Colors.white,
            borderRadius: BorderRadius.circular(borderRadius ?? 99.r),
          ),
          alignment: Alignment.center,
          child: TextGradiate(
            text: Text(
              buttonName,
              style:
                  textStyle ??
                  TextFontStyle.textStyle16c0C0C26Poppins600.copyWith(
                    color: Colors.black,
                  ),
            ),
            colors: [Color(0xFFF54550), Color(0xFFCD6AD2), Color(0xFF38B7FF)],
            gradientType: GradientType.linear,
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            tileMode: TileMode.clamp,
          ),
        ),
      ),
    );
  }
}
