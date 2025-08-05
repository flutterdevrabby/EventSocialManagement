import 'dart:developer';

import 'package:collegepark50_app/constants/app_constants.dart';
import 'package:collegepark50_app/helpers/di.dart';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../../helpers/toast.dart';
import '../../../../../../networks/rx_base.dart';
import '../model/account_type_response_model.dart';
import 'api.dart';

final class AccountTypeRx extends RxResponseInt<AccountTypeResponseModel> {
  final api = AccountTypeApi.instance;

  AccountTypeRx({required super.empty, required super.dataFetcher});

  ValueStream<AccountTypeResponseModel> get accountTypeRxStream =>
      dataFetcher.stream;

  Future<bool> accountTypeRx({required String role}) async {
    try {
      AccountTypeResponseModel data = await api.accountTypeApi(role: role);
      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleSuccessWithReturn(AccountTypeResponseModel data) {
    appData.write(kKeyRole, data.data?.role ?? '');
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
