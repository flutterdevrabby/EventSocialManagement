import 'package:collegepark50_app/common_widgets/custom_cached_network_image.dart';
import 'package:collegepark50_app/common_widgets/gradiant_text_widget.dart';
import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/loading_helper.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../provider/theme_provider.dart';
import '../../../common_widgets/custom_alert_box.dart';
import '../../../common_widgets/custom_read_more_widget.dart';
import '../../../helpers/toast.dart';
import '../../../networks/api_acess.dart';
import '../../home/widgets/feed_tab/feed_video_widget.dart';
import 'custom_pop_up_widget.dart';

class PostTabWidget extends StatefulWidget {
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
  final VoidCallback onTapLike;
  final bool isLike;
  final int id;

  const PostTabWidget({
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
    required this.onTapLike,
    required this.isLike,
    required this.id,
  });

  @override
  State<PostTabWidget> createState() => _PostTabWidgetState();
}

class _PostTabWidgetState extends State<PostTabWidget> {
 // bool _showAllImages = false;

  @override
  Widget build(BuildContext context) {
  /*   int totalImages = widget.mediaList.length;
    int visibleCount =
        _showAllImages ? totalImages : (totalImages >= 2 ? 2 : totalImages);
    int remaining = totalImages - 2; */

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

                  CustomPopUpWidget(
                    isDarkMode: provider.isDarkMode,
                    items: ["Edit", "Delete"],
                    onSelected: (value) {
                      if (value == "Edit") {
                        NavigationService.navigateToWithArgs(
                          Routes.createPostScreen,
                          {"bottomId": 0, "isTitle": true},
                        );
                      } else {
                        showCustomAlertBox(
                          context: context,
                          title: "Delete Post",
                          message: "Are you sure you want to delete this post?",
                          buttonText: "Delete",
                          onPressed: () {
                            deletePostRxObj
                                .deletePostRx(postId: widget.id)
                                .waitingForFuture()
                                .then((success) {
                                  if (success) {
                                    authUserPostRxObj.userPostRx();
                                    ToastUtil.showShortToast(
                                      title: "Success",
                                      message: "Post deleted successfully",
                                    );
                                    NavigationService.goBack;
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
                  ),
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

              /*   // Image Section (Updated)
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
                ), */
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

              UIHelper.verticalSpace(16.h),
              Divider(
                color:
                    provider.isDarkMode ? Color(0xFF474E57) : Color(0xFFDFE3E8),
                thickness: 1.w,
              ),
              UIHelper.verticalSpace(16.h),

              // Like, Comment, Share Row
              FittedBox(
                child: Row(
                  children: [
                    InkWell(
                      onTap: widget.onTapLike,
                      child: Row(
                        children: [
                          SvgPicture.asset(
                            Assets.icons.like,
                            width: 20.w,
                            height: 20.h,
                            colorFilter: ColorFilter.mode(
                              widget.isLike ? Colors.blue : Color(0xFFC4CDD5),
                              BlendMode.srcIn,
                            ),
                          ),
                          UIHelper.horizontalSpace(5.w),

                          Text(
                            "${widget.totalLike} Likes",
                            style: TextFontStyle.textStyle12c000000Poppins400
                                .copyWith(
                                  color:
                                      provider.isDarkMode
                                          ? widget.isLike
                                              ? Colors.blue
                                              : Color(0xFFC4CDD5)
                                          : widget.isLike
                                          ? Colors.blue
                                          : Color(0xFF637381),
                                ),
                          ),
                        ],
                      ),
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

                        Text(
                          "${widget.totalComments} Comment",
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
                        Text(
                          "${widget.totalShare} Share",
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
              ),
            ],
          ),
        );
      },
    );
  }
}
