import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import '../../../../../../helpers/toast.dart';
import '../../../../../../networks/rx_base.dart';
import '../model/forget_password_resent_otp_model.dart';
import 'api.dart';

final class ForgetPasswordOtpResendRx
    extends RxResponseInt<ForgetPasswordResendResponseModel> {
  final api = ForgetPasswordOtpResendApi.instance;

  ForgetPasswordOtpResendRx({required super.empty, required super.dataFetcher});

  ValueStream<ForgetPasswordResendResponseModel>
  get forgetPasswordOtpResendRxStream => dataFetcher.stream;

  Future<bool> forgetPasswordOtpResendRx({required String email}) async {
    try {
      ForgetPasswordResendResponseModel data = await api
          .forgetPasswordOtpResendApi(email: email);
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
