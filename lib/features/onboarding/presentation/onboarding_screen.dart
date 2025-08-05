import 'package:collegepark50_app/common_widgets/custom_gradiant_button.dart';
import 'package:collegepark50_app/common_widgets/gradiant_text_widget.dart';
import 'package:collegepark50_app/constants/app_constants.dart';
import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/all_routes.dart';
import 'package:collegepark50_app/helpers/di.dart';
import 'package:collegepark50_app/helpers/navigation_service.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../gen/colors.gen.dart';
import '../../../provider/theme_provider.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int currentPage = 0;

  final List<String> _descriptions = [
    'Discover the best events happening around you. Quickly browse, RSVP, and get updates.',
    'Discover the best events happening around you. Quickly browse, RSVP, and get updates.',
    'Discover the best events happening around you. Quickly browse, RSVP, and get updates.',
  ];

  final List<String> _images = [
    Assets.images.onboard1.path,
    Assets.images.onboard2.path,
    Assets.images.onboard3.path,
  ];

  void _handleNext() {
    if (currentPage < 2) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      appData.write(kKeyIsFirstTime, false);
      NavigationService.navigateToReplacement(Routes.signupScreen);
    }
  }

  void _handleSkip() {
    appData.write(kKeyIsFirstTime, false);
    NavigationService.navigateToReplacement(Routes.signupScreen);
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = context.read<ThemeProvider>().isDarkMode;
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: _images.length,
            onPageChanged: (index) => setState(() => currentPage = index),
            itemBuilder: (_, index) {
              return Image.asset(
                _images[index],
                height: double.infinity,
                width: double.infinity,
                fit: BoxFit.cover,
              );
            },
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              decoration: BoxDecoration(
                color:
                    isDarkMode
                        ? AppColors.scaffoldDarkBackgroundColor
                        : AppColors.cFFFFFF,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30.r)),
              ),
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 30.h),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildTitle(currentPage, isDarkMode),
                  UIHelper.verticalSpace(16.h), 
                  _buildDescription(currentPage, isDarkMode),
                  UIHelper.verticalSpace(48.h),

                  // ✅ Smooth Page Indicator with Gradient Dot
                  ShaderMask(
                    shaderCallback: (Rect bounds) {
                      return const LinearGradient(
                        colors: [
                          Color(0xFF38B7FF), // blue
                          Color(0xFFCD6AD2), // purple
                          Color(0xFFF54550), // red
                        ],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        tileMode: TileMode.clamp,
                      ).createShader(bounds);
                    },
                    child: SmoothPageIndicator(
                      controller: _pageController,
                      count: _images.length,
                      effect: ExpandingDotsEffect(
                        expansionFactor: 3,
                        spacing: 8.w,
                        radius: 8.r,
                        dotWidth: 8.w,
                        dotHeight: 8.h,
                        dotColor: Colors.grey, // green inactive dot
                        activeDotColor:
                            Colors
                                .white, // active dot - gradient via ShaderMask
                      ),
                    ),
                  ),

                  UIHelper.verticalSpace(28.h),
                  _buildButtons(),
                    UIHelper.verticalSpace(30.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTitle(int page, bool isDarkMode) {
    switch (page) {
      case 0:
        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Welcome to ',
                  style: TextFontStyle.textStyle22c0C0C26Poppins700.copyWith(
                    fontSize: 24.sp,
                    color: isDarkMode ? AppColors.cFFFFFF  : AppColors.c0C0C26,
                  ),
                ),
                GradiantTextWidget(
                  text: 'Evaneo',
                  style: TextFontStyle.textStyle16Poppinsw600.copyWith(
                    fontSize: 24.sp,
                  ),
                ),
              ],
            ),
            UIHelper.verticalSpace(4.h),
            Text(
              "Let's Get Started!",
              style: TextFontStyle.textStyle22c0C0C26Poppins700.copyWith(
                fontSize: 24.sp,
                color: isDarkMode ? AppColors.cFFFFFF  : AppColors.c0C0C26,
              ),
            ),
          ],
        );
      case 1:
        return Column(
          children: [
            Text(
              'Discover and Add',
              style: TextFontStyle.textStyle22c0C0C26Poppins700.copyWith(
                fontSize: 24.sp,
                color: isDarkMode ? AppColors.cFFFFFF  : AppColors.c0C0C26,
              ),
            ),
            UIHelper.verticalSpace(4.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'New ',
                  style: TextFontStyle.textStyle22c0C0C26Poppins700.copyWith(
                    fontSize: 24.sp,
                    color: isDarkMode ? AppColors.cFFFFFF  : AppColors.c0C0C26,
                  ),
                ),
                GradiantTextWidget(
                  text: 'Friends',
                  style: TextFontStyle.textStyle22c0C0C26Poppins700.copyWith(
                    fontSize: 24.sp,
                    color: isDarkMode ? AppColors.c0C0C26 : AppColors.cFFFFFF,
                  ),
                ),
              ],
            ),
          ],
        );
      case 2:
        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Your ',
                  style: TextFontStyle.textStyle22c0C0C26Poppins700.copyWith(
                    fontSize: 24.sp,  color: isDarkMode ? AppColors.cFFFFFF  : AppColors.c0C0C26,
                  ),
                ),
                GradiantTextWidget(
                  text: 'Next Event ',
                  style: TextFontStyle.textStyle22c0C0C26Poppins700.copyWith(
                    fontSize: 24.sp,
                  ),
                ),
                Text(
                  'is',
                  style: TextFontStyle.textStyle22c0C0C26Poppins700.copyWith(
                    fontSize: 24.sp,  color: isDarkMode ? AppColors.cFFFFFF  : AppColors.c0C0C26,
                  ),
                ),
              ],
            ),
            UIHelper.verticalSpace(4.h),
            Text(
              'One Tap Away',
              style: TextFontStyle.textStyle22c0C0C26Poppins700.copyWith(
                fontSize: 24.sp,  color: isDarkMode ? AppColors.cFFFFFF  : AppColors.c0C0C26,
              ),
            ),
          ],
        );
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildDescription(int page, bool isDarkMode) {
    return Text(
      _descriptions[page],
      textAlign: TextAlign.center,
      style: TextFontStyle.textStyle13cA7A7A7Poppins400.copyWith(
        color: isDarkMode ? Color(0xFFA7B0B9) :   const Color(0xFF637381),
        fontSize: 16.sp,
      ),
    );
  }

  Widget _buildButtons() {
    return Column(
      children: [
        CustomGradiantButton(
          buttonName: currentPage == 2 ? "Get Started" : "Next",
          onPressed: _handleNext,
        ),
        if (currentPage != 2)
          TextButton(
            onPressed: _handleSkip,
            child: Text(
              "Skip",
              style: TextFontStyle.textStyle14c0C0C26Poppins400.copyWith(
                fontSize: 16.sp,
                color: const Color(0xFF637381),
              ),
            ),
          ),
      ],
    );
  }
}
