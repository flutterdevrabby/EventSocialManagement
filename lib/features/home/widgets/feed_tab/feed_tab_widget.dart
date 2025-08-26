import 'dart:developer';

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

import '../../../../common_widgets/custom_alert_box.dart';
import '../../../../common_widgets/custom_read_more_widget.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/toast.dart';
import '../../../../networks/api_acess.dart';
import '../../../../provider/theme_provider.dart';
import '../../../profile/widgets/custom_pop_up_widget.dart';

class FeedCardWidget extends StatefulWidget {
  final String userPhoto;
  final String userName;
  final String time;
  final String content;
  final List<String> tagList;
  final List<String> imageList;
  final int totalLike;
  final int totalComments;
  final int totalShare;
  final int index;
  final VoidCallback onTapLike;
  final bool isLike;
  final int id;
  final bool isMyPost;

  const FeedCardWidget({
    super.key,
    required this.userPhoto,
    required this.userName,
    required this.time,
    required this.content,
    required this.tagList,
    required this.imageList,
    required this.totalLike,
    required this.totalComments,
    required this.totalShare,
    required this.index,
    required this.onTapLike,
    required this.isLike,
    required this.id,
    required this.isMyPost,
  });

  @override
  State<FeedCardWidget> createState() => _FeedCardWidgetState();
}

class _FeedCardWidgetState extends State<FeedCardWidget> {
  bool _showAllImages = false;

  @override
  Widget build(BuildContext context) {
    int totalImages = widget.imageList.length;
    int visibleCount =
        _showAllImages ? totalImages : (totalImages >= 2 ? 2 : totalImages);
    int remaining = totalImages - 2;

    log(widget.content.toString());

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
                                "mediaList": widget.imageList,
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

              // Image Section (Updated)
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
