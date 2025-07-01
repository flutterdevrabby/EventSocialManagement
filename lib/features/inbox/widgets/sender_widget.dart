import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SenderWidget extends StatelessWidget {
  final String time;
  final String message;
  final bool isDarkMode;
  const SenderWidget({
    super.key,
    required this.time,
    required this.message,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 4.h,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          time,
          style: TextFontStyle.textStyle12c000000Poppins400.copyWith(
            color: const Color(0xFF637381),
          ),
        ),

        Container(
          width: 0.7.sw,
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
          decoration: ShapeDecoration(
            gradient:
                isDarkMode
                    ? LinearGradient(
                      begin: Alignment.bottomRight,
                      end: Alignment.bottomLeft,
                      colors: [
                        const Color(0xFFF54550).withAlpha(30),
                        const Color(0xFFCD6AD2).withAlpha(30),
                        const Color(0xFF38B7FF).withAlpha(30),
                      ],
                    )
                    : LinearGradient(
                      begin: Alignment(0.9, 1.00),
                      end: Alignment(0.8, -1.64),
                      colors: [
                        Color(0xFFEED8DF),
                        Color(0xFFE8DCEC),
                        Color(0xFFDAE5F1),
                      ],
                    ),
            shape: RoundedRectangleBorder(
              side: BorderSide(width: 1.w, color: const Color(0x33F54550)),
              borderRadius: BorderRadius.circular(8.r),
            ),
          ),
          child: Text(
            message,
            style: TextFontStyle.textStyle14c0C0C26Poppins400.copyWith(
              color:
                  isDarkMode
                      ? const Color(0xFFC4CDD5)
                      : const Color(0xFF161C24),
            ),
          ),
        ),

        UIHelper.verticalSpace(5.h),
      ],
    );
  }
}
