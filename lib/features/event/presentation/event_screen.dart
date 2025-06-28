import 'package:collegepark50_app/common_widgets/custom_appbar.dart';
import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/navigation_service.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:text_gradiate/text_gradiate.dart';

import '../../../common_widgets/custom_gradiant_button.dart';
import '../../../helpers/all_routes.dart';
import '../widgets/all_events_tab_widget.dart';
import '../widgets/my_event_tab_widget.dart';
import '../widgets/past_event_tab_widget.dart';
import '../widgets/upcomming_event_tab_widget.dart';

class EventScreen extends StatefulWidget {
  const EventScreen({super.key});

  @override
  State<EventScreen> createState() => _EventScreenState();
}

class _EventScreenState extends State<EventScreen> {
  final List<Map<String, dynamic>> _tabList = [
    {'icon': Assets.icons.allEvents, 'text': "All Events"},
    {'icon': Assets.icons.upcommingEvent, 'text': "Upcoming Events"},
    {'icon': Assets.icons.pastEvent, 'text': "Past Events"},
    {'icon': Assets.icons.myEvent, 'text': "My Events"},
  ];

  int selectedTabIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        centerTitle: false,
        title: TextGradiate(
          text: Text(
            'Event',
            style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
              fontSize: 22.sp,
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

      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'This is a registered partnership; an unregistered one is just sole traders working together.',
              style: TextFontStyle.textStyle14c0C0C26Poppins400.copyWith(
                color: const Color(0xFF4E576A),
              ),
            ),

            UIHelper.verticalSpace(16.h),

            CustomGradiantButton(buttonName: 'Create Events', onPressed: () {
              NavigationService.navigateTo(Routes.createEventScreen);
            }),

            UIHelper.verticalSpace(16.h),

            // Custom Tabbar
            SizedBox(
              height: 40.h,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _tabList.length,
                itemBuilder: (context, index) {
                  final bool isSelected = selectedTabIndex == index;
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8.w),
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          selectedTabIndex = index;
                        });
                      },
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SvgPicture.asset(
                            _tabList[index]['icon'],
                            width: 20.w,
                            height: 20.h,
                            fit: BoxFit.cover,
                            colorFilter: ColorFilter.mode(
                              isSelected
                                  ? Color(0xFFCD6AD2)
                                  : const Color(0xFF454F5B),
                              BlendMode.srcIn,
                            ),
                          ),

                          UIHelper.horizontalSpace((6.w)),
                          isSelected
                              ? TextGradiate(
                                text: Text(
                                  _tabList[index]['text'],
                                  style: TextFontStyle
                                      .textStyle16c212B36Poppinsw600
                                      .copyWith(
                                        color: const Color(0xFFF54550),
                                        fontSize: 14.sp,
                                      ),
                                ),
                                colors: const [
                                  Color(0xFF38B7FF),
                                  Color(0xFFCD6AD2),
                                  Color(0xFFF54550),
                                ],
                                gradientType: GradientType.linear,
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                                tileMode: TileMode.clamp,
                              )
                              : Text(
                                _tabList[index]['text'],
                                style: TextFontStyle
                                    .textStyle16c212B36Poppinsw600
                                    .copyWith(
                                      color: const Color(0xFF454F5B),
                                      fontSize: 14.sp,
                                    ),
                              ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // Tab Bar View
            if (selectedTabIndex == 0)
              ListView.builder(
                itemCount: 10,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (_, index) {
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 10.h),
                    child: AllEventsTabWidget(
                      image: Assets.images.feed1.path,
                      musicTitle: 'Music Festival',
                      location:
                          'New School Tishman Auditorium 63 5th Ave, New York',
                      dateTime: 'Jan 6 2025 8:00pm',
                    ),
                  );
                },
              )
            else if (selectedTabIndex == 1)
              ListView.builder(
                itemCount: 10,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (_, index) {
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 10.h),
                    child: UpCommingEventWidget(
                      image: Assets.images.feed1.path,
                      musicTitle: 'Music Festival',
                      location:
                          'New School Tishman Auditorium 63 5th Ave, New York',
                      dateTime: 'Jan 6 2025 8:00pm',
                    ),
                  );
                },
              )
            else if (selectedTabIndex == 2)
              ListView.builder(
                itemCount: 10,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (_, index) {
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 10.h),
                    child: PastEventTabWidget(
                      image: Assets.images.feed1.path,
                      musicTitle: 'Music Festival',
                      location:
                          'New School Tishman Auditorium 63 5th Ave, New York',
                      dateTime: 'Jan 6 2025 8:00pm',
                    ),
                  );
                },
              )
            else
              ListView.builder(
                itemCount: 10,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (_, index) {
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 10.h),
                    child: MyEventTabWidget(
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
        ),
      ),
    );
  }
}
