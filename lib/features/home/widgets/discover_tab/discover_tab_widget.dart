import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/gen/colors.gen.dart';
import 'package:collegepark50_app/helpers/all_routes.dart';
import 'package:collegepark50_app/helpers/navigation_service.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:collegepark50_app/provider/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

import 'discover_event_card_widget.dart';
import 'recommendation_card_widget.dart';

class DiscoverTabWidget extends StatelessWidget {
  const DiscoverTabWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UIHelper.verticalSpace(5.h),
            // Title Here
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Discover Nearby Events',
                  style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
                    color:
                        provider.isDarkMode ? Colors.white : Color(0xFF161C24),
                    fontSize: 18.sp,
                  ),
                ),

                InkWell(
                  // individual item
                  onTap: () {
                    Map<String, String> data = {
                      "image": Assets.images.feed1.path,
                      "musicTitle": "Music Festival",
                      "eventTitle": "Discover Nearby Events",
                      "location": 'Venue New York',
                      "dateTime": 'Jan 5 2025 8.00pm',
                      "itemCount": '10',
                    };

                    NavigationService.navigateToWithArgs(
                      Routes.allEventScreen,
                      data,
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'View all',
                        style: TextFontStyle.textStyle16c212B36Poppinsw600
                            .copyWith(
                              color:
                                  provider.isDarkMode
                                      ? Colors.white
                                      : const Color(0xFF212B36),
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                            ),
                      ),
                      SvgPicture.asset(
                        Assets.icons.backArrow,
                        width: 20.w,
                        height: 20.h,
                        fit: BoxFit.none,
                        colorFilter: ColorFilter.mode(
                          provider.isDarkMode
                              ? Colors.white
                              : const Color(0xFF212B36),
                          BlendMode.srcIn,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            UIHelper.verticalSpace(5.h),

            //   Discover all Events Individual Item Selection
            ListView.builder(
              itemCount: 3,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (_, index) {
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 5.h),
                  child: InkWell(
                    onTap: () {
                      // Discover all Events Individual Item Selection
                      Map<String, String> data = {
                        "image": Assets.images.feed1.path,
                        "musicTitle": "Music Festival",
                        "eventTitle": "Discover Nearby Events",
                        "location": 'Venue New York',
                        "dateTime": 'Jan 5 2025 8.00pm',
                        "itemCount": '1',
                      };
                      NavigationService.navigateToWithArgs(
                        Routes.allEventScreen,
                        data,
                      );
                    },
                    child: DiscoverEventCardWidget(
                      image: Assets.images.feed1.path,
                      musicTitle: 'Music Festival',
                      location: 'Venue New York',
                      dateTime: 'Jan 5 2025 8.00pm',
                    ),
                  ),
                );
              },
            ),
            UIHelper.verticalSpace(10.h),

            //Trending Events
            Text(
              'Trending Events',
              style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
                color: provider.isDarkMode ? Colors.white : Color(0xFF161C24),
                fontSize: 18.sp,
              ),
            ),

            UIHelper.verticalSpace(10.h),

            // Trending Events Horizontal List
            SizedBox(
              height: 110.h,
              child: ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: 10,
                shrinkWrap: true,
                physics: ClampingScrollPhysics(),
                scrollDirection: Axis.horizontal,
                itemBuilder: (_, index) {
                  return InkWell(
                    onTap: () {
                      //  all Events Individual Item Selection
                      Map<String, String> data = {
                        "image": Assets.images.feed1.path,
                        "musicTitle": "Music Festival",
                        "eventTitle": "Rock Events",
                        "location": 'Venue New York',
                        "dateTime": 'Jan 5 2025 8.00pm',
                        "itemCount": '1',
                      };
                      NavigationService.navigateToWithArgs(
                        Routes.allEventScreen,
                        data,
                      );
                    },
                    child: Container(
                      margin: EdgeInsets.only(right: 12.w),
                      alignment: Alignment.center,
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 24.h,
                      ),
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
                          borderRadius: BorderRadius.circular(16.r),
                        ),
                      ),
                      child: Column(
                        spacing: 10.h,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SvgPicture.asset(
                            Assets.icons.rockStart,
                            width: 20.w,
                            height: 20.h,
                            fit: BoxFit.none,
                          ),
                          Text(
                            'Rock Events',
                            style: TextFontStyle.textStyle16c212B36Poppinsw600
                                .copyWith(
                                  color:
                                      provider.isDarkMode
                                          ? Colors.white
                                          : Colors.black,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            UIHelper.verticalSpace(10.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Recommendation For You',
                  style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
                    color:
                        provider.isDarkMode ? Colors.white : Color(0xFF161C24),
                    fontSize: 18.sp,
                  ),
                ),

                InkWell(
                  onTap: () {
                    // Recommendation all Events
                    Map<String, String> data = {
                      "image": Assets.images.feed1.path,
                      "musicTitle": "Music Festival",
                      "eventTitle": "Recommendation Events",
                      "location":
                          'New School Tishman Auditorium 63 5th Ave, New York',
                      "dateTime": 'Jan 6 2025 8:00pm',
                      "itemCount": '10',
                    };

                    NavigationService.navigateToWithArgs(
                      Routes.allEventScreen,
                      data,
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'View all',
                        style: TextFontStyle.textStyle16c212B36Poppinsw600
                            .copyWith(
                              color:
                                  provider.isDarkMode
                                      ? Colors.white
                                      : const Color(0xFF212B36),
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                            ),
                      ),

                      SvgPicture.asset(
                        Assets.icons.backArrow,
                        width: 20.w,
                        height: 20.h,
                        fit: BoxFit.none,
                        colorFilter: ColorFilter.mode(
                          provider.isDarkMode
                              ? Colors.white
                              : const Color(0xFF212B36),
                          BlendMode.srcIn,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            UIHelper.verticalSpace(5.h),

            ListView.builder(
              itemCount: 3,
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (_, index) {
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 5.h),
                  child: RecommendationCardWidget(
                    image: Assets.images.feed1.path,
                    musicTitle: 'Music Festival',
                    location:
                        'New School Tishman Auditorium 63 5th Ave, New York',
                    dateTime: 'Jan 6 2025 8:00pm',
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }
}
