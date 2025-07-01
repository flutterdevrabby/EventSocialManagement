import 'package:collegepark50_app/common_widgets/custom_appbar.dart';
import 'package:collegepark50_app/common_widgets/custom_gradiant_button.dart';
import 'package:collegepark50_app/common_widgets/custom_text_form_field.dart';
import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/gen/colors.gen.dart';
import 'package:collegepark50_app/helpers/navigation_service.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../common_widgets/custom_drop_down_button.dart';
import '../../provider/theme_provider.dart';

class ManageAccountScreen extends StatefulWidget {
  const ManageAccountScreen({super.key});

  @override
  State<ManageAccountScreen> createState() => _ManageAccountScreenState();
}

class _ManageAccountScreenState extends State<ManageAccountScreen> {
  final TextEditingController _firstNameControler = TextEditingController();
  final TextEditingController _lastNameControler = TextEditingController();
  final TextEditingController _emailControler = TextEditingController();

  final TextEditingController _professionControler = TextEditingController();
  final TextEditingController _addressControler = TextEditingController();

  List<String> genderList = ["Male", "Female", "Others"];
  List<String> countryList = ["Bangladesh", "United States", "United Kingdom"];
  List<String> ageList = List.generate(100, (index) => (index + 1).toString());

  String? selectedGender;
  String? selectedCountry;
  String? selectedAge;

  @override
  void dispose() {
    _firstNameControler.dispose();
    _lastNameControler.dispose();
    _emailControler.dispose();
    _professionControler.dispose();
    _addressControler.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          appBar: CustomAppBar(
            isDarkMode: provider.isDarkMode,
            titleText: 'Manage Account',
            automaticallyImplyLeading: true,
            centerTitle: false,
          ),

          body: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  spacing: 10.w,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // First Name Controller
                    Expanded(
                      child: Text(
                        'First Name',
                        style: TextFontStyle.textStyle14c000000Poppins500
                            .copyWith(
                              color:
                                  provider.isDarkMode
                                      ? Colors.white
                                      : const Color(0xFF161C24),
                              fontWeight: FontWeight.w900,
                            ),
                      ),
                    ),
                    // Last Name Controller
                    Expanded(
                      child: Text(
                        'Last Name',
                        style: TextFontStyle.textStyle14c000000Poppins500
                            .copyWith(
                              color:
                                  provider.isDarkMode
                                      ? Colors.white
                                      : const Color(0xFF161C24),
                              fontWeight: FontWeight.w900,
                            ),
                      ),
                    ),
                  ],
                ),
                UIHelper.verticalSpace(8.h),
                Row(
                  spacing: 10.w,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // First Name Controller
                    Expanded(
                      child: CustomTextFormField(
                        style: TextFontStyle.textStyle11c94969Poppins400
                            .copyWith(
                              color:
                                  provider.isDarkMode
                                      ? Colors.white
                                      : const Color(0xFF161C24),
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w500,
                            ),
                        fillColor:
                            provider.isDarkMode
                                ? Colors.black
                                : AppColors.cFFFFFF,
                        filled: true,
                        hintText: "Enter your First Name",
                        controller: _firstNameControler,
                        border: OutlineInputBorder(
                          borderSide: BorderSide(
                            width: 1.5.w,
                            color: const Color(0xFFC4CDD5),
                          ),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                      ),
                    ),
                    Expanded(
                      child: CustomTextFormField(
                        style: TextFontStyle.textStyle11c94969Poppins400
                            .copyWith(
                              color:
                                  provider.isDarkMode
                                      ? Colors.white
                                      : const Color(0xFF161C24),
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w500,
                            ),
                        fillColor:
                            provider.isDarkMode
                                ? Colors.black
                                : AppColors.cFFFFFF,
                        filled: true,
                        hintText: "Enter your Last Name",
                        controller: _lastNameControler,
                        border: OutlineInputBorder(
                          borderSide: BorderSide(
                            width: 1.5.w,
                            color: const Color(0xFFC4CDD5),
                          ),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                      ),
                    ),
                  ],
                ),

                UIHelper.verticalSpace(8.h),
                // Email Controller
                Text(
                  'Email',
                  style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                    color:
                        provider.isDarkMode
                            ? Colors.white
                            : const Color(0xFF161C24),
                    fontWeight: FontWeight.w900,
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
                  hintText: "Enter your email here",
                  controller: _emailControler,
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1.5.w,
                      color: const Color(0xFFC4CDD5),
                    ),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),

                UIHelper.verticalSpace(8.h),
                // Profession Controller
                Text(
                  'Profession',
                  style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                    color:
                        provider.isDarkMode
                            ? Colors.white
                            : const Color(0xFF161C24),
                    fontWeight: FontWeight.w900,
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
                  hintText: "Select your profession",
                  controller: _professionControler,
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1.5.w,
                      color: const Color(0xFFC4CDD5),
                    ),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),

                // Gender Controller
                UIHelper.verticalSpace(8.h),
                Text(
                  'Gender',
                  style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                    color:
                        provider.isDarkMode
                            ? Colors.white
                            : const Color(0xFF161C24),
                    fontWeight: FontWeight.w900,
                  ),
                ),
                UIHelper.verticalSpace(8.h),

                CustomDropdownWidget(
                  isDarkMode: provider.isDarkMode,
                  items: genderList,
                  value: selectedGender,
                  hintText: 'Select Gender',
                  onChanged: (val) {
                    setState(() {
                      selectedGender = val!;
                    });
                  },
                ),

                // Country Controller
                UIHelper.verticalSpace(8.h),
                Text(
                  'Country',
                  style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                    color:
                        provider.isDarkMode
                            ? Colors.white
                            : const Color(0xFF161C24),
                    fontWeight: FontWeight.w900,
                  ),
                ),
                UIHelper.verticalSpace(8.h),
                CustomDropdownWidget(
                  isDarkMode: provider.isDarkMode,
                  items: countryList,
                  value: selectedCountry,
                  hintText: 'Select Country',
                  onChanged: (val) {
                    setState(() {
                      selectedCountry = val!;
                    });
                  },
                ),

                // Country Controller
                UIHelper.verticalSpace(8.h),
                Text(
                  'Age',
                  style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                    color:
                        provider.isDarkMode
                            ? Colors.white
                            : const Color(0xFF161C24),
                    fontWeight: FontWeight.w900,
                  ),
                ),
                UIHelper.verticalSpace(8.h),
                CustomDropdownWidget(
                  isDarkMode: provider.isDarkMode,
                  items: ageList,
                  value: selectedAge,
                  hintText: 'Select Age',
                  onChanged: (val) {
                    setState(() {
                      selectedAge = val!;
                    });
                  },
                ),

                UIHelper.verticalSpace(8.h),
                // Address Controller
                Text(
                  'Address',
                  style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                    color:
                        provider.isDarkMode
                            ? Colors.white
                            : const Color(0xFF161C24),
                    fontWeight: FontWeight.w900,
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

                UIHelper.verticalSpace(24.h),
                CustomGradiantButton(
                  buttonName: "Save Details",
                  onPressed: () {
                    NavigationService.goBack;
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
