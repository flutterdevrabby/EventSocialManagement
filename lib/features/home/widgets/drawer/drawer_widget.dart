import 'package:collegepark50_app/common_widgets/custom_gradiant_button.dart';
import 'package:collegepark50_app/constants/app_constants.dart';
import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/helpers/all_routes.dart';
import 'package:collegepark50_app/helpers/di.dart';
import 'package:collegepark50_app/helpers/loading_helper.dart';
import 'package:collegepark50_app/helpers/navigation_service.dart';
import 'package:collegepark50_app/helpers/strean_cleaner.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:collegepark50_app/provider/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:provider/provider.dart';

import '../../../../gen/assets.gen.dart';
import '../../../../networks/api_acess.dart';
import '../../../../networks/dio/dio.dart';

class DrawerWidget extends StatefulWidget {
  const DrawerWidget({super.key});

  @override
  State<DrawerWidget> createState() => _DrawerWidgetState();
}

class _DrawerWidgetState extends State<DrawerWidget> {
  String? selectedItem; // Initially no selected item

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return Drawer(
          backgroundColor: provider.isDarkMode ? Colors.black : Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(topLeft: Radius.circular(24.r)),
          ),
          child: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: IntrinsicHeight(
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Logo
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20.w),
                            child: Align(
                              alignment: Alignment.topLeft,
                              child: Image.asset(
                                Assets.images.logos.path,
                                width: 150.w,
                                // height: 30.h,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),

                          UIHelper.verticalSpace(10.h),
                          Divider(
                            color: const Color(0xFFDFE3E8),
                            thickness: 1.w,
                          ),

                          // Menu Items
                          //
                          ...(appData.read(kKeyRole) == 'user'
                              ? [_buildNavItem('Settings', provider.isDarkMode)]
                              : [
                                _buildNavItem('Dashboard', provider.isDarkMode),
                                _buildNavItem('Calendar', provider.isDarkMode),
                                _buildNavItem('Venue', provider.isDarkMode),
                                _buildNavItem('Settings', provider.isDarkMode),
                              ]),

                          const Spacer(),

                          Divider(
                            color: const Color(0xFFDFE3E8),
                            thickness: 1.w,
                          ),

                          Padding(
                            padding: EdgeInsets.only(
                              top: 10.h,
                              bottom: 20.h,
                              left: 20.w,
                              right: 20.w,
                            ),
                            child: CustomGradiantButton(
                              buttonName: 'Log out',
                              onPressed: () async {
                                logoutRxObj.logoutRx().waitingForFuture().then((
                                  success,
                                ) {
                                  if (success) {
                                    totalDataClean();
                                    DioSingleton.instance.update('');
                                    NavigationService.navigateToReplacement(
                                      Routes.signinScreen,
                                    );
                                  }
                                });
                                // Clear cached image/video files when user logs out.
                                // This frees up memory/storage used by PhotoManager cache.
                                await PhotoManager.clearFileCache();
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  Widget _buildNavItem(String title, bool isDarkMode) {
    final bool isSelected = selectedItem == title;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
      child: InkWell(
        borderRadius: BorderRadius.circular(12.r),
        onTap: () {
          setState(() {
            selectedItem = title;
          });

          // Optionally close drawer and navigate:
          // Navigator.pop(context);

          // Then navigate to different routes based on title
          if (title == 'Dashboard') {
            NavigationService.navigateTo(Routes.dashboardScreen);
          } else if (title == 'Calendar') {
            NavigationService.navigateTo(Routes.calenderScreen);
          } else if (title == 'Venue') {
            NavigationService.navigateTo(Routes.venueScreen);
          } else if (title == 'Settings') {
            NavigationService.navigateTo(Routes.settingsScreen);
          }
        },
        child: Container(
          decoration:
              isSelected
                  ? ShapeDecoration(
                    gradient:
                        isDarkMode
                            ? LinearGradient(
                              begin: Alignment.bottomRight,
                              end: Alignment.bottomLeft,
                              colors: [
                                const Color(0xFFF54550).withAlpha(30),
                                const Color(0xFFCD6AD2).withAlpha(30),
                                const Color(0xFF38B7FF).withAlpha(30),
                              ],
                            )
                            : LinearGradient(
                              begin: Alignment(0.10, 1.64),
                              end: Alignment(0.90, 1.00),
                              colors: [
                                const Color(0xFFEFF6FE),
                                const Color(0xFFFCEEF3),
                              ],
                            ),
                    shape: RoundedRectangleBorder(
                      side: BorderSide(
                        width: 1.w,
                        color: const Color(0xFFFCEEF3),
                      ),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  )
                  : null,
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                  color:
                      isSelected
                          ? Colors.red
                          : isDarkMode
                          ? Colors.white
                          : Color(0xFF637381),
                ),
              ),
              Icon(
                Icons.chevron_right,
                color: isSelected ? Colors.red : Colors.grey.shade600,
                size: 20.sp,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
