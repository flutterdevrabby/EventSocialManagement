import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../gen/assets.gen.dart';
import '../../venue/data/model/venue_response_model.dart';

class VenueHighlightTabWidget extends StatefulWidget {
  // Venue Response Model
  final Venue? data;
  const VenueHighlightTabWidget({super.key, required this.data});

  @override
  State<VenueHighlightTabWidget> createState() =>
      _VenueHighlightTabWidgetState();
}

class _VenueHighlightTabWidgetState extends State<VenueHighlightTabWidget> {
  List<String> features = [];

  @override
  void initState() {
    super.initState();
    if (widget.data?.detail?.features != null &&
        widget.data!.detail!.features!.trim().isNotEmpty) {
      features =
          widget.data!.detail!.features!
              .split(",")
              .map((e) => e.trim())
              .toList();
    } else {
      features = []; // Empty list if null or empty
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1.sw,

      padding: EdgeInsets.all(16.sp),
      decoration: ShapeDecoration(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Signature Features",
            style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
              color: const Color(0xFF1B1F3B),
              fontSize: 14.sp,
              fontWeight: FontWeight.bold,
            ),
          ),

          UIHelper.verticalSpace(12.h),

          Divider(color: const Color(0xFFDFE3E8), thickness: 1.w),

          UIHelper.verticalSpace(12.h),

          ListView.builder(
            itemCount: features.length,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemBuilder: (_, index) {
              var data = features[index];
              return Padding(
                padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 20.w),
                child: Row(
                  spacing: 10.w,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SvgPicture.asset(
                      Assets.icons.checkbox,
                      width: 20.w,
                      height: 20.h,
                    ),

                    Expanded(
                      child: Text(
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        data,
                        style: TextFontStyle.textStyle12c000000Poppins400
                            .copyWith(
                              color: const Color(0xFF454F5B),
                              fontSize: 14.sp,
                            ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
