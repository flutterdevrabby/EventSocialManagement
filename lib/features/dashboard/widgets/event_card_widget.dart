import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../gen/colors.gen.dart';

class EventCardWidget extends StatelessWidget {
  final String icon;
  final String eventNumber;
  final String eventTitle;
  final String eventInfo;
  final bool isDarkMode;

  const EventCardWidget({
    super.key,
    required this.icon,
    required this.eventNumber,
    required this.eventTitle,
    required this.eventInfo,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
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
        mainAxisSize: MainAxisSize.min,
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
                  eventNumber,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextFontStyle.textStyle20c212B36PoppinsW600.copyWith(
                    color: isDarkMode ? Colors.white : Color(0xFF1F2937),
                  ),
                ),
              ),
            ],
          ),

          UIHelper.verticalSpace(10.h),

          Text(
            eventTitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
              color: isDarkMode ? Colors.white : const Color(0xFF212B36),
              fontWeight: FontWeight.w900,
            ),
          ),

          UIHelper.verticalSpace(10.h),

          RichText(
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            text: TextSpan(
              children: [
                TextSpan(
                  text: '+2',
                  style: TextFontStyle.textStyle12c000000Poppins400.copyWith(
                    color: const Color(0xFF43A047),
                  ),
                ),
                TextSpan(
                  text: eventInfo,
                  style: TextFontStyle.textStyle12c000000Poppins400.copyWith(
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
    );
  }
}
