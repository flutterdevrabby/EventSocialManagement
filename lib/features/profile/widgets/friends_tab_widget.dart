import 'package:collegepark50_app/common_widgets/custom_image_widget.dart';
import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/provider/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../gen/colors.gen.dart';

class FriendsTabWidget extends StatefulWidget {
  final String name;
  final String desination;
  const FriendsTabWidget({
    super.key,
    required this.name,
    required this.desination,
  });

  @override
  State<FriendsTabWidget> createState() => _FriendsTabWidgetState();
}

class _FriendsTabWidgetState extends State<FriendsTabWidget> {
  String selectedValue = 'Unfriend'; // Selected option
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
                                        ?  const Color(0xFFA7B0B9)
                                        : const Color(0xFF161C24),
                                fontSize: 14.sp,
                              ),
                        ),
                      ],
                    ),
                  ),

                  PopupMenuButton<String>(
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    color: Colors.white,
                    onSelected: (value) {
                      setState(() {
                        selectedValue = value;
                      });
                    },
                    itemBuilder:
                        (BuildContext context) => [
                          _buildMenuItem(
                            'Unfriend',
                            selectedValue == 'Unfriend',
                          ),
                          _buildMenuItem(
                            'Block User',
                            selectedValue == 'Block User',
                          ),
                          _buildMenuItem('Report', selectedValue == 'Report'),
                        ],
                    icon: const Icon(Icons.more_vert),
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

PopupMenuItem<String> _buildMenuItem(String text, bool isSelected) {
  return PopupMenuItem<String>(
    value: text,
    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
    child: Container(
      decoration:
          isSelected
              ? BoxDecoration(
                color: const Color(0xFFF5F6F8),
                borderRadius: BorderRadius.circular(8.r),
              )
              : null,
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            text,
            style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
              color: const Color(0xFF212B36),
            ),
          ),
          if (isSelected)
            Icon(Icons.check, color: Color(0xFF2DB6A3), size: 18.sp),
        ],
      ),
    ),
  );
}
