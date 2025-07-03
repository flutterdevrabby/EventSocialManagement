import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../constants/text_font_style.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../gen/colors.gen.dart';

class NewPostWidget extends StatelessWidget {
  final bool isDarkMode;
  const NewPostWidget({super.key, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1.sw,
      padding: EdgeInsets.all(16.sp),
      decoration: ShapeDecoration(
        color:
            isDarkMode ? AppColors.scaffoldDarkBackgroundColor : Colors.white,
        shape: RoundedRectangleBorder(
          side: BorderSide(width: 1.w, color: const Color(0x19010313)),
          borderRadius: BorderRadius.circular(12.sp),
        ),
      ),
      child: Row(
        spacing: 10.w,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(99.r),
            child: Image.asset(
              Assets.images.avatar.path,
              width: 40.w,
              height: 40.h,
              fit: BoxFit.contain,
            ),
          ),

          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
              decoration: BoxDecoration(
                color:
                    isDarkMode
                        ? AppColors.scaffoldDarkBackgroundColor
                        : Color(0xFFF1F1F1),
                border: Border.all(
                  color: isDarkMode ?   Color(0xFF474E57) : Color(0XffDFE3E8),
                  width: 1.w),
                borderRadius: BorderRadius.circular(8.sp),
              ),
              child: Text(
                "What's on your mind?",
                style: TextFontStyle.textStyle12c000000Poppins400.copyWith(
                  color: isDarkMode ? Color(0xFF637381) : Color(0xFF637381),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
