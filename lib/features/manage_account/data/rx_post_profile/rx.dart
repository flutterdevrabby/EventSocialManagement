import 'dart:developer';
import 'dart:io';

import 'package:collegepark50_app/helpers/all_routes.dart';
import 'package:collegepark50_app/helpers/navigation_service.dart';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../../helpers/strean_cleaner.dart';
import '../../../../../../helpers/toast.dart';
import '../../../../../../networks/rx_base.dart';
import '../model/update_profile_response.dart';
import 'api.dart';

final class UpdateProfileRx extends RxResponseInt<UpdateProfileResponseModel> {
  final api = UpdateProfileApi.instance;

  UpdateProfileRx({required super.empty, required super.dataFetcher});

  ValueStream<UpdateProfileResponseModel> get updateProfileRxStream =>
      dataFetcher.stream;

  Future<bool> updateProfileRx({
    File? avatar,
    required String fName,
    required String lName,
    String? profession,
    String? gender,
    String? country,
    String? age,
    String? address,
  }) async {
    try {
      UpdateProfileResponseModel data = await api.updateProfileApi(
        fName: fName,
        lName: lName,
        address: address,
        age: age,
        avatar: avatar,
        country: country,
        gender: gender,
        profession: profession,
      );
      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleSuccessWithReturn(UpdateProfileResponseModel data) {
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
  }
}
