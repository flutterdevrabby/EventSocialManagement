import 'package:collegepark50_app/common_widgets/custom_gradiant_button.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/all_routes.dart';
import 'package:collegepark50_app/helpers/navigation_service.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../constants/text_font_style.dart';
import '../../../common_widgets/custom_gradiant_outerbutton .dart';
import '../../../gen/colors.gen.dart';

class VenueCardWidget extends StatelessWidget {
  final String image;
  final String venueTitle;
  final String location;
  final String venueDescription;
  final String venueRating;
  final bool isDarkMode;

  const VenueCardWidget({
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
    return Container(
      width: double.infinity,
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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                venueTitle,
                style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
                  color: isDarkMode ? Colors.white : const Color(0xFF212B36),
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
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
                    venueRating,
                    style: TextFontStyle.textStyle12c000000Poppins400.copyWith(
                      color: isDarkMode ? Color(0xFFA7B0B9) : Color(0xFF919EAB),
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
            isDarkMode: isDarkMode,
          ),

          UIHelper.verticalSpace(10.h),

          Text(
            venueDescription,
            style: TextFontStyle.textStyle13SFProText400.copyWith(
              color: isDarkMode ? Color(0xFFA7B0B9) : Color(0xFF919EAB),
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
                    Map<String, dynamic> data = {
                      "venueTitle": "Grand Horizon Ballroom",
                      "location": "Downtown",
                      "venueDescription":
                          'An elegant venue perfect for weddings, corporate events, and special occasions.',
                      "image": Assets.images.feed1.path,
                      "venueRating": "4.8",
                    };
                    NavigationService.navigateToWithArgs(
                      Routes.venueDetailsScreen,
                      data,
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
    spacing: 8.w,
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
          maxLines: 2,
          style: TextFontStyle.textStyle13SFProText400.copyWith(
            color: isDarkMode ? Color(0xFFA7B0B9) : Color(0xFF919EAB),
            fontSize: 12.sp,
          ),
        ),
      ),
    ],
  );
}
