import 'package:collegepark50_app/common_widgets/custom_appbar.dart';
import 'package:collegepark50_app/common_widgets/gradiant_text_widget.dart';
import 'package:collegepark50_app/constants/app_constants.dart';
import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/di.dart';
import 'package:collegepark50_app/helpers/navigation_service.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

import '../../../common_widgets/custom_gradiant_button.dart';
import '../../../helpers/all_routes.dart';
import '../../../provider/theme_provider.dart';
import '../widgets/all_events_tab_widget.dart';
import '../widgets/my_event_empty_widget.dart';
import '../widgets/past_event_tab_widget.dart';
import '../widgets/upcomming_event_tab_widget.dart';

class EventScreen extends StatefulWidget {
  const EventScreen({super.key});

  @override
  State<EventScreen> createState() => _EventScreenState();
}

class _EventScreenState extends State<EventScreen> {
  int selectedTabIndex = 0;

  List<Map<String, dynamic>> get tabList {
    final String accountType = appData.read(kKeyAccountType).toString();
    return [
      {'icon': Assets.icons.allEvents, 'text': "All Events"},
      {'icon': Assets.icons.upcommingEvent, 'text': "Upcoming Events"},
      {'icon': Assets.icons.pastEvent, 'text': "Past Events"},
      if (accountType != '0')
        {'icon': Assets.icons.myEvent, 'text': "My Events"},
    ];
  }

  @override
  Widget build(BuildContext context) {
    final String accountType = appData.read(kKeyAccountType).toString();

    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          appBar: CustomAppBar(isDarkMode: provider.isDarkMode,
            centerTitle: false,
            title: GradiantTextWidget(
              text: 'Event',
              style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
                fontSize: 22.sp,
              ),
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
        
                // Show button only when accountType is not 0
                if (accountType != '0')
                  CustomGradiantButton(
                    buttonName: 'Create Events',
                    onPressed: () {
                      NavigationService.navigateTo(Routes.createEventScreen);
                    },
                  ),
        
                UIHelper.verticalSpace(16.h),
        
                /// Custom Tabbar
                SizedBox(
                  height: 40.h,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: tabList.length,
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
                                tabList[index]['icon'],
                                width: 20.w,
                                height: 20.h,
                                fit: BoxFit.cover,
                                colorFilter: ColorFilter.mode(
                                  isSelected
                                      ? const Color(0xFFCD6AD2)
                                      : const Color(0xFF454F5B),
                                  BlendMode.srcIn,
                                ),
                              ),
                              UIHelper.horizontalSpace(6.w),
                              isSelected
                                  ? GradiantTextWidget(
                                    text: tabList[index]['text'],
                                    style: TextFontStyle
                                        .textStyle16c212B36Poppinsw600
                                        .copyWith(
                                          color: const Color(0xFFF54550),
                                          fontSize: 14.sp,
                                        ),
                                  )
                                  : Text(
                                    tabList[index]['text'],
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
        
                UIHelper.verticalSpace(12.h),
        
                /// Tab View
                if (tabList[selectedTabIndex]['text'] == 'All Events')
                  _buildAllEventsTab()
                else if (tabList[selectedTabIndex]['text'] == 'Upcoming Events')
                  _buildUpcomingEventsTab()
                else if (tabList[selectedTabIndex]['text'] == 'Past Events')
                  _buildPastEventsTab()
                else if (tabList[selectedTabIndex]['text'] == 'My Events')
                  _buildMyEventsTab( provider.isDarkMode),
              ],
            ),
          ),
        );
      }
    );
  }

  Widget _buildAllEventsTab() {
    return ListView.builder(
      itemCount: 10,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (_, index) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 10.h),
          child: AllEventsTabWidget(
            image: Assets.images.feed1.path,
            musicTitle: 'Music Festival',
            location: 'New School Tishman Auditorium 63 5th Ave, New York',
            dateTime: 'Jan 6 2025 8:00pm',
          ),
        );
      },
    );
  }

  Widget _buildUpcomingEventsTab() {
    return ListView.builder(
      itemCount: 10,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (_, index) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 10.h),
          child: UpCommingEventWidget(
            image: Assets.images.feed1.path,
            musicTitle: 'Music Festival',
            location: 'New School Tishman Auditorium 63 5th Ave, New York',
            dateTime: 'Jan 6 2025 8:00pm',
          ),
        );
      },
    );
  }

  Widget _buildPastEventsTab() {
    return ListView.builder(
      itemCount: 10,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (_, index) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 10.h),
          child: PastEventTabWidget(
            image: Assets.images.feed1.path,
            musicTitle: 'Music Festival',
            location: 'New School Tishman Auditorium 63 5th Ave, New York',
            dateTime: 'Jan 6 2025 8:00pm',
          ),
        );
      },
    );
  }

  Widget _buildMyEventsTab(bool isDarkMode) {
    return ListView.builder(
      itemCount: 1,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (_, index) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 10.h),
          child: MyEventEmptyWidget(isDarkMode:isDarkMode ,),/* MyEventTabWidget(
            image: Assets.images.feed1.path,
            musicTitle: 'Music Festival',
            location: 'New School Tishman Auditorium 63 5th Ave, New York',
            dateTime: 'Jan 6 2025 8:00pm',
          ), */
        );
      },
    );
  }
}
