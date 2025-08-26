import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:rxdart/streams.dart';

import '../../../../helpers/toast.dart';
import '../../../../networks/rx_base.dart';
import '../model/feed_like_unlike_response_model.dart';
import 'api.dart';

final class FeedLikeUnlikeRx
    extends RxResponseInt<FeedLikeUnlikeResponseModel> {
  final api = FeedLikeUnlikeApi.instance;

  FeedLikeUnlikeRx({required super.empty, required super.dataFetcher});
  ValueStream<FeedLikeUnlikeResponseModel> get feedLikeUnlikeRxStream =>
      dataFetcher.stream;

  Future<bool> feedLikeUnlikeRx({required int id}) async {
    try {
      FeedLikeUnlikeResponseModel data = await api.feedLikeUnlikeApi(id: id);
      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleSuccessWithReturn(FeedLikeUnlikeResponseModel data) async {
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
