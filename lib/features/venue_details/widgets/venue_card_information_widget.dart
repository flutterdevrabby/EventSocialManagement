import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:text_gradiate/text_gradiate.dart';

import '../../../gen/assets.gen.dart';

class VenueCardInformationWidget extends StatelessWidget {
  final String organizerName;
  final String organizerLogo;
  final String dateTime;
  final String location;
  const VenueCardInformationWidget({
    super.key,
    required this.organizerName,
    required this.organizerLogo,
    required this.dateTime,
    required this.location,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(16.sp),
          decoration: ShapeDecoration(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              side: BorderSide(width: 1.w, color: const Color(0xFFDFE3E8)),
              borderRadius: BorderRadius.circular(12.r),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Venue Information',
                style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
                  color: const Color(0xFF161C24),
                  fontWeight: FontWeight.bold,
                ),
              ),

              UIHelper.verticalSpace(16.h),
              Divider(color: const Color(0xFFDFE3E8), thickness: 1.w),

              UIHelper.verticalSpace(16.h),

              _buildCardInfoWidget(
                icon: Assets.icons.capacityIcon,
                text: 'Capacity',
              ),
              UIHelper.verticalSpace(10.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Text(
                  "Accommodates up to 500 guests",
                  style: TextFontStyle.textStyle14c0C0C26Poppins400.copyWith(
                    color: const Color(0xFF637381),
                  ),
                ),
              ),

              // Serive Hour
              UIHelper.verticalSpace(16.h),

              _buildCardInfoWidget(
                icon: Assets.icons.clock,
                text: 'Service Hours',
              ),
              UIHelper.verticalSpace(10.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Text(
                  "9AM - 12 AM EST",
                  style: TextFontStyle.textStyle14c0C0C26Poppins400.copyWith(
                    color: const Color(0xFF637381),
                  ),
                ),
              ),
              UIHelper.verticalSpace(10.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Text(
                  "Available 7 days a week",
                  style: TextFontStyle.textStyle14c0C0C26Poppins400.copyWith(
                    color: const Color(0xFF637381),
                  ),
                ),
              ),

              // Serive Hour
              UIHelper.verticalSpace(16.h),

              _buildCardInfoWidget(icon: Assets.icons.contact, text: 'Contact'),
              UIHelper.verticalSpace(10.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Row(
                  spacing: 10.w,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SvgPicture.asset(
                      Assets.icons.calIcon,
                      width: 20.w,
                      height: 20.h,
                    ),
                    Text(
                      "+88 01000 00 00",
                      style: TextFontStyle.textStyle14c0C0C26Poppins400
                          .copyWith(color: const Color(0xFF637381)),
                    ),
                  ],
                ),
              ),
              UIHelper.verticalSpace(10.h),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Row(
                  spacing: 10.w,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SvgPicture.asset(
                      Assets.icons.email,
                      width: 20.w,
                      height: 20.h,
                    ),
                    Text(
                      "info@gmail.com",
                      style: TextFontStyle.textStyle14c0C0C26Poppins400
                          .copyWith(color: const Color(0xFF637381)),
                    ),
                  ],
                ),
              ),

              // Price
              UIHelper.verticalSpace(16.h),

              _buildCardInfoWidget(icon: Assets.icons.price, text: 'Price'),
              UIHelper.verticalSpace(10.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: TextGradiate(
                  text: Text(
                    'Starting from \$5000',
                    style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFFF54550),
                    ),
                  ),
                  colors: [
                    const Color(0xFF38B7FF),
                    const Color(0xFFCD6AD2),
                    const Color(0xFFF54550),
                  ],
                  gradientType: GradientType.linear,
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  tileMode: TileMode.clamp,
                ),
              ),

              UIHelper.verticalSpace(10.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Text(
                  "Pricing varies based on event type and selected date",
                  style: TextFontStyle.textStyle14c0C0C26Poppins400.copyWith(
                    color: const Color(0xFF637381),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

Widget _buildCardInfoWidget({required String icon, required String text}) {
  return Row(
    spacing: 10.w,
    mainAxisAlignment: MainAxisAlignment.start,
    children: [
      SvgPicture.asset(icon, width: 20.w, height: 20.h, fit: BoxFit.cover),
      Text(
        text,
        style: TextFontStyle.textStyle16c0C0C26Poppins600.copyWith(
          color: const Color(0xFF161C24),
          fontSize: 14.sp,
        ),
      ),
    ],
  );
}
