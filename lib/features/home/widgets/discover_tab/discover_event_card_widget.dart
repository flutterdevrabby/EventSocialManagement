import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/gen/colors.gen.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:collegepark50_app/provider/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class DiscoverEventCardWidget extends StatelessWidget {
  final String image;
  final String musicTitle;
  final String location;
  final String dateTime;

  const DiscoverEventCardWidget({
    super.key,
    required this.image,
    required this.musicTitle,
    required this.location,
    required this.dateTime,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return Container(
          width: double.infinity,
          padding: EdgeInsets.all(12.sp),
          decoration: ShapeDecoration(
            color:
                provider.isDarkMode
                    ? AppColors.scaffoldDarkBackgroundColor
                    : Colors.white,
            shape: RoundedRectangleBorder(
              side: BorderSide(
                width: 1.w,
                color:
                    provider.isDarkMode
                        ? Color(0xFF474E57)
                        : const Color(0xFFDFE3E8),
              ),
              borderRadius: BorderRadius.circular(12.r),
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image
              ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: Image.asset(
                  width: 98.w,
                  height: 77.h,
                  image,
                  fit: BoxFit.cover,
                ),
              ),
              UIHelper.horizontalSpace(10.w),
              // Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      musicTitle,
                      style: TextFontStyle.textStyle16c212B36Poppinsw600
                          .copyWith(
                            color:
                                provider.isDarkMode
                                    ? AppColors.cFFFFFF
                                    : AppColors.c212B36,
                          ),
                    ),

                    UIHelper.verticalSpace(5.h),
                    // Location
                    Row(
                      children: [
                        SvgPicture.asset(
                          Assets.icons.location,
                          width: 20.w,
                          height: 20.h,
                          fit: BoxFit.none,
                        ),
                        UIHelper.horizontalSpace(5.w),
                        Expanded(
                          child: Text(
                            location,
                            style: TextFontStyle.textStyle16c212B36Poppinsw600
                                .copyWith(
                                  color:
                                      provider.isDarkMode
                                          ? AppColors.cFFFFFF
                                          : const Color(0xFF454F5B),

                                  fontSize: 14.sp,

                                  fontWeight: FontWeight.w400,
                                ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    UIHelper.verticalSpace(5.h),

                    // Date and Time
                    Row(
                      children: [
                        SvgPicture.asset(
                          Assets.icons.timer,
                          width: 20.w,
                          height: 20.h,
                          fit: BoxFit.none,
                        ),
                        UIHelper.horizontalSpace(5.w),
                        Expanded(
                          child: Text(
                            dateTime,
                            style: TextFontStyle.textStyle16c212B36Poppinsw600
                                .copyWith(
                                  color: provider.isDarkMode
                                          ? AppColors.cFFFFFF : const Color(0xFF454F5B),
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
