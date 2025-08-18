import 'package:collegepark50_app/common_widgets/gradiant_text_widget.dart';
import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/all_routes.dart';
import 'package:collegepark50_app/helpers/navigation_service.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:collegepark50_app/provider/home_feed_provider.dart';
import 'package:collegepark50_app/provider/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import '../../../common_widgets/waiting_widget.dart';
import '../../../networks/api_acess.dart';
import '../data/model/all_user_response_model.dart';
import '../widgets/discover_tab/discover_tab_widget.dart';
import '../widgets/drawer/drawer_widget.dart';
import '../widgets/feed_tab/feed_tab_widget.dart';
import '../widgets/new_post/new_post_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> _tabList = ["Feed", "Discover"];

  int selectedTabIndex = 0;

  @override
  void initState() {
    userAllPostRxObj.userPostRx();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: DrawerWidget(),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        physics: BouncingScrollPhysics(),
        child: SafeArea(
          child: Consumer<ThemeProvider>(
            builder: (context, themeProvider, child) {
              bool isDarkMode = themeProvider.isDarkMode;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      // Logo
                      Image.asset(
                        Assets.images.logos.path,
                        width: 150.w,
                        // height: 30.h,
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
                          NavigationService.navigateTo(
                            Routes.notificationScreen,
                          );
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
                      NavigationService.navigateToWithArgs(
                        Routes.createPostScreen,
                        {"bottomId": 0, "isTitle": false},
                      );
                    },
                    child: NewPostWidget(isDarkMode: isDarkMode),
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
                                horizontal: 0.w,
                                vertical: 10.h,
                              ),
                              alignment: Alignment.center,
                              decoration:
                                  isSelected
                                      ? BoxDecoration(
                                        color:
                                            isDarkMode
                                                ? Colors.transparent
                                                : Colors.white,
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
                                      ? GradiantTextWidget(
                                        text: _tabList[index],
                                        style: TextStyle(
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black,
                                        ),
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

                  UIHelper.verticalSpace(5.h),
                  // Tab Content
                  selectedTabIndex == 0
                      ?
                      // Feed Tab
                      Consumer<HomeFeedProvider>(
                        builder: (context, provider, child) {
                          return StreamBuilder<Object>(
                            stream: null,
                            builder: (context, snapshot) {
                              return StreamBuilder<AllUserResponseModel>(
                                stream: userAllPostRxObj.userAllPostRxStream,
                                builder: (context, snapshot) {
                                  if (snapshot.connectionState ==
                                      ConnectionState.waiting) {
                                    return SizedBox(
                                      height: 0.3.sh,
                                      child: WaitingWidget(),
                                    );
                                  } else if (!snapshot.hasData ||
                                      snapshot.data!.data!.posts!.isEmpty) {
                                    return SizedBox(
                                      height: 0.3.sh,
                                      child: Center(
                                        child: Text(
                                          "You haven't any post",
                                          style: TextFontStyle
                                              .textStyle16c212B36Poppinsw600
                                              .copyWith(
                                                color:
                                                    themeProvider.isDarkMode
                                                        ? Color(0xFFA7B0B9)
                                                        : Color(0xFF919EAB),
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.w400,
                                              ),
                                        ),
                                      ),
                                    );
                                  } else if (snapshot.hasData) {
                                    AllUserResponseModel? postModel =
                                        snapshot.data;
                                    return ListView.builder(
                                      itemCount: postModel?.data?.posts?.length,
                                      shrinkWrap: true,
                                      physics: NeverScrollableScrollPhysics(),
                                      itemBuilder: (_, index) {
                                        final post =
                                            postModel?.data?.posts?[index];

                                        return Padding(
                                          padding: EdgeInsets.symmetric(
                                            vertical: 5.h,
                                          ),
                                          child: FeedCardWidget(
                                            id: post?.id ?? 0,
                                            userPhoto: post?.user?.avatar ?? '',
                                            userName: post?.user?.name ?? '',
                                            time: post?.createdAt ?? '',
                                            content: post?.content ?? '',
                                            tagList: post?.hashtags ?? [],
                                            imageList: post?.media ?? [],
                                            totalLike: post?.likeCount ?? 0,
                                            totalComments:
                                                post?.commentCount ?? 0,
                                            totalShare: post?.shareCount ?? 0,
                                            isLike: provider.likeList.contains(
                                              index,
                                            ),
                                            onTapLike:
                                                () => provider.toggleLikeUpdate(
                                                  index,
                                                ),
                                            index: index,
                                          ),
                                        );
                                      },
                                    );
                                  } else {
                                    return SizedBox.shrink();
                                  }
                                },
                              );
                            },
                          );
                        },
                      )
                      : DiscoverTabWidget(),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
