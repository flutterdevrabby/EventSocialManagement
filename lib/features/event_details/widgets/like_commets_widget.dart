import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../constants/text_font_style.dart';
import '../../../helpers/ui_helpers.dart';

class LikeCommetsWidget extends StatelessWidget {
  final String icon;
  final String totalCount;
  final bool isDarkMode;
  const LikeCommetsWidget({
    super.key,
    required this.icon,
    required this.totalCount,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(icon, width: 20.w, height: 20.h),

          UIHelper.horizontalSpace(5.w),

          Text(
            totalCount,
            style: TextFontStyle.textStyle12c000000Poppins400.copyWith(
              color: isDarkMode ? Color(0xFFC4CDD5) : Color(0xFF637381),
            ),
          ),
        ],
      ),
    );
  }
}
