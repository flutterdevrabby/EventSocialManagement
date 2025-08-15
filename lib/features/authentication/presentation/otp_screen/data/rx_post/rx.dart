import 'dart:developer';

import 'package:collegepark50_app/constants/app_constants.dart';
import 'package:collegepark50_app/helpers/di.dart';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../../helpers/toast.dart';
import '../../../../../../networks/dio/dio.dart';
import '../../../../../../networks/rx_base.dart';
import '../model/forget_password_otp_response_model.dart';
import 'api.dart';

final class ForgetPasswordOtpRx
    extends RxResponseInt<ForgetPasswordOtpResponseModel> {
  final api = ForgetPasswordOtpApi.instance;

  ForgetPasswordOtpRx({required super.empty, required super.dataFetcher});

  ValueStream<ForgetPasswordOtpResponseModel> get forgetPasswordOtpRxStream =>
      dataFetcher.stream;

  Future<bool> forgetPasswordOtpRx({
    required String email,
    required String otp,
  }) async {
    try {
      ForgetPasswordOtpResponseModel data = await api.forgetPasswordOtpApi(
        email: email,
        otp: otp,
      );
      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleSuccessWithReturn(ForgetPasswordOtpResponseModel data) {
    appData.write(kKeyAccessToken, data.token!);
    DioSingleton.instance.update(appData.read(kKeyAccessToken));
    dataFetcher.sink.add(data);
    return true;
  }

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
        } else {
          ToastUtil.showShortToast(
            title: 'Warning',
            message: error.response!.data["message"],
          );
        }
      }
      log(error.toString());
      dataFetcher.sink.addError(error);
      return false;
    }
  }
}
