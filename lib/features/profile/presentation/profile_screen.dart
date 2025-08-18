import 'package:collegepark50_app/common_widgets/custom_appbar.dart';
import 'package:collegepark50_app/common_widgets/gradiant_text_widget.dart';
import 'package:collegepark50_app/common_widgets/waiting_widget.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../constants/app_constants.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/assets.gen.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/di.dart';
import '../../../networks/api_acess.dart';
import '../../../provider/profile_post_provider.dart';
import '../../../provider/theme_provider.dart';
import '../data/model/user_response_model.dart';
import '../widgets/followers_tab_widget.dart';
import '../widgets/following_tab_widget.dart';
import '../widgets/friends_tab_widget.dart';
import '../widgets/gallery_tab_widget.dart'; // Add this if you have a separate widget for Gallery
import '../widgets/post_tab_widget.dart';
import '../widgets/profile_card_widget.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final List<String> _tabList = [
    "Post",
    "Friends",
    "Followers",
    "Following",
    "Gallery",
  ];

  int selectedTabIndex = 0;

  List<bool> isFollowingList = List.generate(10, (index) => false);

  void _handleToggleFollow(int index) {
    setState(() {
      isFollowingList[index] = !isFollowingList[index];
    });
  }

  @override
  void initState() {
    authUserPostRxObj.userPostRx();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          appBar: CustomAppBar(
            isDarkMode: provider.isDarkMode,
            centerTitle: false,
            automaticallyImplyLeading: false,
            title: GradiantTextWidget(
              text: "Profile",
              style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
                fontSize: 22.sp,
              ),
            ),
          ),
          body: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                ProfileCardWidget(
                  profileAvatar: Assets.images.avatar.path,
                  //   name: 'Evaneo',
                  name:
                      "${appData.read(kKeyFirstName)} ${appData.read(kKeyLastName)}",
                  //  email: 'info@evaneo.com',
                  email: "${appData.read(kKeyEmail)}",
                  location: 'United Kingdom',
                ),
                UIHelper.verticalSpace(24.h),

                // Tab bar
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
                                  ? GradiantTextWidget(
                                    text: _tabList[index],
                                    style: TextFontStyle
                                        .textStyle16c212B36Poppinsw600
                                        .copyWith(fontSize: 14.sp),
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

                // Tab content
                if (selectedTabIndex == 0)
                  Consumer<ProfilePostProvider>(
                    builder: (context, profilePostProvider, child) {
                      return StreamBuilder<UserResponseModel>(
                        stream: authUserPostRxObj.userPostRxStream,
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
                                            provider.isDarkMode
                                                ? Color(0xFFA7B0B9)
                                                : Color(0xFF919EAB),
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w400,
                                      ),
                                ),
                              ),
                            );
                          } else if (snapshot.hasData) {
                            UserResponseModel? postModel =
                                snapshot.data;
                            return ListView.builder(
                              itemCount: postModel?.data?.posts?.length,
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemBuilder: (_, index) {
                                final post = postModel?.data?.posts?[index];
                                return Padding(
                                  padding: EdgeInsets.symmetric(vertical: 10.h),
                                  child: PostTabWidget(
                                    id: post?.id ?? 0,
                                    userPhoto: post?.user?.avatar ?? '',
                                    userName: post?.user?.name ?? '',
                                    time: post?.createdAt ?? '',
                                    content: post?.content ?? '',
                                    tagList: post?.hashtags ?? [],
                                    imageList: post?.media ?? [],
                                    totalLike: post?.likeCount ?? 0,
                                    totalComments: post?.commentCount ?? 0,
                                    totalShare: post?.shareCount ?? 0,
                                    isLike: profilePostProvider.likeList.contains(index),
                                    onTapLike:
                                        () => profilePostProvider.toggleLikeUpdate(index),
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
                  )
                else if (selectedTabIndex == 1)
                  Container(
                    width: 1.sw,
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
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '512 Friends',
                          style: TextFontStyle.textStyle11c0C0C26Poppins500
                              .copyWith(
                                color:
                                    provider.isDarkMode
                                        ? Colors.white
                                        : const Color(0xFF161C24),
                                fontSize: 16.sp,
                              ),
                        ),
                        ListView.builder(
                          itemCount: 10,
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemBuilder: (_, index) {
                            return Padding(
                              padding: EdgeInsets.symmetric(vertical: 10.h),
                              child: FriendsTabWidget(
                                name: 'Ralph Edwards',
                                desination: 'DJ artist',
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  )
                else if (selectedTabIndex == 2)
                  Container(
                    width: 1.sw,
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
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '512 Followers',
                          style: TextFontStyle.textStyle11c0C0C26Poppins500
                              .copyWith(
                                color:
                                    provider.isDarkMode
                                        ? Colors.white
                                        : const Color(0xFF161C24),
                                fontSize: 16.sp,
                              ),
                        ),
                        ListView.builder(
                          itemCount: 10,
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemBuilder: (_, index) {
                            return Padding(
                              padding: EdgeInsets.symmetric(vertical: 10.h),
                              child: FollowersTabWidget(
                                name: 'Ralph Edwards',
                                desination: 'DJ artist',
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  )
                else if (selectedTabIndex == 3)
                  Container(
                    width: 1.sw,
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
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '512 Following',
                          style: TextFontStyle.textStyle11c0C0C26Poppins500
                              .copyWith(
                                color:
                                    provider.isDarkMode
                                        ? Colors.white
                                        : const Color(0xFF161C24),
                                fontSize: 16.sp,
                              ),
                        ),
                        ListView.builder(
                          itemCount: 10,
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemBuilder: (_, index) {
                            return Padding(
                              padding: EdgeInsets.symmetric(vertical: 10.h),
                              child: FollowingTabWidget(
                                isFollowing: isFollowingList[index],
                                onToggleFollow: _handleToggleFollow,
                                index: index,
                                name: 'Ralph Edwards',
                                desination: 'DJ artist',
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  )
                else
                  GalleryTabWidget(),
              ],
            ),
          ),
        );
      },
    );
  }
}
