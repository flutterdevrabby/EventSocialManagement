import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:collegepark50_app/provider/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import '../../../../constants/text_font_style.dart';
import '../../../gen/colors.gen.dart';

class HostInformationWidget extends StatelessWidget {
  final String image;
  final String musicTitle;
  final String location;
  final String dateTime;
  final String hostName;

  const HostInformationWidget({
    super.key,
    required this.image,
    required this.musicTitle,
    required this.location,
    required this.dateTime,
    required this.hostName,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: Image.asset(
                image,
                fit: BoxFit.cover,
                width: 1.sw,
                height: 110.h,
              ),
            ),

            UIHelper.verticalSpace(16.h),

            Text(
              musicTitle,
              style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
                color: provider.isDarkMode ? Colors.white : AppColors.c212B36,
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
              ),
            ),

            UIHelper.verticalSpace(16.h),

            _buildContent(
              icon: Assets.icons.host,
              text: hostName,
              isFontSize: false,
              isDarkMode: provider.isDarkMode,
            ),
            UIHelper.verticalSpace(10.h),
            _buildContent(
              icon: Assets.icons.location,
              text: location,
              isFontSize: false,
              isDarkMode: provider.isDarkMode,
            ),

            UIHelper.verticalSpace(10.h),

            _buildContent(
              icon: Assets.icons.timer,
              text: dateTime,
              isFontSize: true,
              isDarkMode: provider.isDarkMode,
            ),
            UIHelper.verticalSpace(10.h),
          ],
        );
      },
    );
  }
}

Widget _buildContent({
  required String icon,
  required String text,
  required bool isFontSize,
  required bool isDarkMode,
}) {
  return Row(
    spacing: 8.w,
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisAlignment: MainAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    children: [
      SvgPicture.asset(icon, width: 20.w, height: 20.h, fit: BoxFit.none),
      Expanded(
        child: Text(
          text,
          overflow: TextOverflow.ellipsis,
          maxLines: 2,
          style:
              isFontSize
                  ? TextFontStyle.textStyle13SFProText400.copyWith(
                    color: isDarkMode ? Color(0xFFA7B0B9) : Color(0xFF919EAB),
                    fontSize: 12.sp,
                  )
                  : TextFontStyle.textStyle13SFProText400.copyWith(
                    color: isDarkMode ? Color(0xFFA7B0B9) : Color(0xFF919EAB),
                    fontSize: 14.sp,
                  ),
        ),
      ),
    ],
  );
}
