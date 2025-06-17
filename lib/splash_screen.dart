import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import 'gen/assets.gen.dart';
import 'gen/colors.gen.dart';

final class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cFFFFFF,
      body: Center(
        child: SvgPicture.asset(
          width: 150.w,
          height: 50.h,
          Assets.icons.logo,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
