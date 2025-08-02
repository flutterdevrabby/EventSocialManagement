import 'package:collegepark50_app/common_widgets/custom_text_form_field.dart';
import 'package:collegepark50_app/constants/validator.dart';
import 'package:collegepark50_app/helpers/loading_helper.dart';
import 'package:collegepark50_app/helpers/toast.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:collegepark50_app/provider/sign_up_provider.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

import '../../../../common_widgets/custom_appbar.dart';
import '../../../../common_widgets/custom_gradiant_button.dart';
import '../../../../common_widgets/social_widget.dart';
import '../../../../constants/text_font_style.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/url_lunch.dart';
import '../../../../networks/api_acess.dart';
import '../../../../provider/theme_provider.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  bool isChecked = false;

  void toogleCheckedUpdated() {
    setState(() {
      isChecked = !isChecked;
    });
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        bool isDarkMode = provider.isDarkMode;
        return Scaffold(
          appBar: CustomAppBar(
            actions: [],
            isDarkMode: provider.isDarkMode,
            titleText: 'Sign Up',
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
                    'Sign up now to begin an amazing journey',
                    style: TextFontStyle.textStyle11c94969Poppins400.copyWith(
                      color:
                          provider.isDarkMode
                              ? const Color(0xFFA7B0B9)
                              : const Color(0xFF454F5B),
                      fontSize: 14.sp,
                    ),
                  ),

                  UIHelper.verticalSpace(20.h),

                  Text(
                    'Sign Up your account',
                    style: TextFontStyle.textStyle11c94969Poppins400.copyWith(
                      color:
                          provider.isDarkMode
                              ? Colors.white
                              : Color(0xFF161C24),
                      fontSize: 18.sp,

                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  UIHelper.verticalSpace(20.h),

                  // Name
                  Text(
                    'First Name',
                    style: TextFontStyle.textStyle14c111A2CPoppins500.copyWith(
                      color:
                          provider.isDarkMode
                              ? Colors.white
                              : const Color(0xFF111A2C),
                    ),
                  ),
                  UIHelper.verticalSpace(8.h),
                  CustomTextFormField(
                    isDarkMode: provider.isDarkMode,
                    controller: _firstNameController,
                    hintText: 'First Name',
                    keyboardType: TextInputType.name,
                    textInputAction: TextInputAction.next,

                    validator: firstNameValidator,
                  ),

                  UIHelper.verticalSpace(12.h),

                  // Name
                  Text(
                    'Last Name',
                    style: TextFontStyle.textStyle14c111A2CPoppins500.copyWith(
                      color:
                          provider.isDarkMode
                              ? Colors.white
                              : Color(0xFF161C24),
                    ),
                  ),
                  UIHelper.verticalSpace(8.h),
                  CustomTextFormField(
                    isDarkMode: provider.isDarkMode,
                    controller: _lastNameController,
                    hintText: 'Last Name',
                    keyboardType: TextInputType.name,
                    textInputAction: TextInputAction.next,
                    validator: lastNameValidator,
                  ),

                  UIHelper.verticalSpace(12.h),
                  // Email
                  Text(
                    'Email',
                    style: TextFontStyle.textStyle14c111A2CPoppins500.copyWith(
                      color:
                          provider.isDarkMode
                              ? Colors.white
                              : Color(0xFF161C24),
                    ),
                  ),
                  UIHelper.verticalSpace(8.h),
                  CustomTextFormField(
                    isDarkMode: provider.isDarkMode,
                    controller: _emailController,
                    hintText: 'Email',
                    validator: emailValidator,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                  ),

                  UIHelper.verticalSpace(12.h),
                  // Password
                  Text(
                    'Password',
                    style: TextFontStyle.textStyle14c111A2CPoppins500.copyWith(
                      color:
                          provider.isDarkMode
                              ? Colors.white
                              : Color(0xFF161C24),
                    ),
                  ),
                  UIHelper.verticalSpace(8.h),

                  //Password
                  Consumer<SignupProvider>(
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
                              : Color(0xFF161C24),
                    ),
                  ),
                  UIHelper.verticalSpace(8.h),
                  Consumer<SignupProvider>(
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
                        controller: _confirmController,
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

                  UIHelper.verticalSpace(12.h),

                  Row(
                    spacing: 10.w,
                    mainAxisAlignment: MainAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      //Check Box
                      GestureDetector(
                        onTap: () {
                          toogleCheckedUpdated();
                        },
                        child: Container(
                          width: 20.w,
                          height: 20.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(6.r),
                            shape: BoxShape.rectangle,
                            border: Border.all(
                              color:
                                  isChecked
                                      ? Colors.transparent
                                      : AppColors.cCCCDD0,
                              width: 1.5.w,
                            ),
                            color:
                                isChecked
                                    ? AppColors.c3BB515
                                    : Colors.transparent,
                          ),
                          child:
                              isChecked
                                  ? Icon(
                                    Icons.check,
                                    color: AppColors.cffffff,
                                    size: 16.sp,
                                  )
                                  : null,
                        ),
                      ),

                      Text.rich(
                        textAlign: TextAlign.center,
                        TextSpan(
                          text: "I agree to ",
                          style: TextFontStyle.textStyle14c0C0C26Poppins400
                              .copyWith(
                                color:
                                    provider.isDarkMode
                                        ? Color(0xFFA7B0B9)
                                        : Color(0xFF454F5B),
                              ),
                          children: <TextSpan>[
                            TextSpan(
                              text: 'Privacy Policy ',
                              style: TextFontStyle.textStyle14c0C0C26Poppins400
                                  .copyWith(
                                    color:
                                        provider.isDarkMode
                                            ? Color(0xFFA7B0B9)
                                            : const Color(0xFF16171D),
                                    decoration: TextDecoration.underline,
                                    fontWeight: FontWeight.w700,
                                  ),
                              recognizer:
                                  TapGestureRecognizer()
                                    ..onTap = () {
                                      urlLuncher('https://flutter.dev/');
                                    },
                            ),

                            TextSpan(
                              text: 'and ',
                              style: TextFontStyle.textStyle14c0C0C26Poppins400
                                  .copyWith(
                                    color:
                                        provider.isDarkMode
                                            ? Color(0xFFA7B0B9)
                                            : const Color(0xFF454F5B),
                                  ),
                            ),
                            TextSpan(
                              text: 'Terms or Service.',
                              style: TextFontStyle.textStyle14c0C0C26Poppins400
                                  .copyWith(
                                    color:
                                        provider.isDarkMode
                                            ? Color(0xFFA7B0B9)
                                            : const Color(0xFF16171D),
                                    decoration: TextDecoration.underline,

                                    fontWeight: FontWeight.w700,
                                  ),
                              recognizer:
                                  TapGestureRecognizer()
                                    ..onTap = () {
                                      urlLuncher('https://flutter.dev/');
                                    },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  UIHelper.verticalSpace(20.h),

                  CustomGradiantButton(
                    buttonName: 'Sign Up',
                    onPressed: () {
                      if (!_formKey.currentState!.validate()) {
                        return;
                      } else if (!isChecked) {
                        ToastUtil.showShortToast(
                          title: 'Agreement Required',
                          message:
                              'Please agree to the Privacy Policy and Terms of Service',
                        );
                        return;
                      } else {
                        signupRxObj
                            .signupRx(
                              fName: _firstNameController.text.toString(),
                              lName: _lastNameController.text.toString(),
                              email: _emailController.text.toString(),
                              password: _passwordController.text.toString(),
                              passwordConfirmation:
                                  _confirmController.text.toString(),
                            )
                            .waitingForFuture()
                            .then((success) {
                              if (success) {
                                NavigationService.navigateToWithArgs(
                                  Routes.signupOtpScreen,
                                  {"email": _emailController.text.toString()},
                                );
                                /* _firstNameController.clear();
                                _lastNameController.clear();
                                _emailController.clear();
                                _passwordController.clear();
                                _confirmController.clear(); */
                              }
                            });
                      }
                    },
                  ),

                  UIHelper.verticalSpace(16.h),

                  Align(
                    alignment: Alignment.center,
                    child: Text(
                      'Or sign in with',
                      textAlign: TextAlign.center,
                      style: TextFontStyle.textStyle14c0C0C26Poppins400
                          .copyWith(
                            color:
                                provider.isDarkMode
                                    ? Colors.white
                                    : const Color(0xFF212B36),
                          ),
                    ),
                  ),
                  UIHelper.verticalSpace(12.h),

                  SocialWidget(applePressed: () {}, googlePressed: () {}),

                  UIHelper.verticalSpace(30.h),

                  Align(
                    alignment: Alignment.center,
                    child: Text.rich(
                      textAlign: TextAlign.center,
                      TextSpan(
                        text: "Already have an account? ",
                        style: TextFontStyle.textStyle14c0C0C26Poppins400
                            .copyWith(
                              color:
                                  provider.isDarkMode
                                      ? Colors.white
                                      : const Color(0xFF454F5B),
                            ),
                        children: <TextSpan>[
                          TextSpan(
                            text: 'SIGN IN',
                            style: TextFontStyle.textStyle14c0C0C26Poppins400
                                .copyWith(
                                  color:
                                      provider.isDarkMode
                                          ? const Color(0xFFF54550)
                                          : const Color(0xFF16171D),
                                  decoration: TextDecoration.underline,
                                  fontWeight: FontWeight.w700,
                                ),
                            recognizer:
                                TapGestureRecognizer()
                                  ..onTap = () {
                                    NavigationService.navigateTo(
                                      Routes.signinScreen,
                                    );
                                  },
                          ),
                        ],
                      ),
                    ),
                  ),

                  UIHelper.verticalSpaceLarge,
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
