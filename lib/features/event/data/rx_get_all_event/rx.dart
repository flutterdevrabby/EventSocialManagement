import 'dart:developer';

import 'package:collegepark50_app/helpers/all_routes.dart';
import 'package:collegepark50_app/helpers/navigation_service.dart';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../../helpers/strean_cleaner.dart';
import '../../../../../../helpers/toast.dart';
import '../../../../../../networks/rx_base.dart';
import '../models/all_event_response_model.dart';
import 'api.dart';

final class AllEventRx extends RxResponseInt<AllEventResponseModel> {
  final api = AllEventApi.instance;

  AllEventRx({required super.empty, required super.dataFetcher});

  ValueStream<AllEventResponseModel> get allEventRxStream => dataFetcher.stream;

  Future<bool> allEventRx() async {
    try {
      AllEventResponseModel data = await api.allEventApi();
      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  /* @override
  handleSuccessWithReturn(AllEventResponseModel data) {
    dataFetcher.sink.add(data);
    return true;
  } */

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
