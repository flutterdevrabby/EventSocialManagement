import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/features/account_type/widgets/gradiant_checkbox_widgte.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';

// ignore: must_be_immutable
class AccountTypeTileWidget extends StatelessWidget {
  final String icon;
  final String title;
  final String description;
  bool isChecked;
  final Function(bool) onChanged;
  AccountTypeTileWidget({
    super.key,
    required this.icon,
    required this.isChecked,
    required this.title,
    required this.onChanged,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient:
            isChecked
                ? LinearGradient(
                  begin: Alignment(1.00, 1.22),
                  end: Alignment(-1.50, -0.24),
                  colors: [
                    const Color(0xFFF54550),
                    const Color(0xFFCD6AD2),
                    const Color(0xFF38B7FF),
                  ],
                )
                : null,
        borderRadius: BorderRadius.circular(8.r),
        border:
            isChecked
                ? null
                : Border.all(width: 1.w, color: const Color(0xFFDFE3E8)),
      ),
      padding: EdgeInsets.all(1.sp),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(16.sp),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                //Icon
                SvgPicture.asset(
                  isChecked ? Assets.icons.colorProfile : Assets.icons.profile,
                  width: 20.w,
                  height: 20.h,
                  fit: BoxFit.none,
                ),
                UIHelper.horizontalSpace(10.w),

                // Title Text
                isChecked
                    ? GradientText(
                      title,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                      colors: [
                        Color(0xFF38B7FF),
                        Color(0xFFCD6AD2),
                        Color(0xFFF54650),
                      ],
                    )
                    : Text(
                      title,
                      style: TextFontStyle.textStyle14c000000Poppins500
                          .copyWith(color: const Color(0xFF454F5B)),
                    ),

                Spacer(),

                // CheckBox
                GradientCheckboxWidget(value: isChecked, onChanged: onChanged),
              ],
            ),

            isChecked ? UIHelper.verticalSpace(10.h) : SizedBox.shrink(),
            isChecked
                ? Text(
                  isChecked ? description : '',
                  style: TextFontStyle.textStyle14c0C0C26Poppins400.copyWith(
                    color: const Color(0xFF454F5B),
                    fontSize: 12.sp,
                  ),
                )
                : SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}
