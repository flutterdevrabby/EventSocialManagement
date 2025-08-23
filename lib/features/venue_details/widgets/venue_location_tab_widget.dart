import 'dart:async';
import 'dart:developer';

import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/gen/assets.gen.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../common_widgets/custom_gradiant_button.dart';
import '../../../common_widgets/custom_gradiant_outerbutton .dart';
import '../../venue/data/model/venue_response_model.dart';

class VenueLocationTabWidget extends StatefulWidget {
  // Venue Response Model
  final Venue? data;
  const VenueLocationTabWidget({super.key, required this.data});

  @override
  State<VenueLocationTabWidget> createState() => _VenueLocationTabWidgetState();
}

class _VenueLocationTabWidgetState extends State<VenueLocationTabWidget> {
  double latitude = 23.8103;
  double longitude = 90.4125;

  Set<Marker> _markers = {};

  final Completer<GoogleMapController> _controller =
      Completer<GoogleMapController>();
  late CameraPosition _kGooglePlex;

  @override
  void initState() {
    super.initState();
    _kGooglePlex = CameraPosition(
      target: LatLng(latitude, longitude),
      zoom: 14.4746,
    );

    latitude = widget.data?.latitude ?? 23.8103;
    longitude = widget.data?.longitude ?? 90.4125;

    getLocation();
  }

  Future<void> getLocation() async {
    //  Google Map camera move
    final GoogleMapController controller = await _controller.future;
    setState(() {
      _markers = {
        Marker(
          markerId: MarkerId(widget.data?.id.toString() ?? ''),
          position: LatLng(latitude, longitude),
          infoWindow: InfoWindow(
            title: widget.data?.location ?? 'Selected Location',
          ),
        ),
      };

      controller.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(target: LatLng(latitude, longitude), zoom: 14.4746),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    log("default lat : ${latitude.toString()}");
    log("default long : ${longitude.toString()}");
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
            "Partnership",
            style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
              color: const Color(0xFF1B1F3B),
              fontSize: 14.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          UIHelper.verticalSpace(10.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 8.w,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SvgPicture.asset(
                Assets.icons.location,
                width: 20.w,
                height: 20.h,
              ),
              Text(
                widget.data?.location ?? "",
                style: TextFontStyle.textStyle16c212B36Poppinsw600.copyWith(
                  color: const Color(0xFF454F5B),
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),

          UIHelper.verticalSpace(12.h),

          Divider(color: const Color(0xFFDFE3E8), thickness: 1.w),

          UIHelper.verticalSpace(12.h),

          Row(
            spacing: 10.w,
            children: [
              Expanded(
                flex: 3,
                child: SizedBox(
                  height: 200.h,
                  width: 200.w,
                  child: GoogleMap(
                    initialCameraPosition: _kGooglePlex,
                    markers: _markers,
                    onMapCreated: (GoogleMapController controller) {
                      _controller.complete(controller);
                    },
                  ),
                ),

                /* Image.asset(
                  Assets.images.map.path,
                  width: 1.sw,
                  height: 110.h,
                  fit: BoxFit.cover,
                ), */
              ),
              Expanded(
                flex: 1,
                child: InkWell(
                  onTap: () {
                    getLocation();

                     log("update lat : ${latitude.toString()}");
    log("update long : ${longitude.toString()}");
                  },
                  child: Image.asset(
                    Assets.images.getDirection.path,
                    width: 20.w,
                    height: 110.h,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ],
          ),

          UIHelper.verticalSpace(20.h),
          CustomGradiantOuterButton(
            buttonName: 'Add to Calendar',
            onPressed: () {},
          ),
          UIHelper.verticalSpace(8.h),
          CustomGradiantButton(buttonName: 'Add to Event', onPressed: () {}),
        ],
      ),
    );
  }
}
