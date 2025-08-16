import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:readmore/readmore.dart';

import '../constants/text_font_style.dart';

class ReadMoreTextWidget extends StatelessWidget {
  final String text;
  final bool isDarkMode;
  const ReadMoreTextWidget({
    super.key,
    required this.text,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return ReadMoreText(
      text,
      style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
        color: isDarkMode ? Color(0xFFA7B0B9) : Color(0xFF919EAB),
        fontSize: 14.sp,
        fontWeight: FontWeight.w400,
      ),
      trimMode: TrimMode.Length,
      trimLines: 2,

      trimCollapsedText: 'Show more',
      trimExpandedText: 'Show less',
      moreStyle: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
        color: isDarkMode ? Color(0xFFA7B0B9) : Color(0xFF000000),
        fontSize: 14.sp,
        fontWeight: FontWeight.bold,
      ),
      lessStyle: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
        color: isDarkMode ? Color(0xFFA7B0B9) : Color(0xFF000000),
        fontSize: 14.sp,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
