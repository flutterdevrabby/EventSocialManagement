import 'package:collegepark50_app/common_widgets/custom_appbar.dart';
import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/helpers/navigation_service.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../common_widgets/custom_drop_down_button.dart';
import '../../common_widgets/custom_gradiant_button.dart';
import '../../common_widgets/custom_text_form_field.dart';
import '../../gen/colors.gen.dart';
import '../../provider/theme_provider.dart';

class LocationPreferencesScreen extends StatefulWidget {
  const LocationPreferencesScreen({super.key});

  @override
  State<LocationPreferencesScreen> createState() =>
      _LocationPreferencesScreenState();
}

class _LocationPreferencesScreenState extends State<LocationPreferencesScreen> {
  List<String> cityList = [
    "New York City",
    "Los Angeles",
    "Chicago",
    "Houston",
    "Phoenix",
    "Philadelphia",
    "San Atonio",
    "San Diego",
    "Dallas",
    "San Jose",
  ];
  List<String> stateList = [
    "New York",
    "California",
    "Illinois",
    "Texas",
    "Ariona",
    "Pennsylvania",
    "Texas",
    "California",
    "Texas",
    "California",
  ];
  final TextEditingController _addressControler = TextEditingController();

  final TextEditingController _zipControler = TextEditingController();

  String? selectedCity;
  String? selectedState;

  bool isOn = false;

  @override
  void dispose() {
    _addressControler.dispose();

    _zipControler.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          appBar: CustomAppBar(
            automaticallyImplyLeading: true,
            centerTitle: false,
            titleText: "Location Preferences",
            isDarkMode: provider.isDarkMode,
          ),

          body: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Location Preferences',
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
                  'Easily link your favorite social media platforms to enhance your experience. ',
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
                  'Address',
                  style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                    color:
                        provider.isDarkMode
                            ? Colors.white
                            : const Color(0xFF161C24),
                    fontWeight: FontWeight.w700,
                  ),
                ),
                UIHelper.verticalSpace(8.h),
                CustomTextFormField(
                  filled: true,
                  style: TextFontStyle.textStyle11c94969Poppins400.copyWith(
                    color:
                        provider.isDarkMode
                            ? Colors.white
                            : const Color(0xFF161C24),
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  fillColor:
                      provider.isDarkMode ? Colors.black : AppColors.cFFFFFF,
                  hintText: "Write your address",
                  controller: _addressControler,
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1.5.w,
                      color: const Color(0xFFC4CDD5),
                    ),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
                UIHelper.verticalSpace(8.h),

                Text(
                  'City',
                  style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                    color:
                        provider.isDarkMode
                            ? Colors.white
                            : const Color(0xFF161C24),
                    fontWeight: FontWeight.w700,
                  ),
                ),
                UIHelper.verticalSpace(8.h),
                CustomDropdownWidget(
                  isDarkMode: provider.isDarkMode,
                  items: cityList,
                  value: selectedCity,
                  hintText: 'Select City',
                  onChanged: (val) {
                    setState(() {
                      selectedCity = val!;
                    });
                  },
                ),

                UIHelper.verticalSpace(8.h),
                Text(
                  'State',
                  style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                    color:
                        provider.isDarkMode
                            ? Colors.white
                            : const Color(0xFF161C24),
                    fontWeight: FontWeight.w700,
                  ),
                ),
                UIHelper.verticalSpace(10.h),
                CustomDropdownWidget(
                  isDarkMode: provider.isDarkMode,
                  items: stateList,
                  value: selectedState,
                  hintText: 'Select State',
                  onChanged: (val) {
                    setState(() {
                      selectedState = val!;
                    });
                  },
                ),

                UIHelper.verticalSpace(8.h),

                Text(
                  'Zip',
                  style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                    color:
                        provider.isDarkMode
                            ? Colors.white
                            : const Color(0xFF161C24),
                    fontWeight: FontWeight.w700,
                  ),
                ),
                UIHelper.verticalSpace(8.h),
                CustomTextFormField(
                  style: TextFontStyle.textStyle11c94969Poppins400.copyWith(
                    color:
                        provider.isDarkMode
                            ? Colors.white
                            : const Color(0xFF161C24),
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  fillColor:
                      provider.isDarkMode ? Colors.black : AppColors.cFFFFFF,
                  filled: true,
                  hintText: "Zip Code",
                  controller: _zipControler,
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1.5.w,
                      color: const Color(0xFFC4CDD5),
                    ),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),

                UIHelper.verticalSpace(24.h),

                CustomGradiantButton(
                  buttonName: "Save Details",
                  onPressed: () {
                    NavigationService.goBack;
                  },
                ),
                /* Row(
                  spacing: 10.w,
                  children: [
                    Expanded(
                      child: CustomOutlinedButton(
                        text: "Cancel",
                        onPressed: () {},
                      ),
                    ),
                    Expanded(
                      child: 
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
