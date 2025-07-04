import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../common_widgets/custom_outline_button.dart';
import '../../../constants/text_font_style.dart';
import '../../../helpers/navigation_service.dart';

Future<void> showVoucherAlertBox({
  required BuildContext context,
  required bool isDarkMode,
}) {
  return showDialog(
    context: context,
    builder: (BuildContext context) {
      return Dialog(
        backgroundColor: isDarkMode ? Colors.black : Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Padding(
          padding: EdgeInsets.all(30.sp),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
             
              SvgPicture.asset(Assets.icons.voucherChart, width: 50.w,height: 50.h,),
              UIHelper.verticalSpace(16.h),
              Text(
                'Payment Success',
                style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
                  color: isDarkMode ? Colors.white : const Color(0xFF161C24),
                ),
                textAlign: TextAlign.center,
              ),
              UIHelper.verticalSpace(10.h),
              Text(
                'Enjoy the event and celebrate with again and again',
                style: TextFontStyle.textStyle12c000000Poppins400.copyWith(
                  color: isDarkMode ? Colors.white : const Color(0xFF454F5B),
                  fontSize: 14.sp,
                ),
                textAlign: TextAlign.center,
              ),
              UIHelper.verticalSpace(12.h),

            

              CustomOutlinedButton(
                textStyle: TextFontStyle.textStyle20c212B36PoppinsW600.copyWith(
                  color: isDarkMode ? Colors.white : const Color(0xFF637381),
                  fontSize: 16.sp,
                ),
                width: 0.50.sw,
                text: 'Back to Home',
                onPressed: () {
                  NavigationService.goBack;
                },
              ),
            ],
          ),
        ),
      );
    },
  );
}
