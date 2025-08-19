import 'package:collegepark50_app/common_widgets/custom_appbar.dart';
import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/helpers/navigation_service.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../common_widgets/custom_drop_down_button.dart';
import '../../common_widgets/custom_gradiant_button.dart';
import '../../provider/theme_provider.dart';

class PrivacySettingScreen extends StatefulWidget {
  const PrivacySettingScreen({super.key});

  @override
  State<PrivacySettingScreen> createState() => _PrivacySettingScreenState();
}

class _PrivacySettingScreenState extends State<PrivacySettingScreen> {
  List<String> languageList = ["English", "Spanish", "French"];

  String? selectedLanguage;

  bool isOn = false;
  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          appBar: CustomAppBar(
            isDarkMode: provider.isDarkMode,
            automaticallyImplyLeading: true,
            centerTitle: false,
            titleText: "Privacy Setting",
          ),

          body: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Custom Notification Setup',
                      style: TextFontStyle.textStyle14c000000Poppins500
                          .copyWith(
                            color:
                                provider.isDarkMode
                                    ? Colors.white
                                    : const Color(0xFF161C24),
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w900,
                          ),
                    ),

                    GestureDetector(
                      onTap: () => setState(() => isOn = !isOn),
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
                              isOn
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
                    ),
                  ],
                ),
                UIHelper.verticalSpace(10.h),
                Text(
                  'You can access all your data and information from anywhere. Connect multiple devices to use Zenyora seamlessly.',
                  style: TextFontStyle.textStyle14c0C0C26Poppins400.copyWith(
                    color:
                        provider.isDarkMode
                            ? Colors.white
                            : const Color(0xFF4E576A),
                  ),
                ),

                UIHelper.verticalSpace(16.h),
                Divider(color: const Color(0xFFDFE3E8), thickness: 1.w),
                UIHelper.verticalSpace(16.h),
                Text(
                  'Language',
                  style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                    color:
                        provider.isDarkMode
                            ? Colors.white
                            : const Color(0xFF161C24),
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                UIHelper.verticalSpace(10.h),
                Text(
                  'Customize your language and region',
                  style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                    color:
                        provider.isDarkMode
                            ? Colors.white
                            : const Color(0xFF161C24),
                  ),
                ),
                UIHelper.verticalSpace(10.h),
/* 
                CustomDropdownWidget(
                  isDarkMode: provider.isDarkMode,
                  items: languageList,
                  value: selectedLanguage,
                  hintText: 'Select Language',
                  onChanged: (val) {
                    setState(() {
                      selectedLanguage = val!;
                    });
                  },
                ),
 */

                UIHelper.verticalSpace(24.h),
                CustomGradiantButton(
                  buttonName: "Save Details",
                  onPressed: () {
                    NavigationService.goBack;
                  },
                ),
                /*  Row(
                  spacing: 10.w,
                  children: [
                    Expanded(
                      child: CustomOutlinedButton(
                        text: "Cancel",
                        onPressed: () {},
                      ),
                    ),
                    Expanded(
                      child: CustomGradiantButton(
                        buttonName: "Save Details",
                        onPressed: () {},
                      ),
                    ),
                  ],
                ), */
              ],
            ),
          ),
        );
      },
    );
  }
}
