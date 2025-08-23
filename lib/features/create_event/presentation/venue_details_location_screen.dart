import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:collegepark50_app/common_widgets/custom_appbar.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

import '../../../common_widgets/custom_gradiant_button.dart';
import '../../../constants/text_font_style.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/navigation_service.dart';
import '../../../helpers/ui_helpers.dart';
import '../../../networks/api_acess.dart';
import '../../../provider/theme_provider.dart';
import '../data/models/venue_list_response_model.dart';

class VenueDetailsLocationScreen extends StatefulWidget {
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

  const VenueDetailsLocationScreen({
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
  });

  @override
  State<VenueDetailsLocationScreen> createState() =>
      _VenueDetailsLocationScreenState();
}

class _VenueDetailsLocationScreenState
    extends State<VenueDetailsLocationScreen> {
  int? selectedVenueId;
  List<Map<String, dynamic>> venueNameList = [];

  late CameraPosition _kGooglePlex;

  bool isLoading = true;

  // Default latitude and longitude
  // These can be updated based on the selected venue.
  double latitude = 23.8103;
  double longitude = 90.4125;

  Set<Marker> _markers = {};

  final Completer<GoogleMapController> _controller =
      Completer<GoogleMapController>();

  @override
  void initState() {
    super.initState();
    _kGooglePlex = CameraPosition(
      target: LatLng(latitude, longitude),
      zoom: 14.4746,
    );


    
    venueListRxObj
        .venueListRx()
        .then((VenueListResponseModel response) {
          setState(() {
            venueNameList =
                response.data?.map((venue) {
                  return {
                    'id': venue.id,
                    'title': venue.title,
                    'latitude': venue.latitude,
                    'longitude': venue.longitude,
                  };
                }).toList() ??
                [];
            isLoading = false;
          });
        })
        .catchError((error) {
          setState(() {
            isLoading = true;
          });
        });
  }

  @override
  Widget build(BuildContext context) {
    log("default latitude: $latitude, longitude: $longitude");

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

    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          appBar: CustomAppBar(
            isDarkMode: provider.isDarkMode,
            automaticallyImplyLeading: true,
            centerTitle: false,
            titleText: "Venue Details",
          ),

          body:
              isLoading
                  ? Center(
                    child: CircularProgressIndicator(
                      color: provider.isDarkMode ? Colors.white : Colors.black,
                    ),
                  )
                  : SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Venue',
                          style: TextFontStyle.textStyle14c000000Poppins500
                              .copyWith(
                                color:
                                    provider.isDarkMode
                                        ? Colors.white
                                        : Color(0xFF161C24),
                                fontWeight: FontWeight.w900,
                              ),
                        ),

                        UIHelper.verticalSpace(8.h),

                        DropdownButton2<Map<String, dynamic>>(
                          isExpanded: true,
                          style: TextFontStyle.textStyle14c000000Poppins500
                              .copyWith(
                                color:
                                    provider.isDarkMode
                                        ? Colors.white
                                        : const Color(0xFF161C24),
                                fontWeight: FontWeight.w900,
                              ),
                          value:
                              selectedVenueId == null
                                  ? null
                                  : venueNameList.firstWhere(
                                    (v) => v['id'] == selectedVenueId,
                                  ),
                          onChanged: (val) async {
                            if (val != null) {
                              setState(() {
                                selectedVenueId = val['id'];

                                latitude = val['latitude'] ?? 0.0;

                                longitude = val['longitude'] ?? 0.0;
                              });

                              log("✅ Selected Venue Id: ${val['id']}");
                              log("✅ Title: ${val['title']}");
                              log(
                                "✅ Lat: ${latitude.runtimeType}, Lng: ${longitude.runtimeType}",
                              );

                              log(latitude.runtimeType.toString());

                              _markers = {
                                Marker(
                                  markerId: MarkerId(val['id'].toString()),
                                  position: LatLng(latitude, longitude),
                                  infoWindow: InfoWindow(
                                    title: val['title'] ?? 'Selected Venue',
                                  ),
                                ),
                              };

                              //  Google Map camera move
                              final GoogleMapController controller =
                                  await _controller.future;

                              controller.animateCamera(
                                CameraUpdate.newCameraPosition(
                                  CameraPosition(
                                    target: LatLng(latitude, longitude),
                                    zoom: 14.4746,
                                  ),
                                ),
                              );
                            }
                          },
                          hint: Text(
                            "Select Venue Name",
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                            style: TextFontStyle.textStyle14c0C0C26Poppins400
                                .copyWith(
                                  color:
                                      provider.isDarkMode
                                          ? Colors.white
                                          : const Color(0xFF919EAB),
                                ),
                          ),
                          items:
                              venueNameList.map((venue) {
                                return DropdownMenuItem<Map<String, dynamic>>(
                                  value: venue,
                                  child: Text(venue['title'] ?? ''),
                                );
                              }).toList(),
                        ),

                        UIHelper.verticalSpace(16.h),
                        Text(
                          'Select Venue Location',
                          style: TextFontStyle.textStyle14c000000Poppins500
                              .copyWith(
                                color:
                                    provider.isDarkMode
                                        ? Colors.white
                                        : const Color(0xFF161C24),
                                fontWeight: FontWeight.w900,
                                fontSize: 20.sp,
                              ),
                        ),

                        UIHelper.verticalSpace(16.h),
                        Text(
                          'Venue',
                          style: TextFontStyle.textStyle14c000000Poppins500
                              .copyWith(
                                color:
                                    provider.isDarkMode
                                        ? Colors.white
                                        : const Color(0xFF161C24),
                                fontWeight: FontWeight.w900,
                              ),
                        ),

                        UIHelper.verticalSpace(8.h),

                        SizedBox(
                          height: 0.5.sh,
                          child: GoogleMap(
                            initialCameraPosition: _kGooglePlex,
                            markers: _markers,
                            onMapCreated: (GoogleMapController controller) {
                              _controller.complete(controller);
                            },
                          ),
                        ),

                        UIHelper.verticalSpace(16.h),

                        CustomGradiantButton(
                          buttonName: "Save & Next",
                          onPressed: () {
                            var data = {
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
                              "selectedVenueId": selectedVenueId,
                            };

                            if (selectedVenueId != null) {
                              NavigationService.navigateToWithArgs(
                                Routes.ticketScreen,
                                data,
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Please select Venue Name"),
                                ),
                              );
                            }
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
