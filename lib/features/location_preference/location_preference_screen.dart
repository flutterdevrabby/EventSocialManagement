import 'dart:async';
import 'dart:developer';
import 'package:collegepark50_app/common_widgets/custom_appbar.dart';
import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/helpers/loading_helper.dart';
import 'package:collegepark50_app/helpers/navigation_service.dart';
import 'package:collegepark50_app/helpers/toast.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import '../../common_widgets/custom_gradiant_button.dart';
import '../../common_widgets/custom_text_form_field.dart';
import '../../networks/api_acess.dart';
import '../../provider/theme_provider.dart';

class LocationPreferencesScreen extends StatefulWidget {
  const LocationPreferencesScreen({super.key});

  @override
  State<LocationPreferencesScreen> createState() =>
      _LocationPreferencesScreenState();
}

class _LocationPreferencesScreenState extends State<LocationPreferencesScreen> {
  final TextEditingController _addressControler = TextEditingController();
  final TextEditingController _cityControler = TextEditingController();
  final TextEditingController _stateControler = TextEditingController();
  final TextEditingController _zipControler = TextEditingController();

  late CameraPosition _kGooglePlex;

  bool isLoading = true;
  double latitude = 23.8103;
  double longitude = 90.4125;

  final Completer<GoogleMapController> _controller =
      Completer<GoogleMapController>();

  @override
  void initState() {
    super.initState();
    _kGooglePlex = CameraPosition(
      target: LatLng(latitude, longitude),
      zoom: 14.4746,
    );
  }

  @override
  void dispose() {
    _addressControler.dispose();
    _cityControler.dispose();
    _stateControler.dispose();
    _zipControler.dispose();
    super.dispose();
  }

  Set<Marker> _markers = {};

  Future<void> _getAddressFromLatLng(LatLng position) async {
    try {
      // 1. Reverse geocoding
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      Placemark place = placemarks.first;

      setState(() {
        // 2. Update latitude & longitude
        latitude = position.latitude;
        longitude = position.longitude;

        // 3. Update Marker
        _markers = {
          Marker(
            markerId: const MarkerId("selected Location"),
            position: LatLng(latitude, longitude),
            infoWindow: InfoWindow(
              title: place.locality ?? "Selected Location",
              snippet: place.street ?? "",
            ),
            icon: BitmapDescriptor.defaultMarkerWithHue(
              BitmapDescriptor.hueAzure,
            ),
          ),
        };

        // 4. Update TextFields
        _addressControler.text = place.street ?? "";
        _cityControler.text = place.locality ?? "";
        _stateControler.text = place.administrativeArea ?? "";
        _zipControler.text = place.postalCode ?? "";
      });

      // 5. Smooth camera move
      final GoogleMapController controller = await _controller.future;
      controller.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(
            target: LatLng(latitude, longitude),
            zoom: 16, // a bit closer for better UX
          ),
        ),
      );
    } catch (e) {
      debugPrint("Error fetching address: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          appBar: CustomAppBar(
            automaticallyImplyLeading: true,
            centerTitle: false,
            titleText: "Location Preferences",
            isDarkMode: provider.isDarkMode,
          ),

          body: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Location Preferences',
                  style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                    color:
                        provider.isDarkMode
                            ? Colors.white
                            : const Color(0xFF161C24),
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                UIHelper.verticalSpace(10.h),
                Text(
                  'Easily link your favorite social media platforms to enhance your experience. ',
                  style: TextFontStyle.textStyle14c0C0C26Poppins400.copyWith(
                    color:
                        provider.isDarkMode
                            ? Colors.white
                            : const Color(0xFF4E576A),
                  ),
                ),

                UIHelper.verticalSpace(16.h),
                Divider(color: const Color(0xFFDFE3E8), thickness: 1.w),
                UIHelper.verticalSpace(16.h),
                Text(
                  'Address',
                  style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                    color:
                        provider.isDarkMode
                            ? Colors.white
                            : const Color(0xFF161C24),
                    fontWeight: FontWeight.w700,
                  ),
                ),
                UIHelper.verticalSpace(8.h),
                CustomTextFormField(
                  filled: true,
                  textInputAction: TextInputAction.done,
                  keyboardType: TextInputType.text,
                  isDarkMode: provider.isDarkMode,
                  hintText: "Write your address",
                  controller: _addressControler,
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1.5.w,
                      color: const Color(0xFFC4CDD5),
                    ),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
                UIHelper.verticalSpace(8.h),

                Text(
                  'City',
                  style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                    color:
                        provider.isDarkMode
                            ? Colors.white
                            : const Color(0xFF161C24),
                    fontWeight: FontWeight.w700,
                  ),
                ),
                UIHelper.verticalSpace(8.h),
                CustomTextFormField(
                  filled: true,
                  readOnly: true,
                  isDarkMode: provider.isDarkMode,
                  //      hintText: "Write your City",
                  controller: _cityControler,
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1.5.w,
                      color: const Color(0xFFC4CDD5),
                    ),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),

                UIHelper.verticalSpace(8.h),
                Text(
                  'State',
                  style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                    color:
                        provider.isDarkMode
                            ? Colors.white
                            : const Color(0xFF161C24),
                    fontWeight: FontWeight.w700,
                  ),
                ),
                UIHelper.verticalSpace(10.h),
                CustomTextFormField(
                  readOnly: true,
                  filled: true,
                  isDarkMode: provider.isDarkMode,
                  //    hintText: "Write your Sate",
                  controller: _stateControler,
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1.5.w,
                      color: const Color(0xFFC4CDD5),
                    ),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),

                UIHelper.verticalSpace(8.h),

                Text(
                  'Zip',
                  style: TextFontStyle.textStyle14c000000Poppins500.copyWith(
                    color:
                        provider.isDarkMode
                            ? Colors.white
                            : const Color(0xFF161C24),
                    fontWeight: FontWeight.w700,
                  ),
                ),
                UIHelper.verticalSpace(8.h),
                CustomTextFormField(
                  readOnly: true,
                  isDarkMode: provider.isDarkMode,
                  filled: true,
                  //   hintText: "Zip Code",
                  controller: _zipControler,
                  border: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1.5.w,
                      color: const Color(0xFFC4CDD5),
                    ),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),

                UIHelper.verticalSpace(8.h),

                SizedBox(
                  height: 0.4.sh,
                  child: GoogleMap(
                    mapType: MapType.normal,
                    onTap: (LatLng tappedPoint) {
                      tappedPoint.longitude;
                      _getAddressFromLatLng(tappedPoint);
                    },
                    initialCameraPosition: _kGooglePlex,
                    markers: _markers,
                    onMapCreated: (GoogleMapController controller) {
                      _controller.complete(controller);
                    },
                  ),
                ),

                UIHelper.verticalSpace(24.h),

                CustomGradiantButton(
                  buttonName: "Save Details",
                  onPressed: () {
                    log(
                      "Sending location data: address=${_addressControler.text}, city=${_cityControler.text}, state=${_stateControler.text}, zip=${_zipControler.text}, lat=$latitude, lng=$longitude",
                    );
                    if (_addressControler.text.isEmpty ||
                        _cityControler.text.isEmpty ||
                        _stateControler.text.isEmpty ||
                        _zipControler.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            "Please select a location from the map",
                          ),
                        ),
                      );
                      return;
                    }

                    locationPreferencesRxxObj
                        .locationPreferencesRx(
                          address: _addressControler.text.trim(),
                          city: _cityControler.text.trim(),
                          latitude: latitude.toString(),
                          longitude: longitude.toString(),
                          state: _stateControler.text.trim(),
                          zipCode: _zipControler.text.trim(),
                        )
                        .waitingForFuture()
                        .then((success) {
                          if (success) {
                            ToastUtil.showShortToast(
                              title: "Successfully",
                              message: "Location updated successfully",
                            );
                            NavigationService.goBack;
                          }
                        });
                  },
                ),

                UIHelper.verticalSpace(50.h),
              ],
            ),
          ),
        );
      },
    );
  }
}
