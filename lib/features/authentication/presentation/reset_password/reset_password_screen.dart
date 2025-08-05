import 'package:collegepark50_app/common_widgets/custom_text_form_field.dart';
import 'package:collegepark50_app/constants/validator.dart';
import 'package:collegepark50_app/helpers/all_routes.dart';
import 'package:collegepark50_app/helpers/di.dart';
import 'package:collegepark50_app/helpers/loading_helper.dart';
import 'package:collegepark50_app/helpers/navigation_service.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

import '../../../../common_widgets/custom_appbar.dart';
import '../../../../common_widgets/custom_gradiant_button.dart';
import '../../../../constants/app_constants.dart';
import '../../../../constants/text_font_style.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../networks/api_acess.dart';
import '../../../../provider/reset_password_provider.dart';
import '../../../../provider/theme_provider.dart';

class ResetPasswordScreen extends StatefulWidget {
  final String email;
  const ResetPasswordScreen({super.key, required this.email});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        bool isDarkMode = provider.isDarkMode;
        return Scaffold(
          appBar: CustomAppBar(
            automaticallyImplyLeading: true,
            actions: [],
            isDarkMode: provider.isDarkMode,
            titleText: 'Reset your password',
            centerTitle: false,
          ),
          body: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            physics: BouncingScrollPhysics(),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UIHelper.verticalSpace(10.h),

                  Text(
                    'At least 8 characters, with uppercase and lowercase letter',
                    style: TextFontStyle.textStyle11c94969Poppins400.copyWith(
                      color:
                          provider.isDarkMode
                              ? Colors.white
                              : const Color(0xFF454F5B),
                      fontSize: 14.sp,
                    ),
                  ),

                  UIHelper.verticalSpace(20.h),

                  Text(
                    'Enter your Password',
                    style: TextFontStyle.textStyle11c94969Poppins400.copyWith(
                      color:
                          provider.isDarkMode
                              ? Colors.white
                              : const Color(0xFF161C24),
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  UIHelper.verticalSpace(20.h),
                  //New Password
                  Text(
                    'New Password',
                    style: TextFontStyle.textStyle14c111A2CPoppins500.copyWith(
                      color:
                          provider.isDarkMode
                              ? Colors.white
                              : const Color(0xFF111A2C),
                    ),
                  ),
                  UIHelper.verticalSpace(8.h),
                  Consumer<ResetPasswordProvider>(
                    builder: (context, provider, child) {
                      return CustomTextFormField(
                        isDarkMode: isDarkMode,
                        obscureText: !provider.passwordVisible,
                        validator: passwordValidator,
                        keyboardType: TextInputType.visiblePassword,
                        controller: _passwordController,
                        hintText: 'Password',
                        suffixIcon: IconButton(
                          onPressed: provider.togglePasswordVisibility,
                          icon: SvgPicture.asset(
                            provider.passwordVisible
                                ? Assets.icons.eyeOn
                                : Assets.icons.eyeOff,
                            width: 20.w,
                            height: 20.h,
                            fit: BoxFit.none,
                          ),
                        ),

                        textInputAction: TextInputAction.next,
                      );
                    },
                  ),

                  UIHelper.verticalSpace(12.h),
                  // Confirm Password
                  Text(
                    'Confirm Password',
                    style: TextFontStyle.textStyle14c111A2CPoppins500.copyWith(
                      color:
                          provider.isDarkMode
                              ? Colors.white
                              : const Color(0xFF111A2C),
                    ),
                  ),
                  UIHelper.verticalSpace(8.h),
                  Consumer<ResetPasswordProvider>(
                    builder: (context, provider, child) {
                      return CustomTextFormField(
                        isDarkMode: isDarkMode,
                        obscureText: !provider.confirmPasswordVisible,
                        keyboardType: TextInputType.visiblePassword,
                        validator:
                            (value) => confirmPasswordValidator(
                              value,
                              _passwordController.text,
                            ),
                        controller: _confirmPasswordController,
                        hintText: 'Confirm Password',

                        textInputAction: TextInputAction.done,
                        suffixIcon: IconButton(
                          onPressed: provider.toggleConfirmPasswordVisibility,
                          icon: SvgPicture.asset(
                            provider.confirmPasswordVisible
                                ? Assets.icons.eyeOn
                                : Assets.icons.eyeOff,
                            width: 20.w,
                            height: 20.h,
                            fit: BoxFit.none,
                          ),
                        ),
                      );
                    },
                  ),

                  UIHelper.verticalSpace(20.h),

                  CustomGradiantButton(
                    buttonName: 'Reset Password',
                    onPressed: () {
                      if (!_formKey.currentState!.validate()) {
                        return;
                      } else {
                        resetPasswordRxObj
                            .resetPasswordRx(
                              email: widget.email,

                              token: appData.read(kKeyAccessToken),

                              passwordConfirmation:
                                  _confirmPasswordController.text.toString(),

                              password: _passwordController.text.toString(),
                            )
                            .waitingForFuture()
                            .then((success) {
                              if (success) {
                                NavigationService.navigateToReplacement(
                                  Routes.signinScreen,
                                );
                              }
                            });
                      }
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
