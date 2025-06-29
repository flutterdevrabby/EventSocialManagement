import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

import 'gen/assets.gen.dart';
import 'gen/colors.gen.dart';
import 'provider/theme_provider.dart';

final class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = context.read<ThemeProvider>().isDarkMode;
    return Scaffold(
      backgroundColor:
          isDarkMode
              ? AppColors.scaffoldDarkBackgroundColor
              : AppColors.cFFFFFF,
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
