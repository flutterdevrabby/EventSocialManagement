import 'package:collegepark50_app/common_widgets/custom_cached_network_image.dart';
import 'package:collegepark50_app/common_widgets/custom_image_widget.dart';
import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReceiverWidget extends StatelessWidget {
  final String time;
  final String image;
  final String message;
  final bool isDarkMode;
  const ReceiverWidget({
    super.key,
    required this.time,
    required this.message,
    required this.image,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 10.w,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        // Profile Image
        // CustomImageWidget(image: image, width: 32.w, height: 32.h),
        ClipOval(
          child: CustomCachedNetworkImage(
            imageUrl: image,
            width: 32.w,
            height: 32.h,
          ),
        ),

        // Time  || Message
        Expanded(
          child: Column(
            spacing: 5.h,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Time
              Text(
                time,
                style: TextFontStyle.textStyle12c000000Poppins400.copyWith(
                  color:
                      isDarkMode
                          ? const Color(0xFF637381)
                          : const Color(0xFF637381),
                ),
              ),

              // Message
              isDarkMode
                  ? Text(
                    message,
                    style: TextFontStyle.textStyle13cA7A7A7Poppins400.copyWith(
                      color: const Color(0xFFA7B0B9),
                      fontSize: 14.sp,
                    ),
                  )
                  : Container(
                    width: 0.7.sw,
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 8.h,
                    ),
                    decoration: ShapeDecoration(
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),

                    child: Text(
                      message,

                      style: TextFontStyle.textStyle13cA7A7A7Poppins400
                          .copyWith(
                            color: const Color(0xFF161C24),
                            fontSize: 14.sp,
                          ),
                    ),
                  ),

              UIHelper.verticalSpace(5.h),
            ],
          ),
        ),
      ],
    );
  }
}
