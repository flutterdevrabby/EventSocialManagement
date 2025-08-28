import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/exception_handler/data_source.dart';
import '../model/feed_all_comments_response_model.dart';


final class FeedAllCommentsApi {
  static final FeedAllCommentsApi _singleton = FeedAllCommentsApi._internal();
  FeedAllCommentsApi._internal();
  static FeedAllCommentsApi get instance => _singleton;

  Future<FeedAllCommentsResponseModel> feedAllCommentsApi({required int id}) async {
    try {
      Response response = await getHttp(Endpoints.feedAllComments(id: id));
      if (response.statusCode == 200 || response.statusCode == 201) {
        FeedAllCommentsResponseModel data = FeedAllCommentsResponseModel.fromRawJson(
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
