import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MyEventEmptyWidget extends StatelessWidget {

  final bool isDarkMode;
  const MyEventEmptyWidget({super.key, required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1.sw,
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 40.h),
      decoration: ShapeDecoration(
        color:isDarkMode ? const Color(0xFF161C24) : Colors.white,
        shape: RoundedRectangleBorder(
          side: BorderSide(width: 1.w, color: const Color(0xFF212B36)),
          borderRadius: BorderRadius.circular(16.r),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(Assets.images.myEvent.path, width: 220.w, height: 160.h),

          UIHelper.verticalSpace(16.h),

          Text(
            "No Events Right Now",
            style: TextFontStyle.textStyle20c212B36PoppinsW600.copyWith(
              color: const Color(0xFFF4F6F8),
            ),
          ),

          UIHelper.verticalSpace(8.h),

          Text(
            'There are currently no scheduled events. Please check back later or explore other sections in the meantime.',
            textAlign: TextAlign.center,
            style: TextFontStyle.textStyle14c0C0C26Poppins400.copyWith(
              color: const Color(0xFFA7B0B9),
            ),
          ),
        ],
      ),
    );
  }
}
