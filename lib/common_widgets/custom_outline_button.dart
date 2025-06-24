import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomOutlinedButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final double? width;
  final double? height;
  final Color? borderColor;
  final TextStyle? textStyle;
  final EdgeInsetsGeometry? padding;

  const CustomOutlinedButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.width,
    this.height,
    this.borderColor,
    this.textStyle,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: width ?? 1.sw,
        height: height,
        padding: padding ?? EdgeInsets.symmetric(vertical: 8.h),
        decoration: ShapeDecoration(
          shape: RoundedRectangleBorder(
            side: BorderSide(
              width: 1.w,
              color: borderColor ?? Color(0xFFC4CDD5),
            ),
            borderRadius: BorderRadius.circular(99.r),
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          text,
          style:
              textStyle ??
              TextFontStyle.textStyle20c212B36PoppinsW600.copyWith(
                color: const Color(0xFF454F5B),
                fontSize: 20.sp,
                fontWeight: FontWeight.w500,
              ),
        ),
      ),
    );
  }
}
