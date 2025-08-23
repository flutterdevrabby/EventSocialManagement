import 'package:collegepark50_app/common_widgets/custom_gradiant_button.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/all_routes.dart';
import 'package:collegepark50_app/helpers/navigation_service.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:readmore/readmore.dart';

import '../../../../constants/text_font_style.dart';
import '../../../common_widgets/custom_gradiant_outerbutton .dart';
import '../../../gen/colors.gen.dart';
import '../data/model/venue_response_model.dart';

class VenueCardWidget extends StatelessWidget {
  final String image;
  final String venueTitle;
  final String location;
  final String venueDescription;
  final double venueRating;
  final bool isDarkMode;

  // Venue Response Model

  final Venue? data;
  const VenueCardWidget({
    super.key,
    required this.image,
    required this.venueTitle,
    required this.location,
    required this.venueDescription,
    required this.venueRating,
    required this.isDarkMode,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 8.h),
      padding: EdgeInsets.all(20.sp),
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
            spacing: 20.w,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  venueTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
                    color: isDarkMode ? Colors.white : const Color(0xFF212B36),
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),

              // Rating Star
              Row(
                spacing: 4.w,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SvgPicture.asset(
                    Assets.icons.starIcon,
                    width: 14.w,
                    height: 14.h,
                    colorFilter: ColorFilter.mode(
                      Colors.amber,

                      BlendMode.srcIn,
                    ),
                  ),
                  Text(
                    venueRating.toString(),
                    style: TextFontStyle.textStyle12c000000Poppins400.copyWith(
                      color: isDarkMode ? Color(0xFFA7B0B9) : Color(0xFF919EAB),
                    ),
                  ),
                ],
              ),
            ],
          ),

          UIHelper.verticalSpace(10.h),

          _buildContent(
            icon: Assets.icons.location,
            text: location,
            isDarkMode: isDarkMode,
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

          UIHelper.verticalSpace(16.h),
          Row(
            spacing: 10.w,
            children: [
              Expanded(
                child: CustomGradiantOuterButton(
                  boxDecorateColor: isDarkMode ? Colors.black : Colors.white,
                  buttonName: 'View Details',
                  onPressed: () {
                    Map<String, dynamic> datum = {"data": data};
                    NavigationService.navigateToWithArgs(
                      Routes.venueDetailsScreen,
                      datum,
                    );
                  },
                ),
              ),

              Expanded(
                child: CustomGradiantButton(
                  buttonName: 'Add to Event',
                  onPressed: () {},
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

Widget _buildContent({
  required String icon,
  required String text,
  required bool isDarkMode,
}) {
  return Row(
    spacing: 5.w,
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisAlignment: MainAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    children: [
      SvgPicture.asset(
        icon,
        width: 20.w,
        height: 20.h,
        fit: BoxFit.none,
        colorFilter: ColorFilter.mode(
          isDarkMode ? Color(0xFFA7B0B9) : Color(0xFF919EAB),
          BlendMode.srcIn,
        ),
      ),

      Expanded(
        child: Text(
          text,
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
          style: TextFontStyle.textStyle13SFProText400.copyWith(
            color: isDarkMode ? Color(0xFFA7B0B9) : Color(0xFF919EAB),
            fontSize: 14.sp,
          ),
        ),
      ),
    ],
  );
}
