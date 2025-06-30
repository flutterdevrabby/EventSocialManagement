import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../constants/text_font_style.dart';
import '../../helpers/ui_helpers.dart';

class MusicLocationTimeWidget extends StatelessWidget {
  final String icon;
  final String text;
  final bool isDarkMode;
  const MusicLocationTimeWidget({
    super.key,
    required this.icon,
    required this.text,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SvgPicture.asset(
          icon,
          width: 20.w,
          height: 20.h,
          fit: BoxFit.none,
          colorFilter: ColorFilter.mode(
            isDarkMode ? Color(0xFFA7B0B9) : Color(0xFF919EAB),
            BlendMode.srcIn,
          ),
        ),
        UIHelper.horizontalSpace(5.w),
        Expanded(
          child: Text(
            text,
            style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
              color: isDarkMode ? Color(0xFFA7B0B9) : Color(0xFF919EAB),
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
