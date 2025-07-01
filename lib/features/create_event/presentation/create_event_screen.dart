import 'dart:developer';

import 'package:collegepark50_app/common_widgets/custom_appbar.dart';
import 'package:collegepark50_app/common_widgets/custom_gradiant_button.dart';
import 'package:collegepark50_app/helpers/navigation_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../common_widgets/custom_drop_down_button.dart';
import '../../../common_widgets/custom_text_form_field.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/colors.gen.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/ui_helpers.dart';
import '../../../provider/theme_provider.dart';
import '../widgets/choose_image_border_widget.dart';

class CreateEventScreen extends StatefulWidget {
  const CreateEventScreen({super.key});

  @override
  State<CreateEventScreen> createState() => _CreateEventScreenState();
}

class _CreateEventScreenState extends State<CreateEventScreen> {
  List<String> timeZoneList = ["GMT(+1)", "GMT(+2)", "GMT(+2)"];
  String? selectedtimeZone;
  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          appBar: CustomAppBar(
            isDarkMode: provider.isDarkMode,
            automaticallyImplyLeading: true,
            centerTitle: false,
            titleText: 'Add New Event',
          ),

          body: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Event title Controller
                Text(
                  'Event Title',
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
                  hintText: "Enter event title here",
                  //controller: _emailControler,
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1.5.w,
                      color: const Color(0xFFC4CDD5),
                    ),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),

                UIHelper.verticalSpace(8.h),
                // Event Description Controller
                Text(
                  'Event Description',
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
                  maxLines: 5,
                  hintText: "Type here",
                  //controller: _emailControler,
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1.5.w,
                      color: const Color(0xFFC4CDD5),
                    ),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),

                UIHelper.verticalSpace(16.h),

                Text(
                  'Event Time & Date',
                  style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                    color:
                        provider.isDarkMode
                            ? Colors.white
                            : const Color(0xFF161C24),
                    fontWeight: FontWeight.w900,
                  ),
                ),

                UIHelper.verticalSpace(16.h),
                Divider(color: const Color(0xFFDFE3E8), thickness: 1.w),

                UIHelper.verticalSpace(16.h),

                //  Start Date and Start TIme
                Row(
                  spacing: 10.w,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // First Name Controller
                    Expanded(
                      child: Text(
                        'Start Date',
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
                        'Start Time',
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
                        readOnly: true,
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
                        hintText: "DD - MM - YYYY",
                        suffixIcon: InkWell(
                          onTap: () async {
                            DateTime? pickedDate = await showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime(1950),
                              //DateTime.now() - not to allow to choose before today.
                              lastDate: DateTime(2100),
                            );

                            if (pickedDate != null) {
                              /* String formattedDate = DateFormat(
                                'yyyy-MM-dd',
                              ).format(pickedDate);
                            
                              setState(() {
                                /*   dateInput.text =
                            formattedDate; */ //set output date to TextField value.
                              }); */
                            } else {}
                          },
                          child: Icon(
                            Icons.calendar_month,
                            color:
                                provider.isDarkMode
                                    ? Colors.white
                                    : Colors.black,
                          ),
                        ),
                        // controller: _firstNameControler,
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
                        readOnly: true,
                        hintText: "HH - MM",
                        suffixIcon: InkWell(
                          onTap: () {},
                          child: Icon(
                            Icons.timer,
                            color:
                                provider.isDarkMode
                                    ? Colors.white
                                    : Colors.black,
                          ),
                        ),
                        // controller: _lastNameControler,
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
                //  End Date and End TIme
                Row(
                  spacing: 10.w,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // First Name Controller
                    Expanded(
                      child: Text(
                        'End Date',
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
                        'End Time',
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
                        readOnly: true,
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
                        hintText: "DD - MM - YYYY",
                        suffixIcon: InkWell(
                          onTap: () async {
                            DateTime? pickedDate = await showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime(1950),
                              //DateTime.now() - not to allow to choose before today.
                              lastDate: DateTime(2100),
                            );

                            if (pickedDate != null) {
                              /*   print(
                                pickedDate,
                              ); //pickedDate output format => 2021-03-10 00:00:00.000
                              String formattedDate = DateFormat(
                                'yyyy-MM-dd',
                              ).format(pickedDate);
                              print(
                                formattedDate,
                              ); //formatted date output using intl package =>  2021-03-16
                              setState(() {
                                /*  dateInput.text =
                            formattedDate; */ //set output date to TextField value.
                              }); */
                            } else {}
                          },
                          child: Icon(
                            Icons.calendar_month,
                            color:
                                provider.isDarkMode
                                    ? Colors.white
                                    : Colors.black,
                          ),
                        ),
                        // controller: _firstNameControler,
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
                        readOnly: true,
                        hintText: "HH - MM",
                        suffixIcon: InkWell(
                          onTap: () {},
                          child: Icon(
                            Icons.timer,
                            color:
                                provider.isDarkMode
                                    ? Colors.white
                                    : Colors.black,
                          ),
                        ),
                        // controller: _lastNameControler,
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

                Text(
                  'Time Zone',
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
                  items: timeZoneList,
                  value: selectedtimeZone,
                  hintText: 'Select Time Zone',
                  onChanged: (val) {
                    setState(() {
                      selectedtimeZone = val!;
                    });
                  },
                ),
                UIHelper.verticalSpace(16.h),

                Text(
                  'Event Banner',
                  style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                    color:
                        provider.isDarkMode
                            ? Colors.white
                            : const Color(0xFF161C24),
                    fontWeight: FontWeight.w900,
                    fontSize: 20.sp,
                  ),
                ),
                Divider(color: const Color(0xFFDFE3E8), thickness: 1.w),
                UIHelper.verticalSpace(16.h),

                ChooseImageBorderWidget(
                  onTap: () {
                    log("HIt me");
                  },
                ),

                UIHelper.verticalSpace(16.h),

                Text(
                  'Event Tags',
                  style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                    color:
                        provider.isDarkMode
                            ? Colors.white
                            : const Color(0xFF161C24),
                    fontWeight: FontWeight.w900,
                    fontSize: 20.sp,
                  ),
                ),
                UIHelper.verticalSpace(16.h),
                Divider(color: const Color(0xFFDFE3E8), thickness: 1.w),
                UIHelper.verticalSpace(16.h),
                Text(
                  'Search from existing Tag',
                  style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                    color:
                        provider.isDarkMode
                            ? Colors.white
                            : const Color(0xFF161C24),
                    fontWeight: FontWeight.w900,
                    fontSize: 20.sp,
                  ),
                ),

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
                  hintText: "Type here to find tags",
                  //controller: _emailControler,
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1.5.w,
                      color: const Color(0xFFC4CDD5),
                    ),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),

                UIHelper.verticalSpace(16.h),

                /*   Text(
                  'Event Status',
                  style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                    color: const Color(0xFF161C24),
                    fontWeight: FontWeight.w900,
                    fontSize: 20.sp,
                  ),
                ),
                UIHelper.verticalSpace(16.h), */
                Divider(color: const Color(0xFFDFE3E8), thickness: 1.w),
                UIHelper.verticalSpace(16.h),
                CustomGradiantButton(
                  buttonName: "Save & Next",
                  onPressed: () {
                    NavigationService.navigateTo(
                      Routes.venueDetailsLocationScreen,
                    );
                  },
                ),
                /*   Row(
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
                        buttonName: "Save & Next",
                        onPressed: () {
                          NavigationService.navigateTo(
                            Routes.venueDetailsLocationScreen,
                          );
                        },
                      ),
                    ),
                  ],
                ), */
                UIHelper.verticalSpaceSemiLarge,
              ],
            ),
          ),
        );
      },
    );
  }
}
