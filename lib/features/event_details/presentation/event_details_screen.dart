import 'package:avatar_stack/animated_avatar_stack.dart';
import 'package:collegepark50_app/common_widgets/custom_appbar.dart';
import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:text_gradiate/text_gradiate.dart';

import '../../../gen/assets.gen.dart';
import '../../../gen/colors.gen.dart';
import '../../../provider/theme_provider.dart';
import '../widgets/dj_tab/dj_infromtation_tab_widget.dart';
import '../widgets/event_card_details.dart';
import '../widgets/host_information_tab/host_information_tab_widget.dart';
import '../widgets/previous_event_gallery_tab/previous_event_tab_widget.dart';

class EventDetailsScreen extends StatefulWidget {
  final String eventTitle;
  final String image;
  final List<String> tagList;
  final String totalLikes;
  final String totalComments;
  final String totalShare;
  final String profileImage;
  final String userName;
  final String time;
  final String musicTitle;
  final String musicDescription;
  final String dateTime;
  final String location;
  final String organizerLogo;
  final String organizerName;
  // DateTime and Venue same with location and time
  final String contactNumber;

  const EventDetailsScreen({
    super.key,
    required this.eventTitle,
    required this.image,
    required this.tagList,
    required this.totalLikes,
    required this.totalComments,
    required this.totalShare,
    required this.profileImage,
    required this.userName,
    required this.time,
    required this.musicTitle,
    required this.musicDescription,
    required this.dateTime,
    required this.location,
    required this.organizerLogo,
    required this.organizerName,
    required this.contactNumber,
  });

  @override
  State<EventDetailsScreen> createState() => _EventDetailsScreenState();
}

class _EventDetailsScreenState extends State<EventDetailsScreen> {
  final List<String> _tabList = [
    "DJs Information",
    "Host Information",
    "Previous Event Gallery",
  ];

  int selectedTabIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          appBar: CustomAppBar(
            isDarkMode: provider.isDarkMode,
            automaticallyImplyLeading: true,
            centerTitle: false,
            titleText: widget.eventTitle,
          ),

          body: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            physics: BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Image
                ClipRRect(
                  borderRadius: BorderRadius.circular(12.r),
                  child: Image.asset(
                    widget.image,
                    height: 200.h,
                    width: 1.sw,
                    fit: BoxFit.cover,
                  ),
                ),

                UIHelper.verticalSpace(16.h),

                // List of Tag
                SizedBox(
                  height: 30.h,
                  child: ListView.builder(
                    itemCount: widget.tagList.length,
                    scrollDirection: Axis.horizontal,

                    itemBuilder: (context, index) {
                      return Container(
                        margin: EdgeInsets.only(right: 10.w),
                        alignment: Alignment.center,
                        padding: EdgeInsets.symmetric(horizontal: 8.w),
                        decoration: ShapeDecoration(
                          shape: RoundedRectangleBorder(
                            side: BorderSide(
                              width: 1.w,
                              color: const Color(0x4CF54550),
                            ),
                            borderRadius: BorderRadius.circular(99.r),
                          ),
                        ),

                        child: TextGradiate(
                          text: Text(
                            widget.tagList[index],
                            style: TextFontStyle.textStyle14c000000Poppins500
                                .copyWith(
                                  color: const Color(0xFFF54550),
                                  fontSize: 12.sp,
                                ),
                          ),
                          colors: [
                            AppColors.c38B7FF,
                            AppColors.cCD6AD2,
                            AppColors.cF54650,
                          ],
                          gradientType: GradientType.linear,
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ),
                      );
                    },
                  ),
                ),

                UIHelper.verticalSpace(16.h),

                Divider(color: const Color(0xFFDFE3E8), thickness: 1.w),
                UIHelper.verticalSpace(10.h),

                // Like, Comment, Share Row
                FittedBox(
                  child: Row(
                    children: [
                      Row(
                        children: [
                          SvgPicture.asset(
                            Assets.icons.like,
                            width: 20.w,
                            height: 20.h,
                          ),
                          UIHelper.horizontalSpace(5.w),

                          Text("${widget.totalLikes} Likes"),
                        ],
                      ),
                      UIHelper.horizontalSpace(10.w),
                      SvgPicture.asset(
                        Assets.icons.line,
                        width: 20.w,
                        height: 20.h,
                      ),
                      UIHelper.horizontalSpace(10.w),
                      Row(
                        children: [
                          SvgPicture.asset(
                            Assets.icons.comment,
                            width: 20.w,
                            height: 20.h,
                          ),
                          UIHelper.horizontalSpace(5.w),
                          Text("${widget.totalComments} Comment"),
                        ],
                      ),
                      UIHelper.horizontalSpace(10.w),
                      SvgPicture.asset(
                        Assets.icons.line,
                        width: 20.w,
                        height: 20.h,
                      ),
                      UIHelper.horizontalSpace(10.w),
                      Row(
                        children: [
                          SvgPicture.asset(
                            Assets.icons.send,
                            width: 20.w,
                            height: 20.h,
                          ),
                          UIHelper.horizontalSpace(5.w),
                          Text("${widget.totalShare} Share"),
                        ],
                      ),
                    ],
                  ),
                ),

                UIHelper.verticalSpace(10.h),
                Divider(color: const Color(0xFFDFE3E8), thickness: 1.w),

                Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(99.r),
                      child: Image.asset(
                        widget.profileImage,
                        width: 40.w,
                        height: 40.h,
                        fit: BoxFit.cover,
                      ),
                    ),
                    UIHelper.horizontalSpace(16.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.userName,
                            style: TextFontStyle.textStyle16c212B36Poppinsw600,
                          ),
                          Text(
                            widget.time,
                            style: TextFontStyle.textStyle16c212B36Poppinsw600
                                .copyWith(
                                  color: const Color(0xFF919EAB),
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                UIHelper.verticalSpace(12.h),
                // Music Title
                Text(
                  widget.musicTitle,
                  style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
                    color: const Color(0xFF161C24),
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                UIHelper.verticalSpace(5.h),

                Text(
                  widget.musicDescription,
                  style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
                    color: const Color(0xFF637381),
                    fontSize: 14.sp,

                    fontWeight: FontWeight.w400,
                  ),
                ),

                UIHelper.verticalSpace(5.h),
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
                        widget.location,
                        style: TextFontStyle.textStyle16c212B36Poppinsw600
                            .copyWith(
                              color: const Color(0xFF454F5B),
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                            ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                UIHelper.verticalSpace(5.h),

                // Date and Time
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
                        widget.dateTime,
                        style: TextFontStyle.textStyle16c212B36Poppinsw600
                            .copyWith(
                              color: const Color(0xFF454F5B),
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                            ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                UIHelper.verticalSpace(5.h),
                // Profile Views
                AnimatedAvatarStack(
                  height: 28.h,
                  avatars: [
                    for (var n = 0; n < 3; n++)
                      NetworkImage('https://i.pravatar.cc/150?img=$n'),
                  ],
                ),

                UIHelper.verticalSpace(5.h),

                // Event Card Widget
                EventCardDetails(
                  dateTime: widget.dateTime,
                  organizerName: widget.organizerName,
                  organizerLogo: widget.organizerLogo,
                  location: widget.location,
                ),

                // Tabbar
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
                          child:
                              isSelected
                                  ? TextGradiate(
                                    text: Text(
                                      _tabList[index],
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
                                    _tabList[index],
                                    style: TextFontStyle
                                        .textStyle16c212B36Poppinsw600
                                        .copyWith(
                                          color: const Color(0xFF454F5B),
                                          fontSize: 14.sp,
                                        ),
                                  ),
                        ),
                      );
                    },
                  ),
                ),

                if (selectedTabIndex == 0)
                  DjInfromtationTabWidget(
                    toalFollower: "1000",
                    totalFollowing: "1000",
                    name: 'DJ Evaneo',
                    profileImage: widget.profileImage,
                    lyricsName: "Best DJ in Rock song, Trendy Music and Others",
                    location: 'Los Angels, United States',
                  )
                else if (selectedTabIndex == 1)
                  HostInformationTabWidget(
                    toalFollower: "1000",
                    totalFollowing: "1000",
                    name: 'DJ Evaneo',
                    profileImage: widget.profileImage,
                    lyricsName: "Best DJ in Rock song, Trendy Music and Others",
                    location: 'Los Angels, United States',
                  )
                else
                  PreviousEventTabWidget(),
              ],
            ),
          ),
        );
      },
    );
  }
}
