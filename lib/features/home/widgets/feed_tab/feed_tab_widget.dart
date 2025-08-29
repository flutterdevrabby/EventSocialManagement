import 'dart:developer';

import 'package:collegepark50_app/common_widgets/custom_cached_network_image.dart';
import 'package:collegepark50_app/common_widgets/gradiant_text_widget.dart';
import 'package:collegepark50_app/common_widgets/waiting_widget.dart';
import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/features/home/data/model/feed_all_comments_response_model.dart';
import 'package:collegepark50_app/features/home/widgets/feed_tab/feed_tab_comments_widget.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/loading_helper.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import '../../../../common_widgets/custom_alert_box.dart';
import '../../../../common_widgets/custom_read_more_widget.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/toast.dart';
import '../../../../networks/api_acess.dart';
import '../../../../provider/theme_provider.dart';
import '../../../profile/widgets/custom_pop_up_widget.dart';
import '../../data/model/feed_all_like_response_mode.dart';
import 'feed_video_widget.dart';

class FeedCardWidget extends StatefulWidget {
  final String userPhoto;
  final String userName;
  final String time;
  final String content;
  final List<String> tagList;
  final List<String> mediaList;
  final int totalLike;
  final int totalComments;
  final int totalShare;
  final int index;
  //final VoidCallback onTapLike;
  final bool isLike;
  final int id;
  final bool isMyPost;
  final bool isDarkMode;

  const FeedCardWidget({
    super.key,
    required this.userPhoto,
    required this.userName,
    required this.time,
    required this.content,
    required this.tagList,
    required this.mediaList,
    required this.totalLike,
    required this.totalComments,
    required this.totalShare,
    required this.index,
    //    required this.onTapLike,
    required this.isLike,
    required this.id,
    required this.isMyPost,
    required this.isDarkMode,
  });

  @override
  State<FeedCardWidget> createState() => _FeedCardWidgetState();
}

class _FeedCardWidgetState extends State<FeedCardWidget> {
  late bool isLiked;
  late int likeCount;
  late int commentCount;

  @override
  void initState() {
    super.initState();
    isLiked = widget.isLike;
    likeCount = widget.totalLike;
    commentCount = widget.totalComments;

    // All User Like API Call here
    //feedAllLikeRxObj.feedAllLikeRx(id: widget.id);
  }

  void _handleLike() {
    setState(() {
      isLiked = !isLiked;
      likeCount += isLiked ? 1 : -1;
    });
    feedLikeUnlikeRxObj.feedLikeUnlikeRx(id: widget.id).then((success) async {
      if (success) {
        /// refresh both feeds
        userAllPostRxObj.userPostRx();
      } else {
        // rollback UI if API fails
        setState(() {
          isLiked = !isLiked;
          likeCount += isLiked ? 1 : -1;
        });
      }
    });
  }

  bool showAll = false;

  @override
  Widget build(BuildContext context) {
    /*  int totalImages = widget.mediaList.length;
    int visibleCount =
        _showAllImages ? totalImages : (totalImages >= 2 ? 2 : totalImages);
    int remaining = totalImages - 2; */

     int mediaCount = widget.mediaList.length;
  int displayCount = mediaCount > 5 ? 5 : mediaCount;

    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return Container(
          width: double.infinity,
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
              // User row
              Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(99.r),
                    child: CustomCachedNetworkImage(
                      imageUrl: widget.userPhoto,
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
                          style: TextFontStyle.textStyle16c212B36Poppinsw600
                              .copyWith(
                                color:
                                    provider.isDarkMode
                                        ? Colors.white
                                        : Color(0xFF212B36),
                              ),
                        ),
                        Text(
                          widget.time,
                          style: TextFontStyle.textStyle16c212B36Poppinsw600
                              .copyWith(
                                color:
                                    provider.isDarkMode
                                        ? Color(0xFFA7B0B9)
                                        : Color(0xFF919EAB),

                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                              ),
                        ),
                      ],
                    ),
                  ),

                  widget.isMyPost
                      ? CustomPopUpWidget(
                        isDarkMode: provider.isDarkMode,
                        items: ["Edit", "Delete"],
                        onSelected: (value) {
                          if (value == "Edit") {
                            log("content : ${widget.content}");
                            NavigationService.navigateToWithArgs(
                              Routes.createPostScreen,
                              {
                                "bottomId": 0,
                                "isTitle": true,
                                "content": widget.content,
                                "mediaList": widget.mediaList,
                              },
                            );
                          } else {
                            showCustomAlertBox(
                              context: context,
                              title: "Delete Post",
                              message:
                                  "Are you sure you want to delete this post?",
                              buttonText: "Delete",
                              onPressed: () {
                                deletePostRxObj
                                    .deletePostRx(postId: widget.id)
                                    .waitingForFuture()
                                    .then((success) {
                                      if (success) {
                                        NavigationService.goBack;
                                        userAllPostRxObj.userPostRx();
                                        ToastUtil.showShortToast(
                                          title: "Success",
                                          message: "Post deleted successfully",
                                        );
                                      } else {
                                        ToastUtil.showShortToast(
                                          title: "Error",
                                          message: "Failed to delete post",
                                        );
                                      }
                                    });
                              },
                            );
                          }
                        },
                      )
                      : SizedBox.shrink(),
                ],
              ),

              UIHelper.verticalSpace(12.h),

              // Content
              ReadMoreTextWidget(
                isDarkMode: provider.isDarkMode,
                text: widget.content,
              ),

              UIHelper.verticalSpace(8.h),

              // Tags
              Wrap(
                spacing: 2.w,
                runSpacing: 4.h,
                children:
                    widget.tagList
                        .map(
                          (tag) => GradiantTextWidget(
                            text: tag,
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 12.sp,
                              fontFamily: 'Poppins',
                            ),
                          ),
                        )
                        .toList(),
              ),

              UIHelper.verticalSpace(16.h),

              GridView.builder(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                itemCount: widget.mediaList.length,
                physics: NeverScrollableScrollPhysics(),

                gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 180.w,
                  mainAxisExtent: 100.h,
                  crossAxisSpacing: 10.w,
                  mainAxisSpacing: 10.h,
                ),
                itemBuilder: (_, index) {
                  var mediaIndex = widget.mediaList[index];

                  final lower = mediaIndex.toLowerCase();

                  if (lower.endsWith(".jpg") ||
                      lower.endsWith(".jpeg") ||
                      lower.endsWith(".png") ||
                      lower.endsWith(".gif") ||
                      lower.endsWith(".webp")) {
                    return GestureDetector(
                      onTap: () {
                        Map<String, dynamic> data = {
                          "imageList": widget.mediaList,
                          "initialIndex": index,
                        };
                        NavigationService.navigateToWithArgs(
                          Routes.fullScreenGallery,
                          data,
                        );
                      },
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8.r),
                        child: CustomCachedNetworkImage(
                          imageUrl: mediaIndex,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    );
                  } else {
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(8.r),
                      child: FeedVideoPlayerWidget(videoPath: mediaIndex),
                    );
                  }
                },
              ),

              /*  // Image Section (Updated)
              if (totalImages == 1)
                ClipRRect(
                  borderRadius: BorderRadius.circular(8.r),
                  child: CustomCachedNetworkImage(
                    imageUrl: widget.imageList[0],
                    width: double.infinity,
                    height: 180.h,
                    fit: BoxFit.cover,
                  ),
                )
              else if (totalImages >= 2)
                GridView.builder(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: visibleCount,
                  gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 180.w,
                    mainAxisExtent: 100.h,
                    crossAxisSpacing: 10.w,
                    mainAxisSpacing: 10.h,
                  ),
                  itemBuilder: (_, index) {
                    bool isLastHiddenImage =
                        !_showAllImages && index == 1 && totalImages > 2;

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _showAllImages = !_showAllImages;
                        });
                      },
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8.r),
                            child: InkWell(
                              onTap: () {
                                Map<String, dynamic> data = {
                                  "imageList": widget.imageList,
                                  "initialIndex": index,
                                };
                                NavigationService.navigateToWithArgs(
                                  Routes.fullScreenGallery,
                                  data,
                                );
                              },
                              child: CustomCachedNetworkImage(
                                imageUrl: widget.imageList[index],
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          if (isLastHiddenImage)
                            Container(
                              padding: EdgeInsets.all(6.sp),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.black.withValues(alpha: 0.5),
                              ),
                              child: Text(
                                '+$remaining',
                                style: TextFontStyle
                                    .textStyle16c212B36Poppinsw600
                                    .copyWith(
                                      color:
                                          provider.isDarkMode
                                              ? AppColors.cFFFFFF
                                              : AppColors.cFFFFFF,
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                            ),
                        ],
                      ),
                    );
                  },
                ),
 */
              /*  UIHelper.verticalSpace(16.h),
              Divider(
                color:
                    provider.isDarkMode ? Color(0xFF474E57) : Color(0xFFDFE3E8),
                thickness: 1.w,
              ),
              UIHelper.verticalSpace(16.h), */
              UIHelper.verticalSpace(16.h),
              // Like, Comment, Share Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      // Indivial api call for all User like
                      feedAllLikeRxObj.feedAllLikeRx(id: widget.id);
                      log(widget.id.toString());
                      showModalBottomSheet(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(12.r),
                            topRight: Radius.circular(12.r),
                          ),
                        ),
                        isScrollControlled: true,
                        useSafeArea: true,
                        context: context,
                        builder: (_) {
                          return Container(
                            padding: EdgeInsetsDirectional.symmetric(
                              horizontal: 20.w,
                            ),

                            width: 1.sw,
                            height: 1.sh,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(12.r),
                                topRight: Radius.circular(12.r),
                              ),

                              color:
                                  widget.isDarkMode
                                      ? Colors.black
                                      : Colors.white,
                            ),
                            child: Column(
                              spacing: 10.h,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    BackButton(
                                      onPressed: () {
                                        NavigationService.goBack;
                                      },
                                      color:
                                          widget.isDarkMode
                                              ? Colors.white
                                              : Colors.black,
                                    ),

                                    Text(
                                      "People who reacted",
                                      style: TextFontStyle
                                          .textStyle12c000000Poppins400
                                          .copyWith(
                                            fontSize: 16.sp,
                                            color:
                                                provider.isDarkMode
                                                    ? Colors.white
                                                    : Color(0xFF000000),
                                          ),
                                    ),
                                  ],
                                ),

                                Text(
                                  likeCount == 0
                                      ? ''
                                      : "$likeCount Like${likeCount == 1 ? '' : 's'}",
                                  style: TextFontStyle
                                      .textStyle12c000000Poppins400
                                      .copyWith(
                                        fontSize: 16.sp,
                                        color:
                                            provider.isDarkMode
                                                ? Colors.white
                                                : Color(0xFF000000),
                                      ),
                                ),

                                //  All Like
                                StreamBuilder<FeedAllLikeResponseModel>(
                                  stream: feedAllLikeRxObj.feedAllLikeRxStream,
                                  builder: (context, snapshot) {
                                    if (snapshot.connectionState ==
                                        ConnectionState.waiting) {
                                      return WaitingWidget();
                                    } else if (!snapshot.hasData ||
                                        snapshot.data!.data!.isEmpty) {
                                      return Center(
                                        child: Text(
                                          "Likes not available",
                                          style: TextFontStyle
                                              .textStyle12c000000Poppins400
                                              .copyWith(
                                                fontSize: 16.sp,
                                                color:
                                                    provider.isDarkMode
                                                        ? Colors.white
                                                        : Color(0xFF000000),
                                              ),
                                        ),
                                      );
                                    } else if (snapshot.hasData) {
                                      return ListView.builder(
                                        padding: EdgeInsets.zero,
                                        shrinkWrap: true,
                                        physics: BouncingScrollPhysics(),
                                        itemCount: snapshot.data?.data?.length,
                                        itemBuilder: (_, index) {
                                          var data =
                                              snapshot.data?.data?[index];
                                          return Padding(
                                            padding: EdgeInsets.symmetric(
                                              vertical: 10.h,
                                            ),
                                            child: Row(
                                              spacing: 10.w,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                // Avatar
                                                ClipOval(
                                                  child:
                                                      CustomCachedNetworkImage(
                                                        height: 30.h,
                                                        width: 30.w,
                                                        imageUrl:
                                                            data?.avatar ?? '',
                                                      ),
                                                ),
                                                // Name
                                                Text(
                                                  data?.name ?? "",
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  maxLines: 1,

                                                  style: TextFontStyle
                                                      .textStyle12c000000Poppins400
                                                      .copyWith(
                                                        fontSize: 16.sp,
                                                        color:
                                                            provider.isDarkMode
                                                                ? Colors.white
                                                                : Color(
                                                                  0xFF000000,
                                                                ),
                                                      ),
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      );
                                    } else {
                                      return SizedBox.shrink();
                                    }
                                  },
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    },
                    child: Text(
                      likeCount == 0
                          ? ''
                          : "$likeCount Like${likeCount == 1 ? '' : 's'}",
                      style: TextFontStyle.textStyle12c000000Poppins400
                          .copyWith(
                            color:
                                provider.isDarkMode
                                    ? isLiked
                                        ? Colors.blue
                                        : Color(0xFFC4CDD5)
                                    : isLiked
                                    ? Colors.blue
                                    : Color(0xFF637381),
                          ),
                    ),
                  ),

                  ///
                  ///
                  ///
                  ///
                  ///
                  ///
                  ///
                  ///
                  ///
                  ///
                  ///
                  ///
                  ///
                  ///
                  ///
                  ///
                  ///

                  ///
                  /// Comments
                  InkWell(
                    onTap: () {
                      // Indivial api call for all User like
                      feedAllCommentsRxObj.feedAllCommentsRx(id: widget.id);

                      showModalBottomSheet(
                        isScrollControlled: true,
                        context: context,
                        useSafeArea: true,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(10.r),
                            topRight: Radius.circular(10.r),
                          ),
                        ),

                        builder: (_) {
                          return Container(
                            //   padding: EdgeInsets.symmetric(horizontal: 20.w),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(10.r),
                                topRight: Radius.circular(10.r),
                              ),
                              color:
                                  widget.isDarkMode
                                      ? Colors.black
                                      : Colors.white,
                            ),
                            child: Column(
                              spacing: 10.h,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    BackButton(
                                      onPressed: () {
                                        NavigationService.goBack;
                                      },
                                      color:
                                          widget.isDarkMode
                                              ? Colors.white
                                              : Colors.black,
                                    ),
                                    Text(
                                      "People who comments",
                                      style: TextFontStyle
                                          .textStyle12c000000Poppins400
                                          .copyWith(
                                            fontSize: 16.sp,
                                            color:
                                                provider.isDarkMode
                                                    ? Colors.white
                                                    : Color(0xFF000000),
                                          ),
                                    ),
                                  ],
                                ),

                                //  All Comments
                                StreamBuilder<FeedAllCommentsResponseModel>(
                                  stream:
                                      feedAllCommentsRxObj
                                          .feedAllCommentsRxStream,
                                  builder: (context, snapshot) {
                                    if (snapshot.connectionState ==
                                        ConnectionState.waiting) {
                                      return WaitingWidget();
                                    } else if (!snapshot.hasData ||
                                        snapshot.data!.data!.isEmpty) {
                                      return Center(
                                        child: Text(
                                          "Comments not available",
                                          style: TextFontStyle
                                              .textStyle12c000000Poppins400
                                              .copyWith(
                                                fontSize: 16.sp,
                                                color:
                                                    provider.isDarkMode
                                                        ? Colors.white
                                                        : Color(0xFF000000),
                                              ),
                                        ),
                                      );
                                    } else if (snapshot.hasData) {
                                      return ListView.builder(
                                        padding: EdgeInsets.zero,
                                        shrinkWrap: true,
                                        physics: BouncingScrollPhysics(),
                                        itemCount: snapshot.data?.data?.length,
                                        itemBuilder: (_, index) {
                                          return Padding(
                                            padding: EdgeInsets.symmetric(
                                              vertical: 10.h,
                                              horizontal: 10.w,
                                            ),
                                            child: FeedTabCommentsWidget(
                                              data: snapshot.data?.data?[index],
                                              isDarkMode: provider.isDarkMode,
                                            ),
                                          );
                                        },
                                      );
                                    } else {
                                      return SizedBox.shrink();
                                    }
                                  },
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    },

                    child: Text(
                      commentCount == 0
                          ? ''
                          : "$commentCount Comment${commentCount == 1 ? '' : 's'}",

                      style: TextFontStyle.textStyle12c000000Poppins400
                          .copyWith(
                            color:
                                provider.isDarkMode
                                    ? Color(0xFFC4CDD5)
                                    : Color(0xFF637381),
                          ),
                    ),
                  ),
                ],
              ),

              ////
              ///
              ///
              ///
              ///
              ///
              UIHelper.verticalSpace(10.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: _handleLike,
                    child: Row(
                      children: [
                        // LIke Icon
                        SvgPicture.asset(
                          Assets.icons.like,
                          width: 20.w,
                          height: 20.h,
                          colorFilter: ColorFilter.mode(
                            isLiked ? Colors.blue : Color(0xFFC4CDD5),
                            BlendMode.srcIn,
                          ),
                        ),
                        UIHelper.horizontalSpace(5.w),

                        Text(
                          "Like",
                          style: TextFontStyle.textStyle12c000000Poppins400
                              .copyWith(
                                color:
                                    provider.isDarkMode
                                        ? isLiked
                                            ? Colors.blue
                                            : Color(0xFFC4CDD5)
                                        : isLiked
                                        ? Colors.blue
                                        : Color(0xFF637381),
                              ),
                        ),
                      ],
                    ),
                  ),

                  Row(
                    children: [
                      SvgPicture.asset(
                        Assets.icons.comment,
                        width: 20.w,
                        height: 20.h,
                      ),
                      UIHelper.horizontalSpace(5.w),

                      Text(
                        "Comment",
                        style: TextFontStyle.textStyle12c000000Poppins400
                            .copyWith(
                              color:
                                  provider.isDarkMode
                                      ? Color(0xFFC4CDD5)
                                      : Color(0xFF637381),
                            ),
                      ),
                    ],
                  ),

                  Row(
                    children: [
                      SvgPicture.asset(
                        Assets.icons.send,
                        width: 20.w,
                        height: 20.h,
                      ),
                      UIHelper.horizontalSpace(5.w),
                      Text(
                        "Share",
                        style: TextFontStyle.textStyle12c000000Poppins400
                            .copyWith(
                              color:
                                  provider.isDarkMode
                                      ? Color(0xFFC4CDD5)
                                      : Color(0xFF637381),
                            ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
