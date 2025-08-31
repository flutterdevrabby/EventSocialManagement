import 'dart:developer';

import 'package:collegepark50_app/common_widgets/custom_appbar.dart';
import 'package:collegepark50_app/common_widgets/custom_button.dart';
import 'package:collegepark50_app/common_widgets/gradiant_text_widget.dart';
import 'package:collegepark50_app/common_widgets/waiting_widget.dart';
import 'package:collegepark50_app/constants/app_constants.dart';
import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/di.dart';
import 'package:collegepark50_app/helpers/loading_helper.dart';
import 'package:collegepark50_app/helpers/navigation_service.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../common_widgets/custom_alert_box.dart';
import '../../../common_widgets/custom_gradiant_button.dart';
import '../../../helpers/all_routes.dart';
import '../../../networks/api_acess.dart';
import '../../../provider/theme_provider.dart';
import '../data/models/all_event_response_model.dart';
import '../data/models/my_event_reponse_model.dart';
import '../data/models/past_event_response_model.dart';
import '../data/models/upcomming_event_response_model.dart';
import '../widgets/all_events_tab_widget.dart';
import '../widgets/my_event_empty_widget.dart';
import '../widgets/my_event_tab_widget.dart';
import '../widgets/past_event_tab_widget.dart';
import '../widgets/upcomming_event_tab_widget.dart';

class EventScreen extends StatefulWidget {
  const EventScreen({super.key});

  @override
  State<EventScreen> createState() => _EventScreenState();
}

class _EventScreenState extends State<EventScreen> {
  int selectedTabIndex = 0;
  final String accountType = appData.read(kKeyRole).toString();
  List<Map<String, dynamic>> get tabList {
    return [
      {'icon': Assets.icons.allEvents, 'text': "All Events"},
      {'icon': Assets.icons.upcommingEvent, 'text': "Upcoming Events"},
      {'icon': Assets.icons.pastEvent, 'text': "Past Events"},
      if (accountType != 'user')
        {'icon': Assets.icons.myEvent, 'text': "My Events"},
    ];
  }

  @override
  void initState() {
    // All event API call
    allEventRxObj.allEventRx();
    /*  // Upcomming APi Call
    upcommingEventRxObj.upcommingEventRx();
    // Past event API call
    pastEventRxObj.pastEventRx();
    // My event API call
    myEventRxObj.myEventRx(); */

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    log("accountType : ==>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>> $accountType");

    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          appBar: CustomAppBar(
            isDarkMode: provider.isDarkMode,
            centerTitle: false,
            title: GradiantTextWidget(
              text: 'Event',
              style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
                fontSize: 22.sp,
              ),
            ),
          ),
          body: RefreshIndicator(
            color: Colors.black,
            backgroundColor: Colors.transparent,

            onRefresh: () async {
              // Refresh all events
              tabList[selectedTabIndex]['text'] == 'All Events'
                  ? await allEventRxObj.allEventRx()
                  : tabList[selectedTabIndex]['text'] == 'Upcoming Events'
                  ?
                  // Refresh upcoming events
                  await upcommingEventRxObj.upcommingEventRx()
                  : tabList[selectedTabIndex]['text'] == 'Past Events'
                  ?
                  // Refresh past events
                  await pastEventRxObj.pastEventRx()
                  :
                  // Refresh my events
                  await myEventRxObj.myEventRx();
            },
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              physics: AlwaysScrollableScrollPhysics(),
              /* const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ), */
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
                  if (accountType != 'user')
                    CustomGradiantButton(
                      buttonName: 'Create Events',
                      onPressed: () {
                        NavigationService.navigateTo(Routes.createEventScreen);
                      },
                    ),

                  UIHelper.verticalSpace(10.h),

                  /// Custom Tabbar
                  SizedBox(
                    height: 40.h,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: tabList.length,
                      padding: EdgeInsets.zero,
                      itemBuilder: (context, index) {
                        final bool isSelected = selectedTabIndex == index;
                        return Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8.w),
                          child: InkWell(
                            onTap: () {
                              setState(() {
                                selectedTabIndex = index;

                                if (tabList[selectedTabIndex]['text'] ==
                                    'All Events') {
                                  // All event API call
                                  allEventRxObj.allEventRx();
                                } else if (tabList[selectedTabIndex]['text'] ==
                                    'Upcoming Events') {
                                  // Upcomming APi Call
                                  upcommingEventRxObj.upcommingEventRx();
                                } else if (tabList[selectedTabIndex]['text'] ==
                                    'Past Events') {
                                  // Past event API call
                                  pastEventRxObj.pastEventRx();
                                } else if (tabList[selectedTabIndex]['text'] ==
                                    'My Events') {
                                  // My event API call
                                  myEventRxObj.myEventRx();
                                }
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

                  /// Tab View
                  if (tabList[selectedTabIndex]['text'] == 'All Events')
                    _buildAllEventsTab()
                  else if (tabList[selectedTabIndex]['text'] ==
                      'Upcoming Events')
                    _buildUpcomingEventsTab()
                  else if (tabList[selectedTabIndex]['text'] == 'Past Events')
                    _buildPastEventsTab()
                  else if (tabList[selectedTabIndex]['text'] == 'My Events')
                    _buildMyEventsTab(provider.isDarkMode),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildAllEventsTab() {
    return StreamBuilder<AllEventResponseModel>(
      stream: allEventRxObj.allEventRxStream,
      builder: (context, snapshot) {
        // Waiting state
        if (snapshot.connectionState == ConnectionState.waiting) {
          return SizedBox(height: 0.3.sh, child: WaitingWidget());
        } else if (snapshot.data?.data?.events == null ||
            (snapshot.data?.data?.events?.isEmpty ?? true)) {
          return SizedBox(
            height: 0.3.sh,
            child: Center(
              child: Text(
                'No events found',
                style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
                  color: const Color(0xFF4E576A),
                  fontSize: 16.sp,
                ),
              ),
            ),
          );
        } else if (snapshot.hasData) {
          AllEventResponseModel? allEventData = snapshot.data;
          return ListView.builder(
            itemCount: allEventData?.data?.events?.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (_, index) {
              var eventData = allEventData?.data?.events?[index];
              return GestureDetector(
                onLongPress:
                    (eventData?.isMyEvent ?? false)
                        ? () async {
                          await showDialog(
                            context: context,
                            builder: (_) {
                              return AlertDialog(
                                content: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    MaterialButton(
                                      onPressed: () {},
                                      color: Colors.blue,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                          10.r,
                                        ),
                                      ),
                                      child: Text(
                                        "Edit",
                                        style: TextFontStyle
                                            .textStyle16c212B36Poppinsw600
                                            .copyWith(
                                              color: const Color(0xFF000000),
                                              fontSize: 14.sp,
                                            ),
                                      ),
                                    ),

                                    MaterialButton(
                                      onPressed: () {
                                        deleteEventRxObj
                                            .deleteEventRx(id: eventData!.id!)
                                            .waitingForFuture()
                                            .then((success) {
                                              allEventRxObj.allEventRx();
                                              NavigationService.goBack;
                                            });
                                      },
                                      color: Colors.red,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                          10.r,
                                        ),
                                      ),
                                      child: Text(
                                        "Delete",
                                        style: TextFontStyle
                                            .textStyle16c212B36Poppinsw600
                                            .copyWith(
                                              color: const Color(0xFF000000),
                                              fontSize: 14.sp,
                                            ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        }
                        : null,
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 5.h),
                  child: AllEventsTabWidget(
                    image: eventData?.bannerUrl ?? '',
                    musicTitle: eventData?.title ?? '',
                    location: eventData?.venue?.location ?? '',
                    dateTime: DateFormat(
                      "MMM d yyyy h:mma",
                    ).format(eventData!.createdAt!),

                    // Event Details
                    bannerUrl: eventData.bannerUrl ?? '',
                    tags: eventData.tags ?? [],
                    likeCount: eventData.likeCount ?? 0,
                    commentCount: eventData.commentCount ?? 0,

                    // User Details
                    shareCount: eventData.shareCount ?? 0,
                    avatar: eventData.user?.avatar ?? '',
                    name: eventData.user?.name ?? '',
                    createdAt: DateFormat(
                      "MMM d yyyy h:mma",
                    ).format(eventData.createdAt!),
                    title: eventData.title ?? '',
                    description: eventData.description ?? '',

                    // Venue Details
                    phoneNumber: eventData.venue?.phone ?? '',
                    startDate: DateFormat(
                      "MMM d yyyy",
                    ).format(eventData.startDate!),
                    endDate: DateFormat(
                      "MMM d yyyy",
                    ).format(eventData.startDate!),
                    startTime: DateFormat("h:mma").format(eventData.startDate!),
                    endTime: DateFormat("h:mma").format(eventData.startDate!),
                  ),
                ),
              );
            },
          );
        } else {
          return SizedBox.shrink();
        }
      },
    );
  }

  Widget _buildUpcomingEventsTab() {
    return StreamBuilder<UpcommingEventResponseModel>(
      stream: upcommingEventRxObj.upcommingEventRxStream,
      builder: (context, snapshot) {
        // Waiting state
        if (snapshot.connectionState == ConnectionState.waiting) {
          return SizedBox(height: 0.3.sh, child: WaitingWidget());
        } else if (snapshot.data?.data?.events == null ||
            (snapshot.data?.data?.events?.isEmpty ?? true)) {
          return SizedBox(
            height: 0.3.sh,
            child: Center(
              child: Text(
                'Upcomming events not found!',
                style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
                  color: const Color(0xFF4E576A),
                  fontSize: 16.sp,
                ),
              ),
            ),
          );
        } else if (snapshot.hasData) {
          UpcommingEventResponseModel? upcommingEventData = snapshot.data;
          return ListView.builder(
            itemCount: upcommingEventData?.data?.events?.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (_, index) {
              var eventData = upcommingEventData?.data?.events?[index];

              return GestureDetector(
                onLongPress:
                    (eventData?.isMyEvent ?? false)
                        ? () async {
                          await showDialog(
                            context: context,
                            builder: (_) {
                              return AlertDialog(
                                content: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    MaterialButton(
                                      onPressed: () {},
                                      color: Colors.blue,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                          10.r,
                                        ),
                                      ),
                                      child: Text(
                                        "Edit",
                                        style: TextFontStyle
                                            .textStyle16c212B36Poppinsw600
                                            .copyWith(
                                              color: const Color(0xFF000000),
                                              fontSize: 14.sp,
                                            ),
                                      ),
                                    ),

                                    MaterialButton(
                                      onPressed: () {
                                        deleteEventRxObj
                                            .deleteEventRx(id: eventData!.id!)
                                            .waitingForFuture()
                                            .then((success) {
                                              // Upcomming APi Call
                                              upcommingEventRxObj
                                                  .upcommingEventRx();
                                              NavigationService.goBack;
                                            });
                                      },
                                      color: Colors.red,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                          10.r,
                                        ),
                                      ),
                                      child: Text(
                                        "Delete",
                                        style: TextFontStyle
                                            .textStyle16c212B36Poppinsw600
                                            .copyWith(
                                              color: const Color(0xFF000000),
                                              fontSize: 14.sp,
                                            ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        }
                        : null,
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 5.h),
                  child: UpCommingEventWidget(
                    image: eventData?.bannerUrl ?? '',
                    musicTitle: eventData?.title ?? '',
                    location: eventData?.venue?.location ?? '',
                    dateTime: DateFormat(
                      "MMM d yyyy h:mma",
                    ).format(eventData!.createdAt!),

                    // Event Details
                    bannerUrl: eventData.bannerUrl ?? '',
                    tags: eventData.tags ?? [],
                    likeCount: eventData.likeCount ?? 0,
                    commentCount: eventData.commentCount ?? 0,

                    // User Details
                    shareCount: eventData.shareCount ?? 0,
                    avatar: eventData.user?.avatar ?? '',
                    name: eventData.user?.name ?? '',
                    createdAt: DateFormat(
                      "MMM d yyyy h:mma",
                    ).format(eventData.createdAt!),
                    title: eventData.title ?? '',
                    description: eventData.description ?? '',

                    // Venue Details
                    phoneNumber: eventData.venue?.phone ?? '',
                    startDate: DateFormat(
                      "MMM d yyyy",
                    ).format(eventData.startDate!),
                    endDate: DateFormat(
                      "MMM d yyyy",
                    ).format(eventData.startDate!),
                    startTime: DateFormat("h:mma").format(eventData.startDate!),
                    endTime: DateFormat("h:mma").format(eventData.startDate!),
                  ),
                ),
              );
            },
          );
        } else {
          return SizedBox.shrink();
        }
      },
    );
  }

  Widget _buildPastEventsTab() {
    return StreamBuilder<PastEventResponseModel>(
      stream: pastEventRxObj.pastEventRxStream,
      builder: (context, snapshot) {
        // Waiting state
        if (snapshot.connectionState == ConnectionState.waiting) {
          return SizedBox(height: 0.3.sh, child: WaitingWidget());
        } else if (snapshot.data?.data?.events == null ||
            (snapshot.data?.data?.events?.isEmpty ?? true)) {
          return SizedBox(
            height: 0.3.sh,
            child: Center(
              child: Text(
                'Past events not found!',
                style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
                  color: const Color(0xFF4E576A),
                  fontSize: 16.sp,
                ),
              ),
            ),
          );
        } else if (snapshot.hasData) {
          PastEventResponseModel? pastEventData = snapshot.data;
          return ListView.builder(
            itemCount: pastEventData?.data?.events?.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (_, index) {
              var eventData = pastEventData?.data?.events?[index];

              return GestureDetector(
                onLongPress:
                    (eventData?.isMyEvent ?? false)
                        ? () async {
                          await showDialog(
                            context: context,
                            builder: (_) {
                              return AlertDialog(
                                content: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    MaterialButton(
                                      onPressed: () {},
                                      color: Colors.blue,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                          10.r,
                                        ),
                                      ),
                                      child: Text(
                                        "Edit",
                                        style: TextFontStyle
                                            .textStyle16c212B36Poppinsw600
                                            .copyWith(
                                              color: const Color(0xFF000000),
                                              fontSize: 14.sp,
                                            ),
                                      ),
                                    ),

                                    MaterialButton(
                                      onPressed: () {
                                        deleteEventRxObj
                                            .deleteEventRx(id: eventData!.id!)
                                            .waitingForFuture()
                                            .then((success) {
                                              // Past event API call
                                              pastEventRxObj.pastEventRx();
                                              NavigationService.goBack;
                                            });
                                      },
                                      color: Colors.red,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                          10.r,
                                        ),
                                      ),
                                      child: Text(
                                        "Delete",
                                        style: TextFontStyle
                                            .textStyle16c212B36Poppinsw600
                                            .copyWith(
                                              color: const Color(0xFF000000),
                                              fontSize: 14.sp,
                                            ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        }
                        : null,
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 5.h),
                  child: PastEventTabWidget(
                    image: eventData?.bannerUrl ?? '',
                    musicTitle: eventData?.title ?? '',
                    location: eventData?.venue?.location ?? '',
                    dateTime: DateFormat(
                      "MMM d yyyy h:mma",
                    ).format(eventData!.createdAt!),

                    // Event Details
                    bannerUrl: eventData.bannerUrl ?? '',
                    tags: eventData.tags ?? [],
                    likeCount: eventData.likeCount ?? 0,
                    commentCount: eventData.commentCount ?? 0,

                    // User Details
                    shareCount: eventData.shareCount ?? 0,
                    avatar: eventData.user?.avatar ?? '',
                    name: eventData.user?.name ?? '',
                    createdAt: DateFormat(
                      "MMM d yyyy h:mma",
                    ).format(eventData.createdAt!),
                    title: eventData.title ?? '',
                    description: eventData.description ?? '',

                    // Venue Details
                    phoneNumber: eventData.venue?.phone ?? '',
                    startDate: DateFormat(
                      "MMM d yyyy",
                    ).format(eventData.startDate!),
                    endDate: DateFormat(
                      "MMM d yyyy",
                    ).format(eventData.startDate!),
                    startTime: DateFormat("h:mma").format(eventData.startDate!),
                    endTime: DateFormat("h:mma").format(eventData.startDate!),
                  ),
                ),
              );
            },
          );
        } else {
          return SizedBox.shrink();
        }
      },
    );
  }

  Widget _buildMyEventsTab(bool isDarkMode) {
    return StreamBuilder<MyEventResponseModel>(
      stream: myEventRxObj.myEventRxStream,
      builder: (context, snapshot) {
        // Waiting state
        if (snapshot.connectionState == ConnectionState.waiting) {
          return SizedBox(height: 0.3.sh, child: WaitingWidget());
        } else if (snapshot.data?.data?.events == null ||
            (snapshot.data?.data?.events?.isEmpty ?? true)) {
          return Padding(
            padding: EdgeInsets.symmetric(vertical: 5.h),
            child: Center(child: MyEventEmptyWidget(isDarkMode: isDarkMode)),
          );
        } else if (snapshot.hasData) {
          MyEventResponseModel? myEventData = snapshot.data;
          return ListView.builder(
            itemCount: myEventData?.data?.events?.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (_, index) {
              var eventData = myEventData?.data?.events?[index];

              return GestureDetector(
                onLongPress:
                    (eventData?.isMyEvent ?? false)
                        ? () async {
                          await showDialog(
                            context: context,
                            builder: (_) {
                              return AlertDialog(
                                content: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    MaterialButton(
                                      onPressed: () {},
                                      color: Colors.blue,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                          10.r,
                                        ),
                                      ),
                                      child: Text(
                                        "Edit",
                                        style: TextFontStyle
                                            .textStyle16c212B36Poppinsw600
                                            .copyWith(
                                              color: const Color(0xFF000000),
                                              fontSize: 14.sp,
                                            ),
                                      ),
                                    ),

                                    MaterialButton(
                                      onPressed: () {
                                        deleteEventRxObj
                                            .deleteEventRx(id: eventData!.id!)
                                            .waitingForFuture()
                                            .then((success) {
                                              // My event API call
                                              myEventRxObj.myEventRx();

                                              NavigationService.goBack;
                                            });
                                      },
                                      color: Colors.red,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                          10.r,
                                        ),
                                      ),
                                      child: Text(
                                        "Delete",
                                        style: TextFontStyle
                                            .textStyle16c212B36Poppinsw600
                                            .copyWith(
                                              color: const Color(0xFF000000),
                                              fontSize: 14.sp,
                                            ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        }
                        : null,
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 5.h),
                  child: MyEventTabWidget(
                    image: eventData?.bannerUrl ?? '',
                    musicTitle: eventData?.title ?? '',
                    location: eventData?.venue?.location ?? '',
                    dateTime: DateFormat(
                      "MMM d yyyy h:mma",
                    ).format(eventData!.createdAt!),

                    // Event Details
                    bannerUrl: eventData.bannerUrl ?? '',
                    tags: eventData.tags ?? [],
                    likeCount: eventData.likeCount ?? 0,
                    commentCount: eventData.commentCount ?? 0,

                    // User Details
                    shareCount: eventData.shareCount ?? 0,
                    avatar: eventData.user?.avatar ?? '',
                    name: eventData.user?.name ?? '',
                    createdAt: DateFormat(
                      "MMM d yyyy h:mma",
                    ).format(eventData.createdAt!),
                    title: eventData.title ?? '',
                    description: eventData.description ?? '',

                    // Venue Details
                    phoneNumber: eventData.venue?.phone ?? '',
                    startDate: DateFormat(
                      "MMM d yyyy",
                    ).format(eventData.startDate!),
                    endDate: DateFormat(
                      "MMM d yyyy",
                    ).format(eventData.startDate!),
                    startTime: DateFormat("h:mma").format(eventData.startDate!),
                    endTime: DateFormat("h:mma").format(eventData.startDate!),
                  ),
                ),
              );
            },
          );
        } else {
          return SizedBox.shrink();
        }
      },
    );
  }
}
