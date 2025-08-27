import 'dart:developer';
import 'package:collegepark50_app/helpers/all_routes.dart';
import 'package:collegepark50_app/helpers/navigation_service.dart';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import '../../../../../../helpers/strean_cleaner.dart';
import '../../../../../../helpers/toast.dart';
import '../../../../../../networks/rx_base.dart';
import '../model/location_preferences_response_model.dart';
import 'api.dart';

final class LocationPreferencesRx
    extends RxResponseInt<LocationPreferencesResponseModel> {
  final api = LocationPreferencesApi.instance;

  LocationPreferencesRx({required super.empty, required super.dataFetcher});

  ValueStream<LocationPreferencesResponseModel>
  get locationPreferencesRxStream => dataFetcher.stream;

  Future<bool> locationPreferencesRx({
    String? address,
    String? city,
    String? state,
    String? zipCode,
    String? latitude,
    String? longitude,
  }) async {
    try {
      LocationPreferencesResponseModel data = await api.signInApi();
      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleSuccessWithReturn(LocationPreferencesResponseModel data) {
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
