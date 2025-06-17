import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/text_font_style.dart';
import '../gen/colors.gen.dart';

class CustomButton extends StatelessWidget {
  final String buttonName;
  final VoidCallback? onPressed;
  final double? height;
  final BorderSide? side;
  final double? width;
  final double? borderRadius;
  final Color? color;
  final TextStyle? textStyle;
  final EdgeInsetsGeometry? padding;
  const CustomButton({
    required this.buttonName,
    required this.onPressed,
    this.height,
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
    return MaterialButton(
      shape: RoundedRectangleBorder(
        side: side ?? BorderSide(color: AppColors.c000000, width: 1.w),
        borderRadius: BorderRadius.circular(borderRadius ?? 99.r),
      ),
      padding: padding ?? EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
      onPressed: onPressed,
      color: color ?? Color(0xFF16171D),
      minWidth: width  ?? 1.sw,
      height: height ?? 50.h,
      child: Text(
        buttonName,
        style: textStyle ?? TextFontStyle.textStyle16c0C0C26Poppins600.copyWith(
          fontSize: 16.sp,color: Colors.white,
        ),
      ),
    );
  }
}
/* import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../gen/colors.gen.dart';

class CustomButton extends StatelessWidget {
  final String buttonName;
  final VoidCallback? onPressed;
//  final double? height;
  final BorderSide? side;
  final double? width;
  final double? borderRadius;
  final Color? color;
  final TextStyle? textStyle;
  final EdgeInsetsGeometry? padding;

  const CustomButton({
    required this.buttonName,
    required this.onPressed,
   // this.height,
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
       // height: height ?? 48.h,
        padding: padding ?? EdgeInsets.symmetric(vertical: 16.h),
        decoration: ShapeDecoration(
          gradient: LinearGradient(
          begin   : Alignment( 1.00, 1.22,),
        end    : Alignment( -1.50, -0.24),
            colors: [
              const Color(0xFFF54550),
              const Color(0xFFCD6AD2),
              const Color(0xFF38B7FF),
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
 */