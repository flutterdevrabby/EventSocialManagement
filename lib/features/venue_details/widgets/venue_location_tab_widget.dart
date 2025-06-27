import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../common_widgets/custom_gradiant_button.dart';
import '../../../common_widgets/custom_gradiant_outer_button .dart';

class VenueLocationTabWidget extends StatelessWidget {
  const VenueLocationTabWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1.sw,
      padding: EdgeInsets.all(16.sp),
      decoration: ShapeDecoration(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Partnership",
            style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
              color: const Color(0xFF1B1F3B),
              fontSize: 14.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          UIHelper.verticalSpace(10.h),
          Row(
            spacing: 8.w,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SvgPicture.asset(
                Assets.icons.location,
                width: 20.w,
                height: 20.h,
              ),
              Text(
                "123 Elegant Avenue, Downtown",
                style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
                  color: const Color(0xFF454F5B),
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),

          UIHelper.verticalSpace(12.h),

          Divider(color: const Color(0xFFDFE3E8), thickness: 1.w),

          UIHelper.verticalSpace(12.h),

          Row(
            spacing: 10.w,
            children: [
              Expanded(
                flex: 3,
                child: Image.asset(
                  Assets.images.map.path,
                  width: 1.sw,
                  height: 110.h,
                  fit: BoxFit.cover,
                ),
              ),
              Expanded(
                flex: 1,
                child: Image.asset(
                  Assets.images.getDirection.path,
                  width: 20.w,
                  height: 110.h, 
                  fit: BoxFit.contain,
                ),
              ),
            ],
          ),

          UIHelper.verticalSpace(20.h),
          CustomGradiantOuterButton(
            buttonName: 'Add to Calendar',
            onPressed: () {},
          ),
          UIHelper.verticalSpace(8.h),
          CustomGradiantButton(buttonName: 'Add to Event', onPressed: () {}),
        ],
      ),
    );
  }
}
