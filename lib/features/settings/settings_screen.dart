import 'package:collegepark50_app/common_widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../constants/text_font_style.dart';
import '../../gen/colors.gen.dart';
import '../../helpers/all_routes.dart';
import '../../helpers/navigation_service.dart';
import '../../provider/theme_provider.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String? selectedItem; // Initially no selected item

  bool isOn = false;

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          appBar: CustomAppBar(
            automaticallyImplyLeading: true,
            centerTitle: false,
            titleText: 'Settings',
            isDarkMode: provider.isDarkMode,
          ),

          body: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Container(
              width: 1.sw,
              height: 1.sh,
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
                children: [
                  // Menu Items
                  _buildNavItem(
                    title: "Manage Account",
                    isSwitch: false,
                    isDarkMode: provider.isDarkMode,
                  ),
                  /*  _buildNavItem(
                    title: "Privacy Setting",
                    isSwitch: false,
                    isDarkMode: provider.isDarkMode,
                  ), */
                  _buildNavItem(
                    title: "Location Preferences",
                    isSwitch: false,
                    isDarkMode: provider.isDarkMode,
                  ),
                  _buildNavItem(
                    title: "Connect Socail Accounts",
                    isSwitch: false,
                    isDarkMode: provider.isDarkMode,
                  ),
                  _buildNavItem(
                    title: "Dark Mode",
                    isSwitch: true,
                    isDarkMode: provider.isDarkMode,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildNavItem({
    required String title,
    required bool isSwitch,
    required bool isDarkMode,
  }) {
    final bool isSelected = selectedItem == title;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6.h),
      child: InkWell(
        borderRadius: BorderRadius.circular(12.r),
        onTap: () {
          setState(() {
            selectedItem = title;
          });

          // Optionally close sdrawer and navigate:
          // Navigator.pop(context);

          // Then navigate to different routes based on title
          if (title == 'Manage Account') {
            NavigationService.navigateTo(Routes.manageAccountScreen);
          } else if (title == 'Privacy Setting') {
            NavigationService.navigateTo(Routes.privacySettingScreen);
          } else if (title == 'Location Preferences') {
            NavigationService.navigateTo(Routes.locationPreferencesScreen);
          } else if (title == 'Connect Socail Accounts') {
            NavigationService.navigateTo(Routes.connectAppScreen);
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
                          : const Color(0xFF637381),
                ),
              ),

              isSwitch
                  ? Consumer<ThemeProvider>(
                    builder: (context, provider, child) {
                      return GestureDetector(
                        onTap: () {
                          provider.toggleTheme(!provider.isDarkMode);
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          width: 50.w,
                          height: 30.h,
                          padding: EdgeInsets.all(4.sp),
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                            borderRadius: BorderRadius.circular(20.r),
                            border: Border.all(
                              color: Colors.grey.shade400,
                              width: 2.w,
                            ),
                          ),
                          child: AnimatedAlign(
                            duration: const Duration(milliseconds: 300),
                            alignment:
                                provider.isDarkMode
                                    ? Alignment.centerRight
                                    : Alignment.centerLeft,
                            child: Container(
                              width: 22.w,
                              height: 22.h,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: LinearGradient(
                                  colors: [
                                    Colors.blue,
                                    Colors.purple,
                                    Colors.pink,
                                  ],
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  )
                  : SizedBox.shrink(),
            ],
          ),
        ),
      ),
    );
  }
}
