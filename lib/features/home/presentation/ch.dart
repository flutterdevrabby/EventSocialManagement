/* import 'package:animated_read_more_text/animated_read_more_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:puppy_app/common_widget/custom_network_image.dart';
import 'package:puppy_app/constants/text_font_style.dart';
import 'package:puppy_app/features/community/model/post_response.dart';
import 'package:puppy_app/gen/assets.gen.dart';
import 'package:puppy_app/gen/colors.gen.dart';
import 'package:puppy_app/helpers/all_routes.dart';
import 'package:puppy_app/helpers/loading_helper.dart';
import 'package:puppy_app/helpers/ui_helpers.dart';
import 'package:puppy_app/networks/api_access.dart';

import '../../../../helpers/navigation_service.dart';
import 'custom_like_and_comments_widget.dart';
import 'custom_posted_info_widget.dart';

class CustomPostWidget extends StatefulWidget {
  const CustomPostWidget({super.key, required this.data});

  final Datum? data;

  @override
  State<CustomPostWidget> createState() => _CustomPostWidgetState();
}

class _CustomPostWidgetState extends State<CustomPostWidget> {
  late bool isLiked;
  late int likeCount;
  late int commentCount;

  @override
  void initState() {
    super.initState();
    isLiked = widget.data?.isLike ?? false;
    likeCount = widget.data?.like ?? 0;
    commentCount = widget.data?.comment ?? 0;
  }

  void _handleLike() {
    setState(() {
      isLiked = !isLiked;
      likeCount += isLiked ? 1 : -1;
    });

    likePostRx.likePost(postId: widget.data!.id!).then((success) async {
      if (success) {
        /// refresh both feeds
        await getPostRx.getPost();
        await getMyPostRx.getMyPost();
      } else {
        // rollback UI if API fails
        setState(() {
          isLiked = !isLiked;
          likeCount += isLiked ? 1 : -1;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final data = widget.data;

    return Padding(
      padding: EdgeInsets.only(bottom: 20.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12.h,
        children: [
          /// --- Header (User + Time) ---
          CustomPostedInfoWidget(
            url: data?.user?.avatar ?? "",
            titile: data?.user?.name ?? "",
            time: data?.createdAt ?? "N/A",
          ),

          /// --- Content (Read More) ---
          AnimatedReadMoreText(
            data?.message ?? "",
            maxLines: 3,
            animationCurve: Curves.easeInOut,
            animationDuration: const Duration(milliseconds: 500),
            readMoreText: 'Show more',
            readLessText: 'Show less',
            textStyle: TextFontStyle.headline14w400C242424Poppins.copyWith(
              color: AppColors.c000000,
            ),
            buttonTextStyle: TextFontStyle.headline14w600C6C6C6CPoppins
                .copyWith(color: AppColors.c000000),
          ),

          /// --- Images ---
          if (data!.images!.isNotEmpty)
            GridView.builder(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: data.images!.length > 6 ? 6 : data.images!.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount:
                    data.images!.length < 2
                        ? 1
                        : data.images!.length < 3
                        ? 2
                        : 3,
                crossAxisSpacing: 10.w,
                mainAxisSpacing: 10.h,
                childAspectRatio: 1,
              ),
              itemBuilder: (context, index) {
                final imageUrl = data.images![index];
                final remainingCount = data.images!.length - 6;

                return Stack(
                  children: [
                    GestureDetector(
                      onTap: () {
                        NavigationService.navigateToWithArgs(
                          Routes.postDetailsScreen,
                          {"data": data},
                        );
                      },
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(6.r),
                        child: CustomNetworkImage(
                          height: 340.h,
                          width: double.maxFinite,
                          urls: imageUrl,
                        ),
                      ),
                    ),

                    if (index == 5 && remainingCount > 0)
                      GestureDetector(
                        onTap: () {
                          NavigationService.navigateToWithArgs(
                            Routes.postDetailsScreen,
                            {"data": data},
                          );
                        },
                        child: Container(
                          padding: EdgeInsets.all(16.w),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.5),
                            borderRadius: BorderRadius.circular(6.r),
                          ),
                          child: Text(
                            'View +$remainingCount more',
                            textAlign: TextAlign.center,
                            style: TextFontStyle.headline14w400CFFFFFFPoppins,
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),

          /// --- Like + Comment Count Row ---
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "$likeCount Like${likeCount <= 1 ? '' : "s"}",
                style: TextFontStyle.headline12w400C242424Poppins.copyWith(
                  color: AppColors.c242424,
                ),
              ),
              Text(
                "$commentCount Comment${commentCount <= 1 ? "" : "s"}",
                style: TextFontStyle.headline12w400C242424Poppins.copyWith(
                  color: AppColors.c242424,
                ),
              ),
            ],
          ),

          /// --- Like + Comment Buttons Row ---
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomLikeAndCommentsWidget(
                like: isLiked ? 'Liked' : 'Like',
                iconColor: isLiked ? AppColors.cFF0A58 : AppColors.c242424,
                onTap: _handleLike,
                icon: Assets.icons.like,
              ),
              UIHelper.horizontalSpace(46.w),
              CustomLikeAndCommentsWidget(
                like: 'Comments',
                onTap: () {
                  getCommentRx
                      .getComment(postId: data.id!)
                      .waitingForSucess()
                      .then((success) {
                        if (success) {
                          NavigationService.navigateToWithArgs(
                            Routes.commentScreen,
                            {"postId": data.id},
                          );
                        }
                      });
                },
                icon: Assets.icons.comments,
              ),
            ],
          ),

          const Divider(),
        ],
      ),
    );
  }
} */