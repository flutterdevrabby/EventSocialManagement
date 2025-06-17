import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../common_widgets/custom_button.dart';
import '../../../gen/assets.gen.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/ui_helpers.dart';
import '../models/onboarding_model.dart';
import '../widgets/onboard_card_widget.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  // List of onboarding Items
  final List<OnboardingModel> onBoardingList = [
    OnboardingModel(
      image: Assets.images.onboard1.path,
      title: "Get your nearby place for  geolocation map",
      subtitle:
          'Discover nearby places with smart geolocation map for phone charging!',
    ),
    OnboardingModel(
      image: Assets.images.onboard2.path,
      title: "Explore available slots and chargers in real time",
      subtitle:
          'Find Open Slots and Charging Stations Instantly for your phone charging! ',
    ),
    OnboardingModel(
      image: Assets.images.onboard3.path,
      title: "Pay and get the necessary phone charging in time",
      subtitle: 'Seamless Payment and Instant Phone Charging at nearby place!',
    ),
  ];

  // Page view Controller
  final PageController _pageController = PageController(initialPage: 0);

  int index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SafeArea(
            child: SizedBox(
              height: 0.6.sh,
              child: PageView.builder(
                controller: _pageController,
                itemCount: onBoardingList.length,
                onPageChanged: (value) {
                  setState(() {
                    index = value;
                  });
                },
                itemBuilder: (_, index) {
                  var item = onBoardingList[index];
                  return OnboardCardWidget(
                    subttile: item.subtitle,
                    index: index,
                    onBoardingList: onBoardingList,
                    title: item.title,
                  );
                },
              ),
            ),
          ),

          Spacer(),
          // Page Indicator
          SmoothPageIndicator(
            controller: _pageController,
            count: onBoardingList.length,
            effect: ExpandingDotsEffect(
              dotHeight: 8.h,
              dotWidth: 8.w,
              activeDotColor: AppColors.cFFFFFF,
            ),
          ),
          UIHelper.verticalSpace(30.h),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: CustomButton(
              buttonName:
                  index == onBoardingList.length - 1 ? "Get Started" : "Next",
              onPressed: () {
                if (index < onBoardingList.length - 1) {
                  _pageController.nextPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeIn,
                  );
                } else {
                  // Navigate to home screen or next page
                 /*  NavigationService.navigateToUntilReplacement(
                    Routes.signupScreen,
                  ); */
                }
              },
            ),
          ),

          TextButton(
            onPressed: () {
            //  NavigationService.navigateToUntilReplacement(Routes.signupScreen);
            },
            child: const Text("Skip", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
