import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../models/onboarding_model.dart';

class OnboardCardWidget extends StatelessWidget {
  final String title;
  final String subttile;
  final List<OnboardingModel> onBoardingList;
  final int index;
  const OnboardCardWidget({
    super.key,
    required this.subttile,
    required this.title,
    required this.onBoardingList,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return  Stack(
        clipBehavior: Clip.none,
        children: [
          // Background Image
           Container(
            height: 0.50.sh,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(onBoardingList[index].image),
                fit: BoxFit.cover,
              ),
            ),
          ), 

        
        ],
      );
  }
}
