import 'package:collegepark50_app/common_widgets/custom_appbar.dart';
import 'package:collegepark50_app/common_widgets/custom_gradiant_button.dart';
import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../gen/colors.gen.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/navigation_service.dart';
import '../../../provider/theme_provider.dart';
import '../widgets/event_card_widget.dart';
import '../widgets/performance_overview_widget.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          appBar: CustomAppBar(
            isDarkMode: provider.isDarkMode,
            automaticallyImplyLeading: true,
            centerTitle: false,
            titleText: 'Dashboard',
          ),

          body: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //
                Text(
                  'You can access all your data and information from anywhere.',
                  style: TextFontStyle.textStyle12c000000Poppins400.copyWith(
                    color:
                        provider.isDarkMode
                            ? Colors.white
                            : const Color(0xFF4E576A),
                    fontSize: 14.sp,
                  ),
                ),

                UIHelper.verticalSpace(16.h),
                // Button
                CustomGradiantButton(
                  buttonName: 'Create Events',
                  onPressed: () {
                    NavigationService.navigateTo(Routes.createEventScreen);
                  },
                ),

                UIHelper.verticalSpace(16.h),

                GridView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: 4,
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 16.h,
                    crossAxisSpacing: 16.w,
                  ),
                  itemBuilder: (_, index) {
                    return EventCardWidget(
                      isDarkMode: provider.isDarkMode,
                      icon: Assets.icons.eventIcon,
                      eventNumber: '12',
                      eventTitle: 'Events Hosted',
                      eventInfo: ' from last month',
                    );
                  },
                ),

                UIHelper.verticalSpace(16.h),
                // Performace Overview Woidget
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16.sp),
                  decoration: ShapeDecoration(
                    color:
                        provider.isDarkMode
                            ? AppColors.scaffoldDarkBackgroundColor
                            : Colors.white,
                    shape: RoundedRectangleBorder(
                      side: BorderSide(
                        width: 1.w,
                        color:
                            provider.isDarkMode
                                ? Color(0xFF474E57)
                                : const Color(0xFFDFE3E8),
                      ),
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      //
                      Text(
                        'Performance Overview',
                        style: TextFontStyle.textStyle22c0C0C26Poppins700
                            .copyWith(
                              color:
                                  provider.isDarkMode
                                      ? Colors.white
                                      : const Color(0xFF1B1F3B),
                              fontSize: 16.sp,
                            ),
                      ),
                      UIHelper.verticalSpace(10.h),
                      Text(
                        'Comprehensive analytics about your events and audience performance',
                        style: TextFontStyle.textStyle11c94969Poppins400
                            .copyWith(
                              color:
                                  provider.isDarkMode
                                      ? const Color(0xFFA7B0B9)
                                      : const Color(0xFF454F5B),
                              fontSize: 14.sp,
                            ),
                      ),
                      UIHelper.verticalSpace(16.h),
                      ListView.builder(
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: 4,
                        shrinkWrap: true,
                        padding: EdgeInsets.zero,
                        itemBuilder: (_, index) {
                          return Padding(
                            padding: EdgeInsets.symmetric(vertical: 10.h),
                            child: PerformanceOverviewWidget(
                              icon: Assets.icons.eventIcon,
                              title: 'Avg. Event Rating',
                              rating: '4.5',
                              eventInfo: 'from last month',
                              isDarkMode: provider.isDarkMode,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
