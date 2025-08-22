import 'dart:developer';
import 'dart:io';

import 'package:collegepark50_app/common_widgets/custom_appbar.dart';
import 'package:collegepark50_app/common_widgets/custom_gradiant_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../common_widgets/custom_date_picker_widget.dart';
import '../../../common_widgets/custom_text_form_field.dart';
import '../../../common_widgets/custom_time_picker_widget.dart';
import '../../../constants/text_font_style.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/navigation_service.dart';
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
  final int? isAllDay;
  final File bannerImage;
  final List<String>? tag;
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
  final TextEditingController _ticketTypeController = TextEditingController();
  final TextEditingController _ticketDescriptionController =
      TextEditingController();

  final TextEditingController _startDateTicketControler =
      TextEditingController();
  final TextEditingController _endDateTicketControler = TextEditingController();

  final TextEditingController _startTimeTicketControler =
      TextEditingController();
  final TextEditingController _endTimeTicketControler = TextEditingController();
  final TextEditingController _ticketPriceControler = TextEditingController();

  final TextEditingController _shareCapacityControler = TextEditingController();
  final TextEditingController _independentCapacityControler =
      TextEditingController();

  bool isShowDescription = false;
  int isShowDescriptionId = 0;

  bool isSharedCapacity = false;
  String capacityType = 'shared';

  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _ticketTypeController.dispose();
    _ticketDescriptionController.dispose();
    _startDateTicketControler.dispose();
    _endDateTicketControler.dispose();
    _startTimeTicketControler.dispose();
    _endTimeTicketControler.dispose();
    _endTimeTicketControler.dispose();
    _independentCapacityControler.dispose();
    _shareCapacityControler.dispose();
    _ticketPriceControler.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    log("eventTitle : ${widget.eventTitle}}");
    log("eventDescription : ${widget.eventDescription}");
    log("startDate : ${widget.startDate}");
    log("startTime : ${widget.startTime}");
    log("endDate : ${widget.endDate}");
    log("endTime : ${widget.endTime}");

    log("Timezone : ${widget.timeZone}");

    // int
    log("allDayIndex : ${widget.isAllDay}");
    log("bannerImage : ${widget.bannerImage}");
    log("hashtags : ${widget.tag}");
    log("eventStatus : ${widget.eventStatus}");
    log("selectedVenueId : ${widget.selectedVenueId}");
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
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Event title Controller
                  Text(
                    'Ticket Type',
                    style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                      color:
                          provider.isDarkMode
                              ? Colors.white
                              : Color(0xFF161C24),
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  UIHelper.verticalSpace(8.h),
                  CustomTextFormField(
                    isDarkMode: provider.isDarkMode,
                    filled: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Ticket Type is required';
                      }
                      return null;
                    },
                    hintText: "Enter Ticket Type here",
                    controller: _ticketTypeController,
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
                    controller: _ticketDescriptionController,
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1.5.w,
                        color: const Color(0xFFC4CDD5),
                      ),
                      borderRadius: BorderRadius.circular(8.r),
                    ),

                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Ticket description is required';
                      }
                      return null;
                    },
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
                            String? date =
                                await CustomDatePickerHelper.pickDate(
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
                            String? time =
                                await CustomTimePickerHelper.pickTime(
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
                            String? date =
                                await CustomDatePickerHelper.pickDate(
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
                            String? time =
                                await CustomTimePickerHelper.pickTime(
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
                    hintText:
                        "\$ Enter Tiker Price, Leave blank if free ticket",
                    controller: _ticketPriceControler,
                    textInputAction: TextInputAction.next,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Ticket price is required";
                      }

                      return null;
                    },
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1.5.w,
                        color: const Color(0xFFC4CDD5),
                      ),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                  UIHelper.verticalSpace(8.h),

                  //   Show description  || Hide
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Checkbox(
                        side: const BorderSide(color: Colors.black, width: 2),
                        value: isSharedCapacity,
                        onChanged: (value) {
                          setState(() {
                            isSharedCapacity = value!;

                            // Auto clear the other field
                            if (isSharedCapacity) {
                              _independentCapacityControler.clear();
                            } else {
                              _shareCapacityControler.clear();
                            }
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
                  isSharedCapacity
                      ? UIHelper.verticalSpace(8.h)
                      : SizedBox.shrink(),

                  isSharedCapacity
                      ? Text(
                        'Share Capacity',
                        style: TextFontStyle.textStyle14c000000Poppins500
                            .copyWith(
                              color:
                                  provider.isDarkMode
                                      ? Colors.white
                                      : Color(0xFF161C24),
                              fontWeight: FontWeight.w900,
                            ),
                      )
                      : SizedBox.shrink(),
                  isSharedCapacity
                      ? UIHelper.verticalSpace(8.h)
                      : SizedBox.shrink(),
                  isSharedCapacity
                      ? CustomTextFormField(
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Shared Capacity is required";
                          }

                          return null;
                        },
                        isDarkMode: provider.isDarkMode,
                        filled: true,
                        textInputAction: TextInputAction.done,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        hintText: "Enter Capacity",
                        controller: _shareCapacityControler,
                        border: OutlineInputBorder(
                          borderSide: BorderSide(
                            width: 1.5.w,
                            color: const Color(0xFFC4CDD5),
                          ),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                      )
                      : SizedBox.shrink(),

                  // Independent Capacity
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
                        /* validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Independent Capacity is required";
                          }

                          return null;
                        }, */
                        keyboardType: TextInputType.number,
                        isDarkMode: provider.isDarkMode,
                        filled: true,
                        textInputAction: TextInputAction.done,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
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
                      if (_formKey.currentState!.validate()) {
                        var data = {
                          // Event New Screeeen
                          "eventTitle": widget.eventTitle,
                          "eventDescription": widget.eventDescription,
                          "startDate": widget.startDate,
                          "startTime": widget.startTime,
                          "endDate": widget.endDate,
                          "endTime": widget.endTime,
                          "timeZone": widget.timeZone,
                          "isAllDay": widget.isAllDay,
                          "bannerImage": widget.bannerImage,
                          "tag": widget.tag ?? [],
                          "eventStatus": widget.eventStatus,

                          //  Venue Location Screen
                          "selectedVenueId": widget.selectedVenueId,

                          // Ticket Screen
                          "ticketType": _ticketTypeController.text.toString(),
                          "ticketDescription":
                              _ticketDescriptionController.text.toString(),
                          "isShowDescriptionId": isShowDescriptionId,
                          "startTicketDate":
                              _startDateTicketControler.text.toString(),
                          "startTicketTime":
                              _startTimeTicketControler.text.toString(),
                          "endTicketDate":
                              _endDateTicketControler.text.toString(),
                          "endTicketTime":
                              _endTimeTicketControler.text.toString(),
                          "ticketPrice": _ticketPriceControler.text.toString(),

                          "capacityType": capacityType,
                          "shareCapacityControler":
                              _shareCapacityControler.text.toString(),
                          "independentCapacityController":
                              _independentCapacityControler.text.toString(),
                        };

                        NavigationService.navigateToWithArgs(
                          Routes.othersScreen,
                          data,
                        );
                      }

                      log("ticket : ${_ticketTypeController.text.toString()}");
                      log(
                        "_ticketDescriptionController : ${_ticketDescriptionController.text.toString()}",
                      );
                      log(
                        "isShowDescriptionId : ${isShowDescriptionId.toString()}",
                      );
                      log(
                        "_startDateTicketControler : ${_startDateTicketControler.text.toString()}",
                      );
                      log(
                        "_startTimeTicketControler : ${_startTimeTicketControler.text.toString()}",
                      );
                      log(
                        "_endDateTicketControler : ${_endDateTicketControler.text.toString()}",
                      );
                      log(
                        "_endTimeTicketControler : ${_endTimeTicketControler.text.toString()}",
                      );
                      log(
                        "_ticketPriceControler : ${_ticketPriceControler.text.toString()}",
                      );
                      log("isSharedCapacitytext : ${capacityType.toString()}");

                      log(
                        "_shareCapacityControler : ${_shareCapacityControler.text.toString()}",
                      );
                      log(
                        "_independentCapacityControler : ${_independentCapacityControler.text.toString()}",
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
}
