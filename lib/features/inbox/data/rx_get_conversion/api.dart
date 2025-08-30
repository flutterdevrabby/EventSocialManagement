import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/exception_handler/data_source.dart';
import '../model/chat_conversion_response_model.dart';

final class ChatConversionApi {
  static final ChatConversionApi _singleton = ChatConversionApi._internal();
  ChatConversionApi._internal();
  static ChatConversionApi get instance => _singleton;

  Future<ChatConversionResponseModel> chatConversionApi({
    required int userId,
  }) async {
    try {
      Response response = await getHttp(
        Endpoints.chatConversion(userId: userId),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        ChatConversionResponseModel data =
            ChatConversionResponseModel.fromRawJson(json.encode(response.data));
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
