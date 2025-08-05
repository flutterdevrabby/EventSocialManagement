import 'package:collegepark50_app/features/account_type/presentation/account_type_screen.dart';
import 'package:collegepark50_app/features/authentication/presentation/sign_up/sign_up_screen.dart';
import 'package:collegepark50_app/features/onboarding/presentation/onboarding_screen.dart';
import 'package:collegepark50_app/navigation_screen.dart';
import 'package:flutter/material.dart';

import 'constants/app_constants.dart';
import 'helpers/di.dart';
import 'helpers/helper_methods.dart';
import 'networks/dio/dio.dart';
import 'splash_screen.dart';

final class Loading extends StatefulWidget {
  const Loading({super.key});

  @override
  State<Loading> createState() => _LoadingState();
}

class _LoadingState extends State<Loading> {
  bool _isLoading = true;

  @override
  void initState() {
    loadInitialData();
    super.initState();
  }

  loadInitialData() async {
    await setInitValue();

    bool isLoggedIn = appData.read(kKeyIsLoggedIn) ?? false;

    if (isLoggedIn) {
      String token = appData.read(kKeyAccessToken);
      DioSingleton.instance.update(token);
    }
    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const SplashScreen();
    } else {
      return appData.read(kKeyIsFirstTime)
          ? OnboardingScreen()
          : appData.read(kKeyIsLoggedIn) &&
              (appData.read(kKeyRole) == "" || appData.read(kKeyRole) == null)
          ? AccountTypeScreen()
          : appData.read(kKeyIsLoggedIn) &&
              (appData.read(kKeyRole).toString().isNotEmpty ||
                  appData.read(kKeyRole) != null)
          ? NavigationScreen()
          : SignupScreen();
    }
  }
}
