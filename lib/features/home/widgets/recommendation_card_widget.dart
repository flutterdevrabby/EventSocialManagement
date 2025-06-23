import 'package:avatar_stack/animated_avatar_stack.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../common_widgets/custom_button.dart';
import '../../../constants/text_font_style.dart';

class RecommendationCardWidget extends StatelessWidget {
  final String image;
  final String musicTitle;
  final String location;
  final String time;

  const RecommendationCardWidget({
    super.key,
    required this.image,
    required this.musicTitle,
    required this.location,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.sp),
      decoration: ShapeDecoration(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          side: BorderSide(width: 1.w, color: const Color(0xFFDFE3E8)),
          borderRadius: BorderRadius.circular(12.sp),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: Image.asset(
              image,
              fit: BoxFit.cover,
              width: 1.sw,
              height: 160.h,
            ),
          ),

          UIHelper.verticalSpace(16.h),

          Text(
            musicTitle,
            style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
              color: const Color(0xFF212B36),
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
            ),
          ),

          UIHelper.verticalSpace(16.h),

          _buildContent(
            icon: Assets.icons.location,
            text: location,
            isFontSize: false,
          ),

          UIHelper.verticalSpace(10.h),

          _buildContent(icon: Assets.icons.timer, text: time, isFontSize: true),
          UIHelper.verticalSpace(10.h),

          // Profile Views
          AnimatedAvatarStack(
            height: 28.h,
            avatars: [
              for (var n = 0; n < 3; n++)
                NetworkImage('https://i.pravatar.cc/150?img=$n'),
            ],
          ),

          UIHelper.verticalSpace(16.h),

          CustomButton(
            buttonName: 'Event Detals',
            onPressed: () {},
            color: Colors.white,
            textStyle: TextFontStyle.textStyle16c0C0C26Poppins600.copyWith(
              color: const Color(0xFF000000),
            ),
            side: BorderSide(color: Colors.black.withValues(alpha: 0.2)),
          ),
        ],
      ),
    );
  }
}

Widget _buildContent({
  required String icon,
  required String text,
  required bool isFontSize,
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
                    color: const Color(0xFF454F5B),
                    fontSize: 12.sp,
                  )
                  : TextFontStyle.textStyle13SFProText400.copyWith(
                    color: const Color(0xFF454F5B),
                    fontSize: 14.sp,
                  ),
        ),
      ),
    ],
  );
}
