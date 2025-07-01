import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../constants/text_font_style.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/ui_helpers.dart';

class PerformanceOverviewWidget extends StatelessWidget {
  final String icon;
  final String title;
  final String rating;
  final String eventInfo;
  final bool isDarkMode;
  const PerformanceOverviewWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.rating,
    required this.eventInfo,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.sp),
      clipBehavior: Clip.antiAlias,
      decoration: ShapeDecoration(
        color:
            isDarkMode ? AppColors.scaffoldDarkBackgroundColor : Colors.white,
        shape: RoundedRectangleBorder(
          side: BorderSide(
            width: 1.w,
            color: isDarkMode ? Color(0xFF474E57) : const Color(0xFFDFE3E8),
          ),
          borderRadius: BorderRadius.circular(16.r),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon and Number
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(6.sp),
                decoration: ShapeDecoration(
                  color:
                      isDarkMode
                          ? AppColors.scaffoldDarkBackgroundColor
                          : Colors.white,
                  shape: RoundedRectangleBorder(
                    side: BorderSide(
                      width: 1.w,
                      color:
                          isDarkMode
                              ? Color(0xFF474E57)
                              : const Color(0xFFDFE3E8),
                    ),
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                ),
                child: SvgPicture.asset(
                  icon,
                  width: 20.w,
                  height: 20.h,
                  colorFilter: ColorFilter.mode(
                    isDarkMode ? Color(0xFFFFFFFF) : const Color(0xFFDFE3E8),
                    BlendMode.srcIn,
                  ),
                ),
              ),
              UIHelper.horizontalSpace(10.w),
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextFontStyle.textStyle20c212B36PoppinsW600.copyWith(
                    color: isDarkMode ? Colors.white : const Color(0xFF1F2937),
                    fontSize: 16.sp,
                  ),
                ),
              ),
            ],
          ),

          UIHelper.verticalSpace(10.h),

          Text(
            rating,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextFontStyle.textStyle20c212B36PoppinsW600.copyWith(
              color: isDarkMode ? Colors.white : const Color(0xFF1F2937),
              fontSize: 16.sp,
            ),
          ),

          UIHelper.verticalSpace(10.h),
          Row(
            spacing: 10.w,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SvgPicture.asset(Assets.icons.trendUp, width: 20.w, height: 20.h),
              RichText(
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: '+2 ',
                      style: TextFontStyle.textStyle12c000000Poppins400
                          .copyWith(color: const Color(0xFF43A047)),
                    ),
                    TextSpan(
                      text: eventInfo,
                      style: TextFontStyle.textStyle12c000000Poppins400
                          .copyWith(
                            color:
                                isDarkMode
                                    ? const Color(0xFFA7B0B9)
                                    : const Color(0xFF637381),
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
