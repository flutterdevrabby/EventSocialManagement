import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../gen/assets.gen.dart';
import '../gen/colors.gen.dart';

class SocialWidget extends StatelessWidget {
  final VoidCallback googlePressed;
  final VoidCallback applePressed;
  const SocialWidget({
    super.key,
    required this.applePressed,
    required this.googlePressed,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 10.w,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        InkWell(
          onTap: googlePressed,
          child: Container(
            width: 40.w,
            height: 40.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(width: 1.w, color: AppColors.cE5E7EB),
            ),
            child: SvgPicture.asset(
              Assets.icons.google,
              width: 32.w,
              height: 32.h,
              fit: BoxFit.cover,
            ),
          ),
        ),

        InkWell(
          onTap: applePressed,
          child: Container(
            width: 40.w,
            height: 40.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(width: 1.w, color: AppColors.cE5E7EB),
            ),
            child: SvgPicture.asset(
              Assets.icons.apple,
              width: 32.w,
              height: 32.h,
              fit: BoxFit.cover,
            ),
          ),
        ),
       
      ],
    );
  }
}
