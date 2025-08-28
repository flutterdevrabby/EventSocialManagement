import 'package:collegepark50_app/features/home/data/model/feed_all_comments_response_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../common_widgets/custom_cached_network_image.dart';
import '../../../constants/text_font_style.dart';

class FeedTabCommentsWidget extends StatelessWidget {
  final Datum? data;
  final bool isDarkMode;
  const FeedTabCommentsWidget({
    super.key,
    required this.data,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 10.w,
      children: [
        // Avatar
        ClipOval(
          child: CustomCachedNetworkImage(
            height: 40.h,
            width: 40.w,
            imageUrl: data?.user?.avatar ?? "",
          ),
        ),

        Column(
          children: [
            // Name and Comments
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10.r),
                color:
                    isDarkMode
                        ? Colors.grey.shade900
                        : Colors.black.withValues(alpha: 0.1),
              ),

              child: Column(
                mainAxisSize: MainAxisSize.min,
                spacing: 5.h,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data?.user?.name ?? "",
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: TextFontStyle.textStyle12c000000Poppins400.copyWith(
                      fontSize: 16.sp,
                      color: isDarkMode ? Colors.white : Color(0xFF000000),
                    ),
                  ),

                  Text(
                    data?.comment ?? "",
                    style: TextFontStyle.textStyle12c000000Poppins400.copyWith(
                      fontSize: 16.sp,
                      color: isDarkMode ? Colors.white : Color(0xFF000000),
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(data?.createdAt ?? ""),
                  SizedBox(width: 20.w),
                  Text("Like"),
                  SizedBox(width: 20.w),
                  Text("Reply"),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/* class FeedTabCommentsWidget extends StatelessWidget {
  final Datum? data;
  final bool isDarkMode;
  const FeedTabCommentsWidget({
    super.key,
    required this.data,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Avatar
        ClipOval(
          child: CustomCachedNetworkImage(
            height: 30.h,
            width: 30.w,
            imageUrl: data?.user?.avatar ?? "",
          ),
        ),
        SizedBox(width: 10.w),
        // Comment container
        Expanded(
          child: Column(mainAxisSize: MainAxisSize.min, 
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: BoxDecoration(
                  color:
                      isDarkMode
                          ? Colors.grey.shade900
                          : Colors.black.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data?.user?.name ?? "",
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      style: TextFontStyle.textStyle12c000000Poppins400
                          .copyWith(
                            fontSize: 16.sp,
                            color:
                                isDarkMode ? Colors.white : Color(0xFF000000),
                          ),
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      data?.comment ?? "",
                      style: TextFontStyle.textStyle12c000000Poppins400
                          .copyWith(
                            fontSize: 16.sp,
                            color:
                                isDarkMode ? Colors.white : Color(0xFF000000),
                          ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Row(
                  children: [
                    Text(data?.createdAt ?? ""),
                    SizedBox(width: 20.w),
                    Text("Like"),
                    SizedBox(width: 20.w),
                    Text("Reply"),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
 */
