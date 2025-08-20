import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../helpers/all_routes.dart';
import '../../../../../helpers/navigation_service.dart';
import '../../../../../helpers/toast.dart';
import '../../../../../networks/rx_base.dart';
import '../../../../helpers/strean_cleaner.dart';
import '../models/venue_list_response_model.dart';
import 'api.dart';

final class VenueListRx extends RxResponseInt<VenueListResponseModel> {
  final api = VenueListApi.instance;

  VenueListRx({required super.empty, required super.dataFetcher});

  ValueStream<VenueListResponseModel> get venueListRxStream =>
      dataFetcher.stream;

  Future<VenueListResponseModel> venueListRx() async {
    try {
      VenueListResponseModel data = await api.venueListApi();
      handleSuccessWithReturn(data);
      return data;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  /*   @override
  handleSuccessWithReturn(AllPostAuthUserResponseModel data) {
    dataFetcher.sink.add(data);
    return true;
  } */

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException) {
      final statusCode = error.response?.statusCode;
      final errorMessage =
          error.response?.data["message"]?.toString() ?? 'Something went wrong';

      if (statusCode == 400) {
        ToastUtil.showShortToast(title: 'Warning', message: errorMessage);
      } else if (statusCode == 401) {
        totalDataClean();
        ToastUtil.showShortToast(title: 'Warning', message: errorMessage);
        NavigationService.navigateToReplacement(Routes.signinScreen);
      } else {
        ToastUtil.showShortToast(title: 'Warning', message: errorMessage);
      }
    }
    dataFetcher.sink.addError(error);
    return false;
  }
}
