import 'package:collegepark50_app/common_widgets/custom_cached_network_image.dart';
import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/provider/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../gen/colors.gen.dart';

class FollowingTabWidget extends StatefulWidget {
  final String name;
  final String avatar;

  const FollowingTabWidget({
    super.key,
    required this.name,
    required this.avatar,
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
                  // Image
                  ClipOval(
                    child: CustomCachedNetworkImage(
                      imageUrl: widget.avatar,
                      width: 40.w,
                      height: 40.h,
                    ),
                  ),

                  // Name
                  Text(
                    widget.name,
                    style: TextFontStyle.textStyle16c0C0C26Poppins600.copyWith(
                      color:
                          provider.isDarkMode
                              ? Colors.white
                              : const Color(0xFF161C24),
                      fontSize: 14.sp,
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
