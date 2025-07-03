import 'package:collegepark50_app/common_widgets/custom_gradiant_outerbutton%20.dart';
import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../gen/colors.gen.dart';

// ignore: must_be_immutable
class ConnectAppTitleWidget extends StatelessWidget {
  final String title;
  final String subtitle;
  final String icon;
  final VoidCallback onTap;
  final bool isDarkMode;

  bool isChecked;
  ConnectAppTitleWidget({
    super.key,
    required this.isChecked,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 10.h),
        decoration: BoxDecoration(
          gradient:
              isChecked
                  ? const LinearGradient(
                    begin: Alignment(1.00, 1.22),
                    end: Alignment(-1.50, -0.24),
                    colors: [
                      Color(0xFFF54550),
                      Color(0xFFCD6AD2),
                      Color(0xFF38B7FF),
                    ],
                  )
                  : null,
          borderRadius: BorderRadius.circular(16.r),
          border:
              isChecked
                  ? null
                  : Border.all(
                    width: 1.w,
                    color: isDarkMode ? Colors.black : Color(0xfFDCDCDC),
                  ),
        ),

        padding: EdgeInsets.all(1.sp),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(16.sp),
          decoration: ShapeDecoration(
            color:
                isDarkMode
                    ? AppColors.scaffoldDarkBackgroundColor
                    : Colors.white,
            shape: RoundedRectangleBorder(
            /*   side: BorderSide(
           //     width: 1.w,
              //  color: isDarkMode ? Color(0xFF474E57) : const Color(0xFFDFE3E8),
              ), */
              borderRadius: BorderRadius.circular(16.r),
            ),
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Row: Icon + Texts
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Icon
                  SvgPicture.asset(
                    icon,
                    width: 30.w,
                    height: 30.h,
                    fit: BoxFit.cover,
                  ),

                  UIHelper.horizontalSpace(12.w),

                  // Title & Subtitle
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Ticketmaster',
                          style: TextFontStyle.textStyle22c0C0C26Poppins700
                              .copyWith(
                                color:
                                    isDarkMode
                                        ? Colors.white
                                        : const Color(0xFF212B36),
                                fontSize: 16.sp,
                              ),
                        ),

                        UIHelper.verticalSpace(8.h),
                        Text(
                          'Connect to discover events and purchase tickets directly within the app.',
                          style: TextFontStyle.textStyle11c94969Poppins400
                              .copyWith(
                                color:
                                    isDarkMode
                                        ? Colors.white
                                        : const Color(0xFF161C24),
                                fontSize: 14.sp,
                              ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              UIHelper.verticalSpace(16.h),

              CustomGradiantOuterButton(
                boxDecorateColor: isDarkMode ? Colors.black : Colors.white,
                buttonName: 'Connect',
                onPressed: () {},
              ),

              // Full-width Connect Button
              /*  CustomButton(
                buttonName: 'Connect',
                onPressed: () {},
                side: BorderSide(color: Color(0xFFC4CDD5), width: 1.w),
                textStyle: TextFontStyle.textStyle16c0C0C26Poppins600.copyWith(
                  color: const Color(0xFF454F5B),
                ),
                height: 0.h,
                color: Colors.white,
                padding: EdgeInsets.symmetric(vertical: 15.h),
                width: double.infinity,
              ), */
            ],
          ),
        ),
      ),
    );
  }
}
