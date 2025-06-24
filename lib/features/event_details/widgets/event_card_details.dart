import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../helpers/ui_helpers.dart';
import 'venue_widget.dart';

class EventCardDetails extends StatelessWidget {
  final String organizerName;
  final String organizerLogo;
  final String dateTime;
  final String location;
  const EventCardDetails({
    super.key,
    required this.organizerName,
    required this.organizerLogo,
    required this.dateTime,
    required this.location,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(16.sp),
          decoration: ShapeDecoration(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              side: BorderSide(width: 1.w, color: const Color(0xFFDFE3E8)),
              borderRadius: BorderRadius.circular(12.r),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(99.r),
                    child: SvgPicture.asset(
                      organizerLogo,
                      width: 40.w,
                      height: 40.h,
                      fit: BoxFit.cover,
                    ),
                  ),
                  UIHelper.horizontalSpace(16.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Event Details',
                          style: TextFontStyle.textStyle16c212B36Poppinsw600,
                        ),

                        Text(
                          'Organizer : $organizerName',
                          style: TextFontStyle.textStyle16c212B36Poppinsw600
                              .copyWith(
                                color: const Color(0xFF919EAB),
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                              ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Divider(color: const Color(0xFFDFE3E8), thickness: 1.w),

              //Date & Time
              VenueWidget(
                title: 'Date & Time',
                text: dateTime,
                icons: Assets.icons.calIcon,
              ),
              VenueWidget(
                title: 'Venue',
                text: location,
                icons: Assets.icons.locationIcon,
              ),
              VenueWidget(
                title: 'Contact',
                subtitle: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  spacing: 10.w,
                  children: [
                    _buildIcon(icon: Assets.icons.gmail, onPressed: () {}),
                    _buildIcon(icon: Assets.icons.whatsapp, onPressed: () {}),
                  ],
                ),
                icons: Assets.icons.contact,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

Widget _buildIcon({required String icon, required VoidCallback onPressed}) {
  return InkWell(
    onTap: onPressed,
    child: SvgPicture.asset(icon, width: 25.w, height: 25.h, fit: BoxFit.cover),
  );
}
