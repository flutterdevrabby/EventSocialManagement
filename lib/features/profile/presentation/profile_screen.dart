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
import '../data/model/followers_response_model.dart';
import '../data/model/following_response_model.dart';
import '../data/model/friends_response_model.dart';
import '../data/model/gallery_response_model.dart';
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

  @override
  void initState() {
    super.initState();

    // Post Api Call
    authUserPostRxObj.userPostRx();

    /*   // Friends APi Call
    friendsRxObj.friendsRx();

    // Followers  APi Call
    followersRxObj.followersRx();

    // Following  APi Call
    followingRxObj.followingRx();

    // Gallery APi Call
    galleryRxObj.galleryRx(); */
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

                          
                            selectedTabIndex == 0
                             // Post Api Call
                                ? authUserPostRxObj.userPostRx()
                                : selectedTabIndex == 1
                                ?
                                // Friends APi Call
                                friendsRxObj.friendsRx()
                                : selectedTabIndex == 2
                                ?
                                // Followers  APi Call
                                followersRxObj.followersRx()
                                : selectedTabIndex == 3
                                ?
                                // Following  APi Call
                                followingRxObj.followingRx()
                                :
                                // Gallery APi Call
                               galleryRxObj.galleryRx();

                               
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
                            UserResponseModel? postModel = snapshot.data;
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
                                    isLike: profilePostProvider.likeList
                                        .contains(index),
                                    onTapLike:
                                        () => profilePostProvider
                                            .toggleLikeUpdate(index),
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
                // Friends Tab
                else if (selectedTabIndex == 1)
                  StreamBuilder<FriendsResponseModel>(
                    stream: friendsRxObj.friendsRxStream,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return SizedBox(height: 0.3.sh, child: WaitingWidget());
                      } else if (!snapshot.hasData ||
                          snapshot.data!.data!.friends!.isEmpty) {
                        return SizedBox(
                          height: 0.3.sh,
                          child: Center(
                            child: Text(
                              "You haven't no Friends",
                              style: TextFontStyle.textStyle16c212B36Poppinsw600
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
                        FriendsResponseModel? friendsModel = snapshot.data;
                        return Container(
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
                                friendsModel?.data?.count == 1
                                    ? '${friendsModel?.data?.count} Friend'
                                    : '${friendsModel?.data?.count} Friends',
                                style: TextFontStyle
                                    .textStyle11c0C0C26Poppins500
                                    .copyWith(
                                      color:
                                          provider.isDarkMode
                                              ? Colors.white
                                              : const Color(0xFF161C24),
                                      fontSize: 16.sp,
                                    ),
                              ),
                              ListView.builder(
                                itemCount: friendsModel?.data?.friends?.length,
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                itemBuilder: (_, index) {
                                  var data =
                                      friendsModel?.data?.friends?[index];
                                  return Padding(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 10.h,
                                    ),
                                    child: FriendsTabWidget(
                                      name: data?.name ?? "",
                                      avatar: data?.avatar ?? "",
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        );
                      } else {
                        return SizedBox.shrink();
                      }
                    },
                  )
                else if (selectedTabIndex == 2)
                  StreamBuilder<FollowersResponseModel>(
                    stream: followersRxObj.followersRxStream,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return SizedBox(height: 0.3.sh, child: WaitingWidget());
                      } else if (!snapshot.hasData ||
                          snapshot.data!.data!.followers!.isEmpty) {
                        return SizedBox(
                          height: 0.3.sh,
                          child: Center(
                            child: Text(
                              "You haven't no Followers",
                              style: TextFontStyle.textStyle16c212B36Poppinsw600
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
                        FollowersResponseModel? followersModel = snapshot.data;

                        return Container(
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
                                followersModel?.data?.count == 1
                                    ? '${followersModel?.data?.count} Follower'
                                    : '${followersModel?.data?.count} Followers',
                                style: TextFontStyle
                                    .textStyle11c0C0C26Poppins500
                                    .copyWith(
                                      color:
                                          provider.isDarkMode
                                              ? Colors.white
                                              : const Color(0xFF161C24),
                                      fontSize: 16.sp,
                                    ),
                              ),
                              ListView.builder(
                                itemCount:
                                    followersModel?.data?.followers?.length,
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                itemBuilder: (_, index) {
                                  var data =
                                      followersModel?.data?.followers?[index];
                                  return Padding(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 10.h,
                                    ),
                                    child: FollowersTabWidget(
                                      name: data?.name ?? "",
                                      avatar: data?.avatar ?? "",
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        );
                      } else {
                        return SizedBox.shrink();
                      }
                    },
                  )
                else if (selectedTabIndex == 3)
                  StreamBuilder<FollowingResponseModel>(
                    stream: followingRxObj.followingRxStream,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return SizedBox(height: 0.3.sh, child: WaitingWidget());
                      } else if (!snapshot.hasData ||
                          snapshot.data!.data!.followings!.isEmpty) {
                        return SizedBox(
                          height: 0.3.sh,
                          child: Center(
                            child: Text(
                              "You haven't no Following",
                              style: TextFontStyle.textStyle16c212B36Poppinsw600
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
                        FollowingResponseModel? followingModel = snapshot.data;

                        return Container(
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
                                followingModel?.data?.count == 1
                                    ? '${followingModel?.data?.count} Following'
                                    : '${followingModel?.data?.count} Followings',

                                style: TextFontStyle
                                    .textStyle11c0C0C26Poppins500
                                    .copyWith(
                                      color:
                                          provider.isDarkMode
                                              ? Colors.white
                                              : const Color(0xFF161C24),
                                      fontSize: 16.sp,
                                    ),
                              ),
                              ListView.builder(
                                itemCount:
                                    followingModel?.data?.followings?.length,
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                itemBuilder: (_, index) {
                                  var data =
                                      followingModel?.data?.followings?[index];
                                  return Padding(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 10.h,
                                    ),
                                    child: FollowingTabWidget(
                                      name: data?.name ?? "",
                                      avatar: data?.avatar ?? "",
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        );
                      } else {
                        return SizedBox.shrink();
                      }
                    },
                  )
                else
                  StreamBuilder<GalleryResponseModel>(
                    stream: galleryRxObj.galleryRxStream,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return SizedBox(height: 0.3.sh, child: WaitingWidget());
                      } else if (!snapshot.hasData ||
                          snapshot.data!.data!.images!.isEmpty) {
                        return SizedBox(
                          height: 0.3.sh,
                          child: Center(
                            child: Text(
                              "You haven't no Photos",
                              style: TextFontStyle.textStyle16c212B36Poppinsw600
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
                        GalleryResponseModel? galleryModel = snapshot.data;
                        return GalleryTabWidget(
                          images: galleryModel?.data?.images,
                          isDarkMode: provider.isDarkMode,
                        );
                      } else {
                        return SizedBox.shrink();
                      }
                    },
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
