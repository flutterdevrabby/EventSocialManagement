import 'package:collegepark50_app/common_widgets/custom_image_widget.dart';
import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/provider/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:text_gradiate/text_gradiate.dart';

import '../../../gen/colors.gen.dart';

class FollowingTabWidget extends StatefulWidget {
  final String name;
  final String desination;
  final int index;
  final bool isFollowing;
  final ValueChanged<int> onToggleFollow;

  const FollowingTabWidget({
    super.key,
    required this.name,
    required this.desination,
    required this.index,
    required this.isFollowing,
    required this.onToggleFollow,
  });

  @override
  State<FollowingTabWidget> createState() => _FollowingTabWidgetState();
}

class _FollowingTabWidgetState extends State<FollowingTabWidget> {
  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return Container(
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
          width: 1.sw,
          padding: EdgeInsets.all(16.sp),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image
              Row(
                spacing: 10.w,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CustomImageWidget(
                    image: Assets.images.avatar.path,
                    width: 40.w,
                    height: 40.h,
                  ),

                  // Name || Desination
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 4.h,
                      children: [
                        Text(
                          widget.name,
                          style: TextFontStyle.textStyle16c0C0C26Poppins600
                              .copyWith(
                                color:
                                    provider.isDarkMode
                                        ? Colors.white
                                        : const Color(0xFF161C24),
                                fontSize: 14.sp,
                              ),
                        ),
                        Text(
                          widget.desination,
                          style: TextFontStyle.textStyle11c94969Poppins400
                              .copyWith(
                                color:
                                    provider.isDarkMode
                                        ? const Color(0xFFA7B0B9)
                                        : const Color(0xFF161C24),
                                fontSize: 14.sp,
                              ),
                        ),
                      ],
                    ),
                  ),

                  GestureDetector(
                    onTap: () => widget.onToggleFollow(widget.index),
                    child: TextGradiate(
                      text: Text(
                        widget.isFollowing ? 'Unfollow' : 'Follow',
                        style: TextFontStyle.textStyle16c212B36Poppinsw600
                            .copyWith(
                              fontSize: 14.sp,
                              decoration: TextDecoration.underline,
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
                    ),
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
