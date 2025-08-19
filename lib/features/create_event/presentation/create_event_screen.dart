import 'dart:developer';

import 'package:collegepark50_app/common_widgets/custom_appbar.dart';
import 'package:collegepark50_app/common_widgets/custom_date_picker_widget.dart';
import 'package:collegepark50_app/common_widgets/custom_gradiant_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../common_widgets/custom_drop_down_button.dart';
import '../../../common_widgets/custom_text_form_field.dart';
import '../../../common_widgets/custom_time_picker_widget.dart';
import '../../../constants/text_font_style.dart';
import '../../../helpers/ui_helpers.dart';
import '../../../provider/theme_provider.dart';
import '../widgets/choose_image_border_widget.dart';
import '../widgets/date_picker_widget.dart';
import '../widgets/time_picker_widget.dart';

class CreateEventScreen extends StatefulWidget {
  const CreateEventScreen({super.key});

  @override
  State<CreateEventScreen> createState() => _CreateEventScreenState();
}

class _CreateEventScreenState extends State<CreateEventScreen> {
  List<String> timeZoneList = ["GMT(+1)", "GMT(+2)", "GMT(+3)"];
  String? selectedtimeZone;

  final _formKey = GlobalKey<FormState>();

  final TextEditingController _startDateControler = TextEditingController();
  final TextEditingController _endDateControler = TextEditingController();

  final TextEditingController _startTimeControler = TextEditingController();
  final TextEditingController _endTimeControler = TextEditingController();

  bool isAllDay = false;
  int allDayIndex = 0;

  // Example API response
  List<String> statusList = ["Going Live", "Pending", "Canceled", "Completed"];

  // Selected value
  String? selectedStatus;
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
            child: Form(
              key: _formKey,
              autovalidateMode: AutovalidateMode.onUnfocus,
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
                    isDarkMode: provider.isDarkMode,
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
                    isDarkMode: provider.isDarkMode,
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

                  // Start Date and Start Time
                  Row(
                    spacing: 10.w,
                    children: [
                      Expanded(
                        child: DatePickerWidget(
                          isDarkMode: provider.isDarkMode,
                          onTap: () async {
                            String? date =
                                await CustomDatePickerHelper.pickDate(
                                  context: context,
                                );
                            if (date != null) {
                              setState(() {
                                _startDateControler.text = date;
                              });
                            }
                          },
                          dateControler: _startDateControler,
                          title: 'Start Date',
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please select Start Date';
                            }
                            return null;
                          },
                        ),
                      ),
                      Expanded(
                        child: TimePickerWidget(
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please select Start Time';
                            }
                            return null;
                          },
                          isDarkMode: provider.isDarkMode,
                          onTap: () async {
                            String? time =
                                await CustomTimePickerHelper.pickTime(
                                  context: context,
                                );
                            if (time != null) {
                              setState(() {
                                _startTimeControler.text = time;
                              });
                            }
                          },
                          title: 'Start Time',
                          timeController: _startTimeControler,
                        ),
                      ),
                    ],
                  ),

                  UIHelper.verticalSpace(8.h),

                  // End Date and End Time
                  Row(
                    spacing: 10.w,
                    children: [
                      Expanded(
                        child: DatePickerWidget(
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please select End Date';
                            }

                            return null;
                          },
                          isDarkMode: provider.isDarkMode,
                          onTap: () async {
                            String? date =
                                await CustomDatePickerHelper.pickDate(
                                  context: context,
                                );
                            if (date != null) {
                              setState(() {
                                _endDateControler.text = date;
                              });
                            }
                          },
                          dateControler: _endDateControler,
                          title: 'End Date',
                        ),
                      ),
                      Expanded(
                        child: TimePickerWidget(
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please select End Time';
                            }
                            return null;
                          },
                          isDarkMode: provider.isDarkMode,
                          onTap: () async {
                            String? time =
                                await CustomTimePickerHelper.pickTime(
                                  context: context,
                                );
                            if (time != null) {
                              setState(() {
                                _endTimeControler.text = time;
                              });
                            }
                          },
                          title: 'End Time',
                          timeController: _endTimeControler,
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

                  Row(
                    spacing: 10.w,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CustomDropDownButtonWidget(
                        isDarkMode: provider.isDarkMode,
                        items: timeZoneList,
                        selectedValue: selectedtimeZone,
                        hintText: 'Select your Time Zone',
                        onChanged: (val) {
                          setState(() {
                            selectedtimeZone = val;
                          });
                        },
                      ),

                      /* Expanded(
                        flex: 2,
                       /*  child: CustomDropdownWidget(
                          isDarkMode: provider.isDarkMode,
                          items: timeZoneList,
                          value: selectedtimeZone,
                          hintText: 'Select your Time Zone',
                          onChanged: (val) {
                            setState(() {
                              selectedtimeZone = val!;
                            });
                          },
                        ), */
                      ), */
                      Flexible(
                        child: Container(
                          /*  padding: EdgeInsets.symmetric(
                            horizontal: 10.w,
                            vertical: 5.h,
                          ), */
                          decoration: BoxDecoration(
                            color:
                                provider.isDarkMode
                                    ? Colors.black
                                    : const Color(0xFFF1F1F1),
                            borderRadius: BorderRadius.circular(8.r),
                            border: Border.all(
                              color: const Color(0xFFC4CDD5),
                              width: 1.5.w,
                            ),
                          ),
                          child: Row(
                            children: [
                              Checkbox(
                                value: isAllDay,
                                onChanged: (value) {
                                  setState(() {
                                    isAllDay = value!;
                                    isAllDay
                                        ? allDayIndex = 1
                                        : allDayIndex = 0;
                                  });
                                },
                              ),
                              Expanded(
                                child: Text(
                                  "All Day Event",
                                  overflow: TextOverflow.ellipsis,
                                  style: TextFontStyle
                                      .textStyle14c000000Poppins500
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
                        ),
                      ),
                    ],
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

                  ChooseImageBorderWidget(onTap: () {}),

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
                    isDarkMode: provider.isDarkMode,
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
                  //
                  Text(
                    'Event Status',
                    style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                      color: const Color(0xFF161C24),
                      fontWeight: FontWeight.w900,
                      fontSize: 20.sp,
                    ),
                  ),
                  UIHelper.verticalSpace(16.h),
                  Divider(color: const Color(0xFFDFE3E8), thickness: 1.w),
                  UIHelper.verticalSpace(16.h),

                  SizedBox(
                    height: 40.h,
                    child: ListView.builder(
                      padding: EdgeInsets.all(16),
                      itemCount: statusList.length,
                      itemBuilder: (context, index) {
                        String status = statusList[index];
                        bool isSelected = status == selectedStatus;

                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedStatus = status;
                            });
                          },
                          child: Container(
                            margin: EdgeInsets.only(bottom: 12),
                            padding: EdgeInsets.symmetric(
                              vertical: 16,
                              horizontal: 20,
                            ),
                            decoration: BoxDecoration(
                              color:
                                  isSelected
                                      ? Colors.green.withOpacity(0.2)
                                      : Colors.white,
                              border: Border.all(
                                color: isSelected ? Colors.green : Colors.grey,
                                width: 1.5,
                              ),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  isSelected
                                      ? Icons.radio_button_checked
                                      : Icons.radio_button_unchecked,
                                  color:
                                      isSelected ? Colors.green : Colors.grey,
                                ),
                                SizedBox(width: 12),
                                Text(
                                  status,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight:
                                        isSelected
                                            ? FontWeight.bold
                                            : FontWeight.normal,
                                    color:
                                        isSelected
                                            ? Colors.green[800]
                                            : Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  CustomGradiantButton(
                    buttonName: "Save & Next",
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        // Handle form submission
                        log("Form is valid, proceed to next step");
                      } else {
                        log("Form is invalid, please check the fields");
                      }
                      /*  NavigationService.navigateTo(
                        Routes.venueDetailsLocationScreen,
                      ); */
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
          ),
        );
      },
    );
  }
}
