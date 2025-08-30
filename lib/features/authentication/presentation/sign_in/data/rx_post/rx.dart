import 'dart:developer';

import 'package:collegepark50_app/constants/app_constants.dart';
import 'package:collegepark50_app/helpers/all_routes.dart';
import 'package:collegepark50_app/helpers/di.dart';
import 'package:collegepark50_app/helpers/navigation_service.dart';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../../helpers/strean_cleaner.dart';
import '../../../../../../helpers/toast.dart';
import '../../../../../../networks/dio/dio.dart';
import '../../../../../../networks/rx_base.dart';
import '../model/signin_response_model.dart';
import 'api.dart';

final class SignInRx extends RxResponseInt<SignInResponseModel> {
  final api = SignInApi.instance;

  SignInRx({required super.empty, required super.dataFetcher});

  ValueStream<SignInResponseModel> get signInRxStream => dataFetcher.stream;

  Future<bool> signInRx({
    required String email,
    required String password,
  }) async {
    try {
      SignInResponseModel data = await api.signInApi(
        email: email,
        password: password,
      );
      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleSuccessWithReturn(SignInResponseModel data) {
     appData.write(kKeyUserId, data.data?.id ?? '');

    appData.write(kKeyFirstName, data.data?.fName ?? '');
    appData.write(kKeyLastName, data.data?.lName ?? '');
    appData.write(kKeyEmail, data.data?.email ?? '');

    appData.write(kKeyRole, data.data?.role ?? '');
    appData.write(kKeyAccessToken, data.data!.token);
    appData.write(kKeyIsLoggedIn, true);

    DioSingleton.instance.update(appData.read(kKeyAccessToken));
    dataFetcher.sink.add(data);
    return true;
  }

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException) {
      final statusCode = error.response?.statusCode;
      final responseData = error.response?.data;

      switch (statusCode) {
        case 400:
          ToastUtil.showShortToast(
            title: 'Warning',
            message: responseData?["message"] ?? 'Bad Request',
          );
          break;

        case 401:
          totalDataClean();
          ToastUtil.showShortToast(
            title: 'Unauthorized',
            message: responseData?["message"] ?? 'You are not authorized.',
          );
          NavigationService.navigateToReplacement(Routes.signinScreen);
          break;

        default:
          ToastUtil.showShortToast(
            title: 'Error',
            message:
                responseData?["message"] ??
                'Something went wrong. Please try again.',
          );
          break;
      }
      log(error.toString());
      dataFetcher.sink.addError(error);
      return false;
    }
    return false;
  }
}
