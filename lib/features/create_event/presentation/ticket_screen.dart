import 'dart:developer';
import 'dart:io';

import 'package:collegepark50_app/common_widgets/custom_appbar.dart';
import 'package:collegepark50_app/common_widgets/custom_gradiant_button.dart';
import 'package:collegepark50_app/helpers/navigation_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../common_widgets/custom_date_picker_widget.dart';
import '../../../common_widgets/custom_text_form_field.dart';
import '../../../common_widgets/custom_time_picker_widget.dart';
import '../../../constants/text_font_style.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/ui_helpers.dart';
import '../../../provider/theme_provider.dart';
import '../widgets/date_picker_widget.dart';
import '../widgets/time_picker_widget.dart';

class TicketScreen extends StatefulWidget {
  final String eventTitle;
  final String eventDescription;
  final String startDate;
  final String startTime;
  final String endDate;
  final String endTime;
  final String timeZone;
  final int isAllDay;
  final File bannerImage;
  final String tag;
  final String eventStatus;
  final int selectedVenueId;
  const TicketScreen({
    super.key,
    required this.eventTitle,
    required this.eventDescription,
    required this.startDate,
    required this.startTime,
    required this.endDate,
    required this.endTime,
    required this.timeZone,
    required this.isAllDay,
    required this.bannerImage,
    required this.tag,
    required this.eventStatus,
    required this.selectedVenueId,
  });

  @override
  State<TicketScreen> createState() => _TicketScreenState();
}

class _TicketScreenState extends State<TicketScreen> {
  final TextEditingController _startDateTicketControler =
      TextEditingController();
  final TextEditingController _endDateTicketControler = TextEditingController();

  final TextEditingController _startTimeTicketControler =
      TextEditingController();
  final TextEditingController _endTimeTicketControler = TextEditingController();

  final TextEditingController _shareCapacityControler = TextEditingController();
  final TextEditingController _independentCapacityControler =
      TextEditingController();

  bool isShowDescription = false;
  int isShowDescriptionId = 0;

  bool isSharedCapacity = false;
  String isSharedCapacitytext = '';

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          appBar: CustomAppBar(
            isDarkMode: provider.isDarkMode,
            automaticallyImplyLeading: true,
            centerTitle: false,
            titleText: 'Tickets',
          ),

          body: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Event title Controller
                Text(
                  'Ticket Type',
                  style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                    color:
                        provider.isDarkMode ? Colors.white : Color(0xFF161C24),
                    fontWeight: FontWeight.w900,
                  ),
                ),
                UIHelper.verticalSpace(8.h),
                CustomTextFormField(
                  isDarkMode: provider.isDarkMode,

                  filled: true,
                  hintText: "Enter Ticket Type here",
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
                // Event Description Controller
                Text(
                  'Ticket Description',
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

                //   Show descriptio  || Hide
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Checkbox(
                      side: const BorderSide(color: Colors.black, width: 2),
                      value: isShowDescription,
                      onChanged: (value) {
                        setState(() {
                          isShowDescription = value!;

                          isShowDescription
                              ? isShowDescriptionId = 1
                              : isShowDescriptionId = 0;
                          log(
                            "isShowDescriptionId : ${isShowDescriptionId.toString()}",
                          );
                        });
                      },
                    ),

                    Text(
                      'Show description on frontend ticket form.',
                      style: TextFontStyle.textStyle14c000000Poppins500
                          .copyWith(
                            color:
                                provider.isDarkMode
                                    ? Colors.white
                                    : const Color(0xFF161C24),
                            fontWeight: FontWeight.w900,
                          ),
                    ),
                  ],
                ),

                UIHelper.verticalSpace(16.h),
                // Start Date and Start Time
                Row(
                  spacing: 10.w,
                  children: [
                    Expanded(
                      child: DatePickerWidget(
                        isDarkMode: provider.isDarkMode,
                        onTap: () async {
                          String? date = await CustomDatePickerHelper.pickDate(
                            context: context,
                          );
                          if (date != null) {
                            setState(() {
                              _startDateTicketControler.text = date;
                            });
                          }
                        },
                        dateControler: _startDateTicketControler,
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
                          String? time = await CustomTimePickerHelper.pickTime(
                            context: context,
                          );
                          if (time != null) {
                            setState(() {
                              _startTimeTicketControler.text = time;
                            });
                          }
                        },
                        title: 'Start Time',
                        timeController: _startTimeTicketControler,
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
                          String? date = await CustomDatePickerHelper.pickDate(
                            context: context,
                          );
                          if (date != null) {
                            setState(() {
                              _endDateTicketControler.text = date;
                            });
                          }
                        },
                        dateControler: _endDateTicketControler,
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
                          String? time = await CustomTimePickerHelper.pickTime(
                            context: context,
                          );
                          if (time != null) {
                            setState(() {
                              _endTimeTicketControler.text = time;
                            });
                          }
                        },
                        title: 'End Time',
                        timeController: _endTimeTicketControler,
                      ),
                    ),
                  ],
                ),

                UIHelper.verticalSpace(8.h),

                // Ticker Price Controller
                Text(
                  'Ticket Price',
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
                  hintText: "\$ Enter Tiker Price, Leave blank if free ticket",
                  // controller: _firstNameControler,
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1.5.w,
                      color: const Color(0xFFC4CDD5),
                    ),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
                UIHelper.verticalSpace(8.h),

                //   Show descriptio  || Hide
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Checkbox(
                      side: const BorderSide(color: Colors.black, width: 2),
                      value: isSharedCapacity,
                      onChanged: (value) {
                        setState(() {
                          isSharedCapacity = value!;
                          isSharedCapacity
                              ? isSharedCapacitytext = "shared"
                              : isSharedCapacitytext = '';
                          log(
                            "isSharedCapacity : ${isSharedCapacitytext.toString()}",
                          );
                        });
                      },
                    ),

                    Text(
                      'Share capacity with other tickets',
                      style: TextFontStyle.textStyle14c000000Poppins500
                          .copyWith(
                            color:
                                provider.isDarkMode
                                    ? Colors.white
                                    : const Color(0xFF161C24),
                            fontWeight: FontWeight.w900,
                          ),
                    ),
                  ],
                ),

                /// Selection Seat
                UIHelper.verticalSpace(8.h),
                Text(
                  'Share Capacity',
                  style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                    color:
                        provider.isDarkMode ? Colors.white : Color(0xFF161C24),
                    fontWeight: FontWeight.w900,
                  ),
                ),
                UIHelper.verticalSpace(8.h),
                CustomTextFormField(
                  isDarkMode: provider.isDarkMode,
                  filled: true,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  hintText: "Enter Capacity",
                  controller: _shareCapacityControler,
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1.5.w,
                      color: const Color(0xFFC4CDD5),
                    ),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),

                isSharedCapacity
                    ? SizedBox.shrink()
                    : UIHelper.verticalSpace(8.h),
                isSharedCapacity
                    ? SizedBox.shrink()
                    : Text(
                      'Independent Capacity',
                      style: TextFontStyle.textStyle14c000000Poppins500
                          .copyWith(
                            color:
                                provider.isDarkMode
                                    ? Colors.white
                                    : const Color(0xFF161C24),
                            fontWeight: FontWeight.w900,
                          ),
                    ),
                isSharedCapacity
                    ? SizedBox.shrink()
                    : UIHelper.verticalSpace(8.h),

                isSharedCapacity
                    ? SizedBox.shrink()
                    : CustomTextFormField(
                      keyboardType: TextInputType.number,
                      isDarkMode: provider.isDarkMode,
                      filled: true,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      hintText: "Enter Capacity",
                      controller: _independentCapacityControler,
                      border: OutlineInputBorder(
                        borderSide: BorderSide(
                          width: 1.5.w,
                          color: const Color(0xFFC4CDD5),
                        ),
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                UIHelper.verticalSpace(20.h),
                CustomGradiantButton(
                  buttonName: "Save & Next",
                  onPressed: () {
                    NavigationService.navigateTo(Routes.othersScreen);
                  },
                ),

                UIHelper.verticalSpaceSemiLarge,
              ],
            ),
          ),
        );
      },
    );
  }
}
