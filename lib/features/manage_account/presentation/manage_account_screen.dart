import 'dart:developer';

import 'package:collegepark50_app/common_widgets/custom_appbar.dart';
import 'package:collegepark50_app/common_widgets/custom_cached_network_image.dart';
import 'package:collegepark50_app/common_widgets/custom_drop_down_button.dart';
import 'package:collegepark50_app/common_widgets/custom_gradiant_button.dart';
import 'package:collegepark50_app/common_widgets/custom_text_form_field.dart';
import 'package:collegepark50_app/common_widgets/waiting_widget.dart';
import 'package:collegepark50_app/constants/text_font_style.dart';
import 'package:collegepark50_app/helpers/loading_helper.dart';
import 'package:collegepark50_app/helpers/toast.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:collegepark50_app/provider/edit_profile_providr.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

import '../../../common_widgets/media_picker.dart';
import '../../../gen/assets.gen.dart';
import '../../../gen/colors.gen.dart';
import '../../../networks/api_acess.dart';
import '../../../provider/theme_provider.dart';

class ManageAccountScreen extends StatefulWidget {
  const ManageAccountScreen({super.key});

  @override
  State<ManageAccountScreen> createState() => _ManageAccountScreenState();
}

class _ManageAccountScreenState extends State<ManageAccountScreen> {
  final TextEditingController _firstNameControler = TextEditingController();
  final TextEditingController _lastNameControler = TextEditingController();
  final TextEditingController _emailControler = TextEditingController();
  final TextEditingController _countryController = TextEditingController();

  final TextEditingController _professionControler = TextEditingController();
  final TextEditingController _addressControler = TextEditingController();
  final TextEditingController _ageController = TextEditingController();

  List<String> genderList = ["Male", "Female"];

  String? selectedGender;

  @override
  void dispose() {
    _firstNameControler.dispose();
    _lastNameControler.dispose();
    _emailControler.dispose();
    _professionControler.dispose();
    _addressControler.dispose();
    _countryController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  bool isLoading = true;

  String? avatar;

  @override
  void initState() {
    super.initState();
    isLoading = true;
    profileRxObj.profileRx().then((response) {
      setState(() {
        avatar = response.data?.avatar ?? "";
        _firstNameControler.text = response.data?.fName ?? "";
        _lastNameControler.text = response.data?.lName ?? "";
        _emailControler.text = response.data?.email ?? "";
        _professionControler.text = response.data?.profession ?? "";
        selectedGender = response.data?.gender ?? "";
        _countryController.text = response.data?.country ?? "";
        _ageController.text = response.data?.age ?? "";
        _addressControler.text = response.data?.address ?? "";

        isLoading = false;
      });
    });
  }

  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    log(selectedGender?.toLowerCase() ?? "Select Gender");
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          appBar: CustomAppBar(
            isDarkMode: provider.isDarkMode,
            titleText: 'Manage Account',
            automaticallyImplyLeading: true,
            centerTitle: false,
          ),

          body: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child:
                isLoading
                    ? WaitingWidget()
                    : Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Photo',
                            style: TextFontStyle.textStyle14c000000Poppins500
                                .copyWith(
                                  color:
                                      provider.isDarkMode
                                          ? Colors.white
                                          : const Color(0xFF161C24),
                                  fontWeight: FontWeight.w900,
                                ),
                          ),

                          UIHelper.verticalSpace(20.h),

                          // Profile Photo
                          Consumer2<EditProfileProvider, ThemeProvider>(
                            builder: (context, provider, themeProvider, child) {
                              return Center(
                                child: Stack(
                                  children: [
                                    provider.selectedImage != null
                                        ? ClipOval(
                                          child: Image.file(
                                            provider.selectedImage!,
                                            fit: BoxFit.cover,
                                            width: 100.w,
                                            height: 100.h,
                                          ),
                                        )
                                        : ClipOval(
                                          child: CustomCachedNetworkImage(
                                            imageUrl: avatar ?? '',
                                            fit: BoxFit.cover,
                                            width: 100.w,
                                            height: 100.h,
                                          ),
                                        ),
                                    Positioned(
                                      bottom: 10.h,
                                      right: 10.w,
                                      child: InkWell(
                                        onTap: () {
                                          showModalBottomSheet(
                                            context: context,
                                            builder: (_) {
                                              return Container(
                                                padding: EdgeInsets.symmetric(
                                                  vertical: 20.h,
                                                ),
                                                height: 0.40.sw,
                                                child: EditPhotoTileWidget(),
                                              );
                                            },
                                          );
                                        },
                                        child: SvgPicture.asset(
                                          Assets.icons.cameraIcon,
                                          width: 20.w,
                                          height: 20.h,
                                          colorFilter: ColorFilter.mode(
                                            themeProvider.isDarkMode
                                                ? Colors.white
                                                : AppColors.c000000,
                                            BlendMode.srcIn,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                          UIHelper.verticalSpace(10.h),
                          Row(
                            spacing: 10.w,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // First Name Controller
                              Expanded(
                                child: Text(
                                  'First Name',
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
                              // Last Name Controller
                              Expanded(
                                child: Text(
                                  'Last Name',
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
                          UIHelper.verticalSpace(8.h),
                          Row(
                            spacing: 10.w,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // First Name Controller
                              Expanded(
                                child: CustomTextFormField(
                                  isDarkMode: provider.isDarkMode,
                                  filled: true,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return "First Name is required";
                                    }
                                    return null;
                                  },
                                  textInputAction: TextInputAction.next,
                                  keyboardType: TextInputType.name,
                                  hintText: "Enter your First Name",
                                  controller: _firstNameControler,
                                  border: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      width: 1.5.w,
                                      color: const Color(0xFFC4CDD5),
                                    ),
                                    borderRadius: BorderRadius.circular(8.r),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: CustomTextFormField(
                                  isDarkMode: provider.isDarkMode,
                                  filled: true,
                                  hintText: "Enter your Last Name",
                                  controller: _lastNameControler,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return "Last Name is required";
                                    }
                                    return null;
                                  },
                                  textInputAction: TextInputAction.next,
                                  keyboardType: TextInputType.name,
                                  border: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      width: 1.5.w,
                                      color: const Color(0xFFC4CDD5),
                                    ),
                                    borderRadius: BorderRadius.circular(8.r),
                                  ),
                                ),
                              ),
                            ],
                          ),

                          UIHelper.verticalSpace(8.h),
                          // Email Controller
                          Text(
                            'Email',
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
                          CustomTextFormField(
                            isDarkMode: provider.isDarkMode,
                            filled: true,
                            readOnly: true,
                            //  hintText: "Enter your email here",
                            controller: _emailControler,

                            border: OutlineInputBorder(
                              borderSide: BorderSide(
                                width: 1.5.w,
                                color: const Color(0xFFC4CDD5),
                              ),
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                          ),

                          UIHelper.verticalSpace(8.h),
                          // Profession Controller
                          Text(
                            'Profession',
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
                          CustomTextFormField(
                            isDarkMode: provider.isDarkMode,
                            filled: true,
                            hintText: "Write your profession",
                            controller: _professionControler,
                            border: OutlineInputBorder(
                              borderSide: BorderSide(
                                width: 1.5.w,
                                color: const Color(0xFFC4CDD5),
                              ),
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                          ),

                          // Gender Controller
                          UIHelper.verticalSpace(8.h),
                          Text(
                            'Gender',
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

                          CustomDropDownButtonWidget(
                            isExpanded: true,
                            items: genderList,
                            hintText: "Select Gender",
                            isDarkMode: provider.isDarkMode,
                            onChanged: (value) {
                              setState(() {
                                selectedGender = value;
                              });
                            },
                            selectedValue: selectedGender,
                          ),

                          // Country Controller
                          UIHelper.verticalSpace(8.h),
                          Text(
                            'Country',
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

                          CustomTextFormField(
                            controller: _countryController,
                            readOnly: true,

                            suffixIcon: Icon(Icons.arrow_drop_down),
                            isDarkMode: provider.isDarkMode,
                            filled: true,
                            hintText: "Select your Country",
                            onTap: () {
                              showCountryPicker(
                                showSearch: false,
                                context: context,
                                onSelect: (Country country) {
                                  setState(() {
                                    _countryController.text = country.name;
                                  });
                                },
                              );
                            },

                            border: OutlineInputBorder(
                              borderSide: BorderSide(
                                width: 1.5.w,
                                color: const Color(0xFFC4CDD5),
                              ),
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                          ),

                          // Country Controller
                          UIHelper.verticalSpace(8.h),
                          Text(
                            'Age',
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

                          CustomTextFormField(
                            isDarkMode: provider.isDarkMode,
                            filled: true,
                            hintText: "Write your age",
                            controller: _ageController,
                            keyboardType: TextInputType.number,
                            textInputAction: TextInputAction.next,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                            border: OutlineInputBorder(
                              borderSide: BorderSide(
                                width: 1.5.w,
                                color: const Color(0xFFC4CDD5),
                              ),
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                          ),

                          UIHelper.verticalSpace(8.h),
                          // Address Controller
                          Text(
                            'Address',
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
                          CustomTextFormField(
                            keyboardType: TextInputType.text,
                            textInputAction: TextInputAction.done,
                            isDarkMode: provider.isDarkMode,
                            filled: true,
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

                          UIHelper.verticalSpace(24.h),
                          CustomGradiantButton(
                            buttonName: "Save Details",
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                updateProfileRxObj.updateProfileRx(
                                  fName: _firstNameControler.text.toString(),
                                  lName: _lastNameControler.text.toString(),
                                  profession:
                                      _professionControler.text.toString(),
                                  gender: selectedGender?.toLowerCase() ?? "",
                                  country: _countryController.text.toString(),
                                  age: _ageController.text.toString(),
                                  address: _addressControler.text.toString(),
                                ).waitingForFuture().then((success) {


                                  if(success) {
                                    ToastUtil.showShortToast(title: "Successfully", message: "Profile Updated Successfully");
                                    profileRxObj.profileRx();
                                  }
                                });
                              }
                            },
                          ),

                          UIHelper.verticalSpaceMedium,
                        ],
                      ),
                    ),
          ),
        );
      },
    );
  }
}
