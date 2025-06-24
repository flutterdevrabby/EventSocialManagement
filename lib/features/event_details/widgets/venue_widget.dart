import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../constants/text_font_style.dart';
import '../../../helpers/ui_helpers.dart';

class VenueWidget extends StatelessWidget {
  final String title;
  final Widget? subtitle;
  final String? text;
  final String icons;
  const VenueWidget({
    super.key,
    required this.title,
     this.text,
    this.subtitle,
    required this.icons,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            SvgPicture.asset(icons, width: 20.w, height: 20.h),
            UIHelper.horizontalSpace(5.w),
            Text(
              title,
              style: TextFontStyle.textStyle16c0C0C26Poppins600.copyWith(
                color: const Color(0xFF212B36),
                fontSize: 14.sp,
              ),
            ),
          ],
        ),
        Padding(
          padding: EdgeInsets.only(left: 25.w, top: 10.h),
          child:
              subtitle ??
              Text(
                text ?? '',
                style: TextFontStyle.textStyle16c0C0C26Poppins600.copyWith(
                  color: const Color(0xFF637381),
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
        ),

       UIHelper.verticalSpace(16.h),
      ],
    );
  }
}
