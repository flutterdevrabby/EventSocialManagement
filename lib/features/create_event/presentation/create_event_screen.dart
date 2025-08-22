import 'dart:developer';
import 'dart:io';

import 'package:collegepark50_app/common_widgets/custom_appbar.dart';
import 'package:collegepark50_app/common_widgets/custom_date_picker_widget.dart';
import 'package:collegepark50_app/common_widgets/custom_gradiant_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../../../common_widgets/custom_drop_down_button.dart';
import '../../../common_widgets/custom_text_form_field.dart';
import '../../../common_widgets/custom_time_picker_widget.dart';
import '../../../constants/text_font_style.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/navigation_service.dart';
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
  List<String> timeZoneList = [
   "UTC",
  ];
  String? selectedtimeZone;

  final _formKey = GlobalKey<FormState>();

  final TextEditingController _eventTitleControler = TextEditingController();
  final TextEditingController _eventDescriptionControler =
      TextEditingController();
  final TextEditingController _hashTagControler = TextEditingController();

  final TextEditingController _startDateControler = TextEditingController();
  final TextEditingController _endDateControler = TextEditingController();

  final TextEditingController _startTimeControler = TextEditingController();
  final TextEditingController _endTimeControler = TextEditingController();

  bool isAllDay = false;
  int allDayIndex = 0;

  // Example
  List<String> statusList = ["Going Live", "Pending", "Canceled", "Completed"];
  // Selected value
  String? selectedStatus;

  File? selectedImage;

  List<String> hashtags = [];

  @override
  void dispose() {
    super.dispose();
    _eventTitleControler.dispose();
    _eventDescriptionControler.dispose();
    _startDateControler.dispose();
    _endDateControler.dispose();
    _startTimeControler.dispose();
    _endTimeControler.dispose();
    _hashTagControler.dispose();
  }

  @override
  void initState() {
    super.initState();

    _hashTagControler.addListener(() {
      String text = _hashTagControler.text;
      int cursorPos = _hashTagControler.selection.baseOffset;

      if (text.isNotEmpty && cursorPos > 0) {
        // jodi latest typed char ho "#"
        if (text[cursorPos - 1] == "#") {
          // ager character check
          if (cursorPos > 1 && text[cursorPos - 2] != " ") {
            // auto space insert
            text =
                text.substring(0, cursorPos - 1) +
                " #" +
                text.substring(cursorPos);

            _hashTagControler.value = TextEditingValue(
              text: text,
              selection: TextSelection.collapsed(offset: cursorPos + 1),
            );
          }
        }
      }
    });
  }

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
                    controller: _eventTitleControler,
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1.5.w,
                        color: const Color(0xFFC4CDD5),
                      ),
                      borderRadius: BorderRadius.circular(8.r),
                    ),

                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter event title';
                      }
                      return null;
                    },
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
                    controller: _eventDescriptionControler,
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1.5.w,
                        color: const Color(0xFFC4CDD5),
                      ),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter event description';
                      }
                      return null;
                    },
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

                      Flexible(
                        child: Container(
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
                                activeColor: Colors.black,
                                focusColor: Colors.amber,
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

                  ChooseImageBorderWidget(
                    onTap: () async {
                      // Implement image selection logic here
                      // For example, using image_picker package
                      final pickedFile = await ImagePicker().pickImage(
                        source: ImageSource.gallery,
                      );
                      if (pickedFile != null) {
                        setState(() {
                          selectedImage = File(pickedFile.path);
                        });
                      }
                    },
                    image: selectedImage,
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
                    onFieldSubmitted: (value) {
                      final tag = value.trim();

                      if (tag.isNotEmpty && !hashtags.contains(tag)) {
                        setState(() {
                          hashtags.add(tag);
                        });
                      }

                      _hashTagControler.clear(); // clear input after adding
                    },
                    textInputAction: TextInputAction.done,
                    isDarkMode: provider.isDarkMode,
                    filled: true,
                    hintText: "Type here to find tags",
                    controller: _hashTagControler,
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

                 /*  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 10.w,
                      crossAxisSpacing: 10.w,
                      childAspectRatio: 2.5,
                    ),
                    itemCount: statusList.length,
                    itemBuilder: (context, index) {
                      String status = statusList[index];
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedStatus = status;
                          });
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 8),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color:
                                  selectedStatus == status
                                      ? Colors.blue
                                      : Colors.grey.shade400,
                            ),
                            borderRadius: BorderRadius.circular(12),
                            color:
                                selectedStatus == status
                                    ? Colors.blue.withValues(alpha: 0.1)
                                    : Colors.white,
                          ),
                          child: Row(
                            children: [
                              Radio<String>(
                                value: status,
                                groupValue: selectedStatus,
                                onChanged: (value) {
                                  setState(() {
                                    selectedStatus = value;
                                  });
                                },
                              ),
                              Expanded(
                                child: Text(
                                  status,
                                  style: TextFontStyle
                                      .textStyle16c0C0C26Poppins600
                                      .copyWith(
                                        color:
                                            selectedStatus == status
                                                ? Colors.blue
                                                : Colors.black,
                                      ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ), */

                  GridView.builder(
  shrinkWrap: true,
  physics: const NeverScrollableScrollPhysics(),
  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,
    mainAxisSpacing: 10.w,
    crossAxisSpacing: 10.w,
    childAspectRatio: 2.5,
  ),
  itemCount: statusList.length,
  itemBuilder: (context, index) {
    String status = statusList[index];
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedStatus = _formatStatus(status);
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          border: Border.all(
            color: selectedStatus == _formatStatus(status)
                ? Colors.blue
                : Colors.grey.shade400,
          ),
          borderRadius: BorderRadius.circular(12),
          color: selectedStatus == _formatStatus(status)
              ? Colors.blue.withValues(alpha: 0.1)
              : Colors.white,
        ),
        child: Row(
          children: [
            Radio<String>(
              value: _formatStatus(status),
              groupValue: selectedStatus,
              onChanged: (value) {
                setState(() {
                  selectedStatus = value!;
                });
              },
            ),
            Expanded(
              child: Text(
                status, // এখানে Human-readable ফর্ম দেখাবে
                style: TextFontStyle.textStyle16c0C0C26Poppins600.copyWith(
                  color: selectedStatus == _formatStatus(status)
                      ? Colors.blue
                      : Colors.black,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  },
),



                  UIHelper.verticalSpace(24.h),

                  CustomGradiantButton(
                    buttonName: "Save & Next",
                    onPressed: () {
                      

                      log(
                        "eventTitle : ${_eventTitleControler.text.toString()}",
                      );
                      log(
                        "eventDescription : ${_eventDescriptionControler.text.toString()}",
                      );
                      log("startDate : ${_startDateControler.text.toString()}");
                      log("startTime : ${_startTimeControler.text.toString()}");
                      log("endDate : ${_endDateControler.text.toString()}");
                      log("endTime : ${_endTimeControler.text.toString()}");
                      log("TimeZone : $selectedtimeZone");
                      // int
                      log("allDayIndex : ${allDayIndex.runtimeType}");
                      log("selectedImage : $selectedImage");
                      log("hashtags : $hashtags");
                      log("selectedStatus : $selectedStatus");

                      if (!_formKey.currentState!.validate()) {
                        return;
                      }

                      // Extra validation
                      if (selectedtimeZone == null ||
                          selectedtimeZone!.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Please select Time Zone"),
                          ),
                        );
                        return;
                      }

                      if (selectedImage == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Please upload Banner Image"),
                          ),
                        );
                        return;
                      }

                      if (selectedStatus == null || selectedStatus!.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Please select Event Status"),
                          ),
                        );
                        return;
                      }

                      var data = {
                        "eventTitle": _eventTitleControler.text.toString(),
                        "eventDescription":
                            _eventDescriptionControler.text.toString(),
                        "startDate": _startDateControler.text.toString(),
                        "startTime": _startTimeControler.text.toString(),
                        "endDate": _endDateControler.text.toString(),
                        "endTime": _endTimeControler.text.toString(),
                        "timeZone": selectedtimeZone,
                        "isAllDay": allDayIndex,
                        "bannerImage": selectedImage,
                        "tag[]": ["#tag1", "#tag2"] ?? [],
                        "eventStatus": selectedStatus,
                      };

                      NavigationService.navigateToWithArgs(
                        Routes.venueDetailsLocationScreen,
                        data,
                      ); 
                    },
                  ),

                  UIHelper.verticalSpaceSemiLarge,
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // Helper function to convert "Going Live" -> "going_live"
String _formatStatus(String input) {
  return input.toLowerCase().replaceAll(" ", "_");
}
}
