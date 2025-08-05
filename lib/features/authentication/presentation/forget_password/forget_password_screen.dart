import 'package:collegepark50_app/common_widgets/custom_text_form_field.dart';
import 'package:collegepark50_app/constants/validator.dart';
import 'package:collegepark50_app/helpers/all_routes.dart';
import 'package:collegepark50_app/helpers/loading_helper.dart';
import 'package:collegepark50_app/helpers/navigation_service.dart';
import 'package:collegepark50_app/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../../common_widgets/custom_appbar.dart';
import '../../../../common_widgets/custom_gradiant_button.dart';
import '../../../../constants/text_font_style.dart';
import '../../../../networks/api_acess.dart';
import '../../../../provider/theme_provider.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final TextEditingController _emailController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          appBar: CustomAppBar(
            isDarkMode: provider.isDarkMode,
            automaticallyImplyLeading: true,
            actions: [],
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
                    'Enter the email used for your account.',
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
                    'Enter your email',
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

                  // Email
                  Text(
                    'Email',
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
                    controller: _emailController,
                    hintText: 'Email',
                    validator: emailValidator,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.done,
                  ),

                  UIHelper.verticalSpace(20.h),

                  CustomGradiantButton(
                    buttonName: 'Reset Password',
                    onPressed: () {
                      if (!_formKey.currentState!.validate()) {
                        return;
                      } else {
                        forgetPasswordRxObj
                            .forgetPasswordRx(
                              email: _emailController.text.toString(),
                            )
                            .waitingForFuture()
                            .then((success) {
                              if (success) {
                                NavigationService.navigateToWithArgs(
                                  Routes.otpScreen,
                                  {"email": _emailController.text.toString()},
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
