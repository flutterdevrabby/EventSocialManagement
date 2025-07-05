import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../gen/colors.gen.dart';

class CustomGradiantButton extends StatelessWidget {
  final String buttonName;
  final VoidCallback? onPressed;
  //final double? height;
  final BorderSide? side;
  final double? width;
  final double? borderRadius;
  final Color? color;
  final TextStyle? textStyle;
  final EdgeInsetsGeometry? padding;

  const CustomGradiantButton({
    required this.buttonName,
    required this.onPressed,
    //this.height,
    this.width,
    this.borderRadius,
    this.color,
    this.textStyle,
    this.padding,
    this.side,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: width ?? 1.sw,
      //  height: height ?? 48.h,
        padding: padding ?? EdgeInsets.symmetric(vertical: 12.h),
        decoration: ShapeDecoration(
          gradient: LinearGradient(
            begin: Alignment(1.00, 1.22),
            end: Alignment(-1.50, -0.24),
            colors: [
              /* const Color(0xFFF54550),
              const Color(0xFFCD6AD2),
              const Color(0xFF38B7FF), */
              const Color(0xFFFFC233),
              const Color(0xFF52C7DB),

              // const Color(0xFF38B7FF),
            ],
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 99.r),
            side: side ?? BorderSide.none,
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          buttonName,
          textAlign: TextAlign.center,
          style:
              textStyle ??
              TextFontStyle.textStyle16c0C0C26Poppins600.copyWith(
                color: AppColors.cFFFFFF,
              ),
        ),
      ),
    );
  }
}
