import 'package:collegepark50_app/provider/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

import '../../../constants/text_font_style.dart';

class EditProfileButtonWidget extends StatelessWidget {
  final String icon;
  final String text;
  final VoidCallback onTap;

  const EditProfileButtonWidget({
    super.key,
    required this.icon,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return InkWell(
          onTap: onTap,
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 24.h, vertical: 12.h),
            decoration: ShapeDecoration(
              color: provider.isDarkMode ? Colors.black : Colors.white,
              shape: RoundedRectangleBorder(
                side: BorderSide(width: 1.w, color: const Color(0xFFC4CDD5)),
                borderRadius: BorderRadius.circular(99.r),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  icon,
                  width: 20.w,
                  height: 20.h,
                  colorFilter: ColorFilter.mode(
                    provider.isDarkMode
                        ? Colors.white
                        : const Color(0xFF454F5B),
                    BlendMode.srcIn,
                  ),
                ),
                Text(
                  text,
                  style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
                    color:
                        provider.isDarkMode
                            ? Colors.white
                            : const Color(0xFF454F5B),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
