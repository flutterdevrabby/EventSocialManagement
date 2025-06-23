import 'dart:developer';

import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import 'discover_event_card_widget.dart';
import '../recommendation_card_widget.dart';

class DiscoverTabWidget extends StatelessWidget {
  const DiscoverTabWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title Here
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Discover Nearby Events',
              style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
                color: const Color(0xFF161C24),
                fontSize: 18.sp,
              ),
            ),

            InkWell(
              onTap: () {
               
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'View all',
                    style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
                      color: const Color(0xFF212B36),
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SvgPicture.asset(
                    Assets.icons.backArrow,
                    width: 20.w,
                    height: 20.h,
                    fit: BoxFit.none,
                  ),
                ],
              ),
            ),
          ],
        ),
        UIHelper.verticalSpace(16.h),

        ListView.builder(
          itemCount: 3,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemBuilder: (_, index) {
            return Padding(
              padding: EdgeInsets.symmetric(vertical: 10.h),
              child: DiscoverEventCardWidget(
                image: Assets.images.feed1.path,
                musicTitle: 'Music Festival',
                location: 'Venue New York',
                dateTime: 'Jan 5 2025 8.00pm',
              ),
            );
          },
        ),
        UIHelper.verticalSpace(16.h),

        //Trending Events
        Text(
          'Trending Events',
          style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
            color: const Color(0xFF161C24),
            fontSize: 18.sp,
          ),
        ),

        UIHelper.verticalSpace(16.h),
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
              return Container(
                margin: EdgeInsets.only(right: 12.w),
                alignment: Alignment.center,
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 24.h),
                decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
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
                            color: Colors.black,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                          ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),

        UIHelper.verticalSpace(16.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Recommendation For You',
              style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
                color: const Color(0xFF161C24),
                fontSize: 18.sp,
              ),
            ),

            InkWell(
              onTap: () {
                log('CLick me');
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'View all',
                    style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
                      color: const Color(0xFF212B36),
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SvgPicture.asset(
                    Assets.icons.backArrow,
                    width: 20.w,
                    height: 20.h,
                    fit: BoxFit.none,
                  ),
                ],
              ),
            ),
          ],
        ),

        UIHelper.verticalSpace(16.h),

        ListView.builder(
          itemCount: 3,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemBuilder: (_, index) {
            return Padding(
              padding: EdgeInsets.symmetric(vertical: 10.h),
              child: RecommendationCardWidget(
                image: Assets.images.feed1.path,
                musicTitle: 'Music Festival',
                location: 'New School Tishman Auditorium 63 5th Ave, New York',
                time: 'Jan 6 2025 8:00pm',
              ),
            );
          },
        ),
      ],
    );
  }
}
