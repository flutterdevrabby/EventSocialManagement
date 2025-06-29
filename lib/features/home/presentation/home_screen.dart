import 'dart:developer';

import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/all_routes.dart';
import 'package:collegepark50_app/helpers/navigation_service.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:text_gradiate/text_gradiate.dart';

import '../../../provider/theme_provider.dart';
import '../widgets/discover_tab/discover_tab_widget.dart';
import '../widgets/drawer/drawer_widget.dart';
import '../widgets/feed_tab/feed_tab_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> _tabList = ["Feed", "Discover"];

  int selectedTabIndex = 0;

  @override
  Widget build(BuildContext context) {
 final isDarkMode = context.read<ThemeProvider>().isDarkMode;
    log(">>>>>>>> ${isDarkMode.toString()}");
    return Scaffold(
      endDrawer: DrawerWidget(),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        physics: ClampingScrollPhysics(),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SvgPicture.asset(
                    Assets.icons.logo,
                    width: 30.w,
                    height: 30.h,
                    fit: BoxFit.cover,
                  ),

                  Spacer(),

                  // Search Icon
                  InkWell(
                    onTap: () {},
                    child: Container(
                      padding: EdgeInsets.all(6.sp),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Color(0xFFDFE3E8),
                          width: 1.w,
                        ),
                      ),
                      child: SvgPicture.asset(
                        Assets.icons.searchIcon,
                        width: 20.w,
                        height: 20.h,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  UIHelper.horizontalSpace(10.w),

                  // Notification Icon
                  InkWell(
                    onTap: () {
                      NavigationService.navigateTo(Routes.notificationScreen);
                    },
                    child: Container(
                      padding: EdgeInsets.all(6.sp),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Color(0xFFDFE3E8),
                          width: 1.w,
                        ),
                      ),
                      child: SvgPicture.asset(
                        Assets.icons.notification,
                        width: 20.w,
                        height: 20.h,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),

                  UIHelper.horizontalSpace(10.w),

                  // Avatar
                  Builder(
                    builder: (context) {
                      return InkWell(
                        onTap: () {
                          // Open Drawer When User Click Their Profile
                          Scaffold.of(context).openEndDrawer();
                        },
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(99.r),
                          child: Image.asset(
                            Assets.images.avatar.path,
                            width: 40.w,
                            height: 40.h,
                            fit: BoxFit.contain,
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),

              UIHelper.verticalSpace(20.h),

              // Post new
              InkWell(
                onTap: () {
                  var data = {
                    "name": "Evaneo",
                    "userPhoto": Assets.images.avatar.path,
                  };
                  NavigationService.navigateToWithArgs(
                    Routes.postPageScreen,
                    data,
                  );
                },
                child: Container(
                  width: 1.sw,
                  padding: EdgeInsets.all(16.sp),
                  decoration: ShapeDecoration(
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      side: BorderSide(
                        width: 1.w,
                        color: const Color(0x19010313),
                      ),
                      borderRadius: BorderRadius.circular(12.sp),
                    ),
                  ),
                  child: Row(
                    spacing: 10.w,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(99.r),
                        child: Image.asset(
                          Assets.images.avatar.path,
                          width: 40.w,
                          height: 40.h,
                          fit: BoxFit.contain,
                        ),
                      ),

                      Expanded(
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 15.w,
                            vertical: 15.h,
                          ),
                          decoration: BoxDecoration(
                            color: Color(0xFFF1F1F1),
                            border: Border.all(
                              color: Color(0xFFDFE3E8),
                              width: 1.w,
                            ),
                            borderRadius: BorderRadius.circular(8.sp),
                          ),
                          child: Text(
                            "What's on your mind?",
                            style: TextFontStyle.textStyle12c000000Poppins400
                                .copyWith(color: const Color(0xFF637381)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              UIHelper.verticalSpace(20.h),

              // Custom Tabbar
              SizedBox(
                height: 40.h,
                child: Row(
                  children: List.generate(_tabList.length, (index) {
                    final bool isSelected = selectedTabIndex == index;
                    return Expanded(
                      child: InkWell(
                        onTap: () {
                          setState(() {
                            selectedTabIndex = index;
                          });
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal:
                                0, // No need for horizontal padding, Expanded fills space
                            vertical: 10.h,
                          ),
                          alignment: Alignment.center,
                          decoration:
                              isSelected
                                  ? BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(8.r),
                                      topRight: Radius.circular(8.r),
                                    ),
                                    border: Border(
                                      bottom: BorderSide(
                                        color: Color(0xFF38B7FF),
                                        width: 1.w,
                                      ),
                                    ),
                                  )
                                  : BoxDecoration(
                                    border: Border(
                                      bottom: BorderSide(
                                        color: Color(0xFFDFE3E8),
                                        width: 1.w,
                                      ),
                                    ),
                                  ),
                          child:
                              isSelected
                                  ? TextGradiate(
                                    text: Text(
                                      _tabList[index],
                                      style: TextStyle(
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.black,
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
                                        .textStyle16c0C0C26Poppins600
                                        .copyWith(
                                          color: const Color(0xFF919EAB),
                                          fontWeight: FontWeight.w500,
                                        ),
                                  ),
                        ),
                      ),
                    );
                  }),
                ),
              ),

              UIHelper.verticalSpace(10.h),
              // Tab Content
              if (selectedTabIndex == 0)
                // Feed Tab
                ListView.builder(
                  itemCount: 10,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (_, index) {
                    return Padding(
                      padding: EdgeInsets.symmetric(vertical: 10.h),
                      child: FeedCardWidget(
                        userPhoto: Assets.images.avatar.path,
                        userName: 'Dj Smith',
                        time: '12 min ago',
                        caption:
                            "This was one of the most epic journeys I've ever taken to attend a program",
                        tagList: [
                          '#enjoymoment',
                          ' #party',
                          ' #moment',
                          '#nightout',
                          '#enjoymoment',
                          ' #party',
                          ' #moment',
                          '#nightout',
                        ],
                        imageList: [
                          Assets.images.feed1.path,
                          Assets.images.feed2.path,
                          Assets.images.feed2.path,
                          Assets.images.feed1.path,
                        ],
                        totalLike: '899',
                        totalComments: '25',
                        totalShare: '26',
                      ),
                    );
                  },
                )
              else if (selectedTabIndex == 1)
                // Discover Tab
                DiscoverTabWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
