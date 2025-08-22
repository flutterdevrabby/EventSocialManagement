import 'dart:developer';
import 'dart:io';

import 'package:collegepark50_app/common_widgets/custom_appbar.dart';
import 'package:collegepark50_app/common_widgets/custom_gradiant_button.dart';
import 'package:collegepark50_app/common_widgets/custom_outline_button.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/loading_helper.dart';
import 'package:collegepark50_app/helpers/navigation_service.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../common_widgets/custom_text_form_field.dart';
import '../../../constants/text_font_style.dart';
import '../../../helpers/all_routes.dart';
import '../../../networks/api_acess.dart';
import '../../../provider/theme_provider.dart';

class OthersScreen extends StatefulWidget {
  // Create New Event Data
  final String eventTitle;
  final String eventDescription;
  final String startDate;
  final String startTime;
  final String endDate;
  final String endTime;
  final String timeZone;
  final int isAllDay;
  final File bannerImage;
  final List<String>? tag;
  final String eventStatus;

  // Venue Location Id
  final int selectedVenueId;

  // Ticket Screen
  final String ticketType;
  final String ticketDescription;
  final int isShowDescriptionId;
  final String startTicketDate;
  final String startTicketTime;
  final String endTicketDate;
  final String endTicketTime;
  final String ticketPrice;
  final String capacityType;
  String? shareCapacityControler;
  String? independentCapacityController;

  OthersScreen({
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

    // Venue Location Id
    required this.selectedVenueId,

    // Ticket Screen
    required this.ticketType,
    required this.ticketDescription,
    required this.isShowDescriptionId,
    required this.startTicketDate,
    required this.startTicketTime,
    required this.endTicketDate,
    required this.endTicketTime,
    required this.ticketPrice,
    required this.capacityType,
    this.shareCapacityControler,
    this.independentCapacityController,
  });

  @override
  State<OthersScreen> createState() => _OthersScreenState();
}

class _OthersScreenState extends State<OthersScreen> {
  String? selectedOption;
  final TextEditingController _websiteControler = TextEditingController();
  final TextEditingController _skuControler = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    _websiteControler.dispose();
    _skuControler.dispose();
  }

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          appBar: CustomAppBar(
            isDarkMode: provider.isDarkMode,
            automaticallyImplyLeading: true,
            centerTitle: false,
            titleText: "Others",
          ),

          body: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Form(
              key: _formKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Event Website Link',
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
                  Text(
                    'Website link',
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
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a URL';
                      }
                      // Regular expression for URL validation
                      final RegExp urlRegex = RegExp(
                        r'^(https?:\/\/)?([\w-]+(\.[\w-]+)+)(\/[\w- ./?%&=]*)?$',
                        caseSensitive: false,
                      );
                      if (!urlRegex.hasMatch(value)) {
                        return 'Please enter a valid URL';
                      }
                      return null;
                    },
                    hintText: "Enter URL",
                    controller: _websiteControler,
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
                    'Advance',
                    style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                      color:
                          provider.isDarkMode
                              ? Colors.white
                              : const Color(0xFF161C24),
                      fontWeight: FontWeight.w900,
                      fontSize: 20.sp,
                    ),
                  ),
                  UIHelper.verticalSpace(8.h),
                  Divider(color: const Color(0xFFDFE3E8), thickness: 1.w),
                  UIHelper.verticalSpace(8.h),
                  Text(
                    'SKU',
                    style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                      color:
                          provider.isDarkMode
                              ? Colors.white
                              : const Color(0xFF161C24),
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  CustomTextFormField(
                    isDarkMode: provider.isDarkMode,
                    filled: true,
                    hintText: "Enter here your SKU",
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter SKU';
                      }
                      return null;
                    },

                    controller: _skuControler,
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1.5.w,
                        color: const Color(0xFFC4CDD5),
                      ),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                  UIHelper.verticalSpace(10.h),
                  Row(
                    spacing: 10.w,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SvgPicture.asset(Assets.icons.about),
                      Expanded(
                        child: Text(
                          "A unique identifying code for each ticket type you’re selling",

                          style: TextFontStyle.textStyle11c94969Poppins400
                              .copyWith(
                                color:
                                    provider.isDarkMode
                                        ? Colors.white
                                        : const Color(0xFF454F5B),
                                fontSize: 14.sp,
                              ),
                        ),
                      ),
                    ],
                  ),

                  UIHelper.verticalSpace(20.h),

                  Text(
                    'Attendee Collection',
                    style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                      color:
                          provider.isDarkMode
                              ? Colors.white
                              : const Color(0xFF161C24),
                      fontWeight: FontWeight.w900,
                      fontSize: 20.sp,
                    ),
                  ),
                  UIHelper.verticalSpace(8.h),
                  Divider(color: const Color(0xFFDFE3E8), thickness: 1.w),
                  UIHelper.verticalSpace(8.h),
                  Row(
                    spacing: 10.w,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SvgPicture.asset(Assets.icons.about),
                      Expanded(
                        child: Text(
                          "Select the default way to sell tickets. Enabling individual attendee collection will allow purchasers to enter a name and email dor each ticket",

                          style: TextFontStyle.textStyle11c94969Poppins400
                              .copyWith(
                                color:
                                    provider.isDarkMode
                                        ? Colors.white
                                        : const Color(0xFF454F5B),
                                fontSize: 14.sp,
                              ),
                        ),
                      ),
                    ],
                  ),
                  UIHelper.verticalSpace(8.h),

                  Column(
                    children: [
                      Row(
                        spacing: 5.w,
                        children: [
                          Radio<String>(
                            value: "none",
                            groupValue: selectedOption,
                            onChanged: (value) {
                              setState(() {
                                selectedOption = value;
                              });
                            },
                          ),

                          Text(
                            "No Individual Attendee Collection",
                            style: TextFontStyle.textStyle11c94969Poppins400
                                .copyWith(
                                  color:
                                      provider.isDarkMode
                                          ? Colors.white
                                          : const Color(0xFF454F5B),
                                  fontSize: 14.sp,
                                ),
                          ),
                        ],
                      ),

                      Row(
                        spacing: 5.w,
                        children: [
                          Radio<String>(
                            value: "optional",
                            groupValue: selectedOption,
                            onChanged: (value) {
                              setState(() {
                                selectedOption = value;
                              });
                            },
                          ),

                          Text(
                            "Allow Individual Attendee Collection",
                            style: TextFontStyle.textStyle11c94969Poppins400
                                .copyWith(
                                  color:
                                      provider.isDarkMode
                                          ? Colors.white
                                          : const Color(0xFF454F5B),
                                  fontSize: 14.sp,
                                ),
                          ),
                        ],
                      ),
                      Row(
                        spacing: 5.w,
                        children: [
                          Radio<String>(
                            value: "required",
                            groupValue: selectedOption,
                            onChanged: (value) {
                              setState(() {
                                selectedOption = value;
                              });
                            },
                          ),

                          Text(
                            "Reuire Individual Attendee Collection",
                            style: TextFontStyle.textStyle11c94969Poppins400
                                .copyWith(
                                  color:
                                      provider.isDarkMode
                                          ? Colors.white
                                          : const Color(0xFF454F5B),
                                  fontSize: 14.sp,
                                ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  CustomGradiantButton(
                    buttonName: 'Create new Event',
                    onPressed: () {
                      log("eventTitle : ${widget.eventTitle}}");
                      log("eventDescription : ${widget.eventDescription}");
                      log("startDate : ${widget.startDate}");
                      log("startTime : ${widget.startTime}");
                      log("endDate : ${widget.endDate}");
                      log("endTime : ${widget.endTime}");

                      log("Timezone : ${widget.timeZone}");

                      log("allDayIndex : ${widget.isAllDay}");
                      log("bannerImage : ${widget.bannerImage}");
                      log("hashtags : ${widget.tag}");

                      ///
                      log("selectedVenueId : ${widget.selectedVenueId}");

                      // Ticket Screen
                      log("ticketType : ${widget.ticketType}");
                      log("ticketDescription : ${widget.ticketDescription}}");
                      log(
                        "isShowDescriptionId : ${widget.isShowDescriptionId}",
                      );
                      log("startTicketDate : ${widget.startTicketDate}");
                      log("startTicketTime : ${widget.startTicketTime}");
                      log("endTicketDate : ${widget.endTicketDate}");
                      log("endTicketTime : ${widget.endTicketTime}");

                      // int
                      log("capacityType : ${widget.capacityType}");
                      log(
                        "shareCapacityControler : ${widget.shareCapacityControler}",
                      );
                      log(
                        "independentCapacityController : ${widget.independentCapacityController}",
                      );

                      final startDate = DateFormat("yyyy-MM-dd").format(
                        DateFormat("dd-MM-yyyy").parse(widget.startDate),
                      );

                      final endDate = DateFormat(
                        "yyyy-MM-dd",
                      ).format(DateFormat("dd-MM-yyyy").parse(widget.endDate));

                      // ticket
                      final startTicketDate = DateFormat("yyyy-MM-dd").format(
                        DateFormat("dd-MM-yyyy").parse(widget.startTicketDate),
                      );

                      final endTicketDate = DateFormat("yyyy-MM-dd").format(
                        DateFormat("dd-MM-yyyy").parse(widget.endTicketDate),
                      );

                      if (_formKey.currentState!.validate()) {}

                      createEventRxObj
                          .createEventRx(
                            eventTitle: widget.eventTitle,
                            eventDescription: widget.eventDescription,
                            startDate: startDate,
                            startTime: widget.startTime,
                            endDate: endDate,
                            endTime: widget.endTime,
                            timeZone: widget.timeZone,
                            isDay: widget.isAllDay,
                            bannerImage: widget.bannerImage,
                            tagList: [],
                            eventStatus: widget.eventStatus,

                            //Venue Location Screen data
                            selectedVenueId: widget.selectedVenueId,

                            // Tickets
                            ticketType: widget.ticketType,
                            ticketDescription: widget.ticketDescription,
                            isshowDescription: widget.isShowDescriptionId,
                            startTicketDate: startTicketDate,
                            startTicketTime: widget.startTicketTime,
                            endTicketDate: endTicketDate,
                            endTicketTime: widget.endTicketTime,
                            ticketPrice: widget.ticketPrice,

                            capacityType: widget.capacityType,
                            shareCapacity: int.tryParse(
                              widget.shareCapacityControler ?? "0",
                            ),
                            independentCapacity: int.tryParse(
                              widget.independentCapacityController ?? "0",
                            ),

                            // Other Screen ALL dATA WILL sTRING
                            websiteLink: _websiteControler.text.toString(),
                            sku: _skuControler.text.toString(),
                            attendeeCollection: selectedOption ?? '',
                          )
                          .waitingForFuture()
                          .then((success) {
                            if (success) {
                              _showSuccessAlertDialog(
                                context: context,
                                isDarkMode: provider.isDarkMode,
                              );
                            }
                          });
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

Future<void> _showSuccessAlertDialog({
  required BuildContext context,
  required bool isDarkMode,
}) {
  return showDialog(
    context: context,
    builder: (BuildContext context) {
      return Dialog(
        backgroundColor: isDarkMode ? Colors.black : Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Padding(
          padding: EdgeInsets.all(30.sp),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.check_circle, color: Colors.green, size: 50.sp),
              UIHelper.verticalSpace(16.h),
              Text(
                'Your event has been successfully published',
                style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
                  color: isDarkMode ? Colors.white : const Color(0xFF161C24),
                ),
                textAlign: TextAlign.center,
              ),
              UIHelper.verticalSpace(10.h),
              Text(
                'There are currently no scheduled events. Please check back later or explore other sections in the meantime.',
                style: TextFontStyle.textStyle12c000000Poppins400.copyWith(
                  color: isDarkMode ? Colors.white : const Color(0xFF454F5B),
                  fontSize: 14.sp,
                ),
                textAlign: TextAlign.center,
              ),
              UIHelper.verticalSpace(24.h),

              CustomOutlinedButton(
                textStyle: TextFontStyle.textStyle20c212B36PoppinsW600.copyWith(
                  color: isDarkMode ? Colors.white : const Color(0xFF637381),
                  fontSize: 16.sp,
                ),
                width: 0.50.sw,
                text: 'Back to Home',
                onPressed: () {
                  NavigationService.navigateToReplacement(
                    Routes.navigationScreen,
                  );
                },
              ),
            ],
          ),
        ),
      );
    },
  );
}
