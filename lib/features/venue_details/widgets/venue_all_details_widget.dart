import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:readmore/readmore.dart';

import '../../../../constants/text_font_style.dart';

class VenueAllDetailWidget extends StatelessWidget {
  final String image;
  final String venueTitle;
  final String location;
  final String venueDescription;
  final double venueRating;
  final bool isDarkMode;

  const VenueAllDetailWidget({
    super.key,
    required this.image,
    required this.venueTitle,
    required this.location,
    required this.venueDescription,
    required this.venueRating,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Image
        ClipRRect(
          borderRadius: BorderRadius.circular(8.r),
          child: Image.asset(
            image,
            fit: BoxFit.cover,
            width: 1.sw,
            height: 160.h,
          ),
        ),

        UIHelper.verticalSpace(16.h),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              venueTitle,
              style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
                color: const Color(0xFF212B36),
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
              ),
            ),

            Row(
              spacing: 4.w,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SvgPicture.asset(
                  Assets.icons.starIcon,
                  width: 14.w,
                  height: 14.h,
                ),
                Text(
                  venueRating.toString(),
                  style: TextFontStyle.textStyle12c000000Poppins400.copyWith(
                    color: const Color(0xFF161C24),
                  ),
                ),
              ],
            ),
          ],
        ),

        UIHelper.verticalSpace(16.h),

        _buildContent(
          icon: Assets.icons.location,
          text: location,
          isFontSize: false,
        ),

        UIHelper.verticalSpace(10.h),

        ReadMoreText(
          venueDescription,

          style: TextFontStyle.textStyle13SFProText400.copyWith(
            color: isDarkMode ? Color(0xFFA7B0B9) : Color(0xFF919EAB),
            fontSize: 12.sp,
          ),
          trimMode: TrimMode.Line,

          lessStyle: TextFontStyle.textStyle13SFProText400.copyWith(
            fontWeight: FontWeight.bold,
            color: isDarkMode ? Color(0xFFFFFFFF) : Color(0xFF000000),
            fontSize: 12.sp,
          ),

          moreStyle: TextFontStyle.textStyle13SFProText400.copyWith(
            fontWeight: FontWeight.bold,
            color: isDarkMode ? Color(0xFFFFFFFF) : Color(0xFF000000),
            fontSize: 12.sp,
          ),
        ),
      ],
    );
  }
}

Widget _buildContent({
  required String icon,
  required String text,
  required bool isFontSize,
}) {
  return Row(
    spacing: 8.w,
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisAlignment: MainAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    children: [
      SvgPicture.asset(icon, width: 20.w, height: 20.h, fit: BoxFit.none),

      Expanded(
        child: Text(
          text,
          overflow: TextOverflow.ellipsis,
          maxLines: 2,
          style:
              isFontSize
                  ? TextFontStyle.textStyle13SFProText400.copyWith(
                    color: const Color(0xFF454F5B),
                    fontSize: 14.sp,
                  )
                  : TextFontStyle.textStyle13SFProText400.copyWith(
                    color: const Color(0xFF454F5B),
                    fontSize: 14.sp,
                  ),
        ),
      ),
    ],
  );
}
