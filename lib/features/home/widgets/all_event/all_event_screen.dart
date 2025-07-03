import 'package:avatar_stack/animated_avatar_stack.dart';
import 'package:collegepark50_app/common_widgets/custom_appbar.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/all_routes.dart';
import 'package:collegepark50_app/helpers/navigation_service.dart';
import 'package:collegepark50_app/provider/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

import '../../../../common_widgets/custom_gradiant_button.dart';
import '../../../../common_widgets/custom_gradiant_outerbutton .dart';
import '../../../../constants/text_font_style.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/ui_helpers.dart';

class AllEventScreen extends StatelessWidget {
  final String eventTitle;
  final String image;
  final String musicTitle;
  final String location;
  final String dateTime;
  final String itemCount;
  const AllEventScreen({
    super.key,
    required this.eventTitle,
    required this.image,
    required this.musicTitle,
    required this.location,
    required this.dateTime,
    required this.itemCount,
  });

  @override
  Widget build(BuildContext context) {
    final int count = int.tryParse(itemCount) ?? 0;
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          appBar: CustomAppBar(
            isDarkMode: provider.isDarkMode,

            automaticallyImplyLeading: true,
            centerTitle: false,
            titleText: eventTitle,
          ),

          body: ListView.builder(
            itemCount: count,
            physics: BouncingScrollPhysics(),
            padding: EdgeInsets.zero,

            itemBuilder:
                (context, index) => Container(
                  margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 5.h),
                  width: double.infinity,
                  padding: EdgeInsets.all(16.sp),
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

                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Image
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8.r),
                            child: Image.asset(
                              image,
                              width: 150.w,
                              height: 115.h,
                              fit: BoxFit.cover,
                            ),
                          ),
                          UIHelper.horizontalSpace(10.w),

                          // Event Details
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  musicTitle,
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                  style: TextFontStyle
                                      .textStyle16c212B36Poppinsw600
                                      .copyWith(
                                        color:
                                            provider.isDarkMode
                                                ? AppColors.cFFFFFF
                                                : AppColors.c212B36,
                                      ),
                                ),
                                UIHelper.verticalSpace(8.h),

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
                                        overflow: TextOverflow.ellipsis,
                                        maxLines: 1,
                                        style: TextFontStyle
                                            .textStyle16c212B36Poppinsw600
                                            .copyWith(
                                              color:
                                                  provider.isDarkMode
                                                      ? AppColors.cFFFFFF
                                                      : AppColors.c212B36,
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w400,
                                            ),
                                      ),
                                    ),
                                  ],
                                ),
                                UIHelper.verticalSpace(8.h),

                                // Date & Time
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
                                        overflow: TextOverflow.ellipsis,
                                        maxLines: 1,
                                        style: TextFontStyle
                                            .textStyle16c212B36Poppinsw600
                                            .copyWith(
                                              color:
                                                  provider.isDarkMode
                                                      ? AppColors.cFFFFFF
                                                      : AppColors.c212B36,
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w400,
                                            ),
                                      ),
                                    ),
                                  ],
                                ),
                                UIHelper.verticalSpace(8.h),

                                // Avatar stack
                                AnimatedAvatarStack(
                                  height: 25.h,
                                  avatars: [
                                    for (var n = 0; n < 3; n++)
                                      NetworkImage(
                                        'https://i.pravatar.cc/150?img=$n',
                                      ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      UIHelper.verticalSpace(16.h),

                      // Buttons Row
                      Row(
                        children: [
                          // Event Details
                          Expanded(
                            child: CustomGradiantOuterButton(
                              boxDecorateColor:
                                  provider.isDarkMode
                                      ? Colors.black
                                      : Colors.white,
                              buttonName: 'Event Details',
                              onPressed: () {
                                Map<String, dynamic> data = {
                                  "eventTitle": "Event Details",
                                  "image": Assets.images.partyImg.path,
                                  "tagList": [
                                    "#Musicfestival",
                                    "#Party",
                                    "#dj",
                                    "#Party",
                                  ],
                                  "totalLikes": "899",
                                  "totalComments": "25",
                                  "totalShare": "26",
                                  "profileImage": Assets.images.avatar.path,
                                  "userName": "Dj Smith",
                                  "time": "12 min ago",
                                  "musicTitle": "Music Festival on Ground",
                                  "musicDescription":
                                      "This was one of the most epic journeys I've ever taken to attend a program",
                                  "dateTime": "Jan 6 2025 8:00pm",
                                  "location": "New School Tishman Auditorium",
                                  "organizerLogo": Assets.icons.organizerLogo,
                                  "organizerName":
                                      "New School Tishman Auditorium",
                                  "contactNumber": "8758425125",
                                };
                                NavigationService.navigateToWithArgs(
                                  Routes.eventDetailsScreen,
                                  data,
                                );
                              },
                            ),
                          ),
                          UIHelper.horizontalSpace(10.w),
                          // Register Now
                          Expanded(
                            child: CustomGradiantButton(
                              buttonName: 'Register Now',
                              onPressed: () {
                                NavigationService.navigateTo(
                                  Routes.registerScreen,
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
          ),
        );
      },
    );
  }
}
