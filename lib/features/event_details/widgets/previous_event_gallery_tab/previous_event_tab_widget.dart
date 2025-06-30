import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/all_routes.dart';
import 'package:collegepark50_app/helpers/navigation_service.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common_widgets/custom_gradiant_button.dart';
import '../../../../common_widgets/custom_gradiant_outerbutton .dart';

class PreviousEventTabWidget extends StatefulWidget {
  final bool isDarkMode;
  const PreviousEventTabWidget({super.key, required this.isDarkMode});

  @override
  State<PreviousEventTabWidget> createState() => _PreviousEventTabWidgetState();
}

class _PreviousEventTabWidgetState extends State<PreviousEventTabWidget> {
  final List<String> imagePaths = List.generate(
    10,
    (_) => Assets.images.feed1.path,
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Grid Photo
        GridView.builder(
          itemCount: imagePaths.length,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            mainAxisSpacing: 10.w,
            crossAxisSpacing: 10.h,
          ),
          itemBuilder: (_, index) {
            return GestureDetector(
              onTap: () {
                Map<String, dynamic> data = {
                  "imageList": imagePaths,
                  "initialIndex": index,
                };
                NavigationService.navigateToWithArgs(
                  Routes.fullScreenGallery,
                  data,
                );
              },
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10.r),
                child: Image.asset(imagePaths[index], fit: BoxFit.cover),
              ),
            );
          },
        ),

        UIHelper.verticalSpaceSemiLarge,

        CustomGradiantOuterButton(
          boxDecorateColor: widget.isDarkMode ? Colors.black : Colors.white,
          buttonName: 'Add to Calender',
          onPressed: () {},
        ),
        UIHelper.verticalSpace(10.h),

        CustomGradiantButton(buttonName: "Register Now", onPressed: () {}),
        UIHelper.verticalSpaceSemiLarge,
      ],
    );
  }
}
