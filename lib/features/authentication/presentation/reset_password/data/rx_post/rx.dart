import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import '../../../../../../helpers/toast.dart';
import '../../../../../../networks/rx_base.dart';
import '../model/reset_password_response_model.dart';
import 'api.dart';

final class ResetPasswordRx extends RxResponseInt<ResetPasswordResponseModel> {
  final api = ResetPasswordApi.instance;

  ResetPasswordRx({required super.empty, required super.dataFetcher});

  ValueStream<ResetPasswordResponseModel> get resetPasswordApiRxStream =>
      dataFetcher.stream;

  Future<bool> resetPasswordRx({
    required String email,
    required String token,
    required String passwordConfirmation,
    required String password,
  }) async {
    try {
      ResetPasswordResponseModel data = await api.resetPasswordApi(
        email: email,
        password: password,
        passwordConfirmation: passwordConfirmation,
        token: token,
      );
      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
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
