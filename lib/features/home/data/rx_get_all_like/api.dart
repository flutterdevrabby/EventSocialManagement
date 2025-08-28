import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/exception_handler/data_source.dart';
import '../model/feed_all_like_response_mode.dart';

final class FeedAllLikeApi {
  static final FeedAllLikeApi _singleton = FeedAllLikeApi._internal();
  FeedAllLikeApi._internal();
  static FeedAllLikeApi get instance => _singleton;

  Future<FeedAllLikeResponseModel> feedAllLikeApi({required int id}) async {
    try {
      Response response = await getHttp(Endpoints.feedAllLike(id: id));
      if (response.statusCode == 200 || response.statusCode == 201) {
        FeedAllLikeResponseModel data = FeedAllLikeResponseModel.fromRawJson(
          json.encode(response.data),
        );
        return data;
      } else {
        // Handle non-200 status code errors
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      // Handle generic errors
      rethrow;
    }
  }
}
