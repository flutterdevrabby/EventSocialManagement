/* import 'dart:developer';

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
import '../model/create_post_response_model.dart';
import 'api.dart';

final class SignInRx extends RxResponseInt<SignInResponseModel> {
  final api = CreatePostApi.instance;

  SignInRx({required super.empty, required super.dataFetcher});

  ValueStream<SignInResponseModel> get signInRxStream => dataFetcher.stream;

  Future<bool> signInRx({
    required String email,
    required String password,
  }) async {
    try {
      SignInResponseModel data = await api.createPostApi(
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
    appData.write(kKeyFirstName, data.data?.fName ?? '');
    appData.write(kKeyLastName, data.data?.lName ?? '');
    appData.write(kKeyEmail, data.data?.email ?? '');

    appData.write(kKeyRole, data.data?.role ?? '');
    appData.write(kKeyAccessToken, data.data!.token);
    appData.write(kKeyIsLoggedIn, true);

    DioSingleton.instance.update(kKeyAccessToken);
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

    // Optional: Handle non-Dio errors (if needed)
    ToastUtil.showShortToast(
      title: 'Error',
      message: 'An unexpected error occurred.',
    );
    log('Non-Dio Error: $error');
    return false;
  }

  /* 
  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException) {
      if (error.response!.statusCode == 400) {
        ToastUtil.showShortToast(
          title: 'Warning',
          message: error.response!.data["message"],
        );
      } else {
        if (error.response!.statusCode == 401) {
          ToastUtil.showShortToast(
            title: 'UnAuthorised',
            message: error.response!.data["message"],
          );
        }
      }
      log(error.toString());
      dataFetcher.sink.addError(error);
      return false;
    }
  } */
}
 */