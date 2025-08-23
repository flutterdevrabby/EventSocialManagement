import 'dart:developer';
import 'package:collegepark50_app/features/venue_details/data/model/venue_rating_reponse_model.dart';
import 'package:collegepark50_app/helpers/all_routes.dart';
import 'package:collegepark50_app/helpers/navigation_service.dart';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import '../../../../../../helpers/strean_cleaner.dart';
import '../../../../../../helpers/toast.dart';
import '../../../../../../networks/rx_base.dart';
import 'api.dart';

final class VenueRatingRx extends RxResponseInt<VenueRatingResponseModel> {
  final api = VenueRatingApi.instance;

  VenueRatingRx({required super.empty, required super.dataFetcher});

  ValueStream<VenueRatingResponseModel> get venueRatingRxStream =>
      dataFetcher.stream;

  Future<bool> venueRatingRx({
    required String comment,
    required String rating,
    required int id,
  }) async {
    try {
      VenueRatingResponseModel data = await api.venueRatingApi(
        comment: comment,
        id: id,
        rating: rating,
      );
      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleSuccessWithReturn(VenueRatingResponseModel data) {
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
