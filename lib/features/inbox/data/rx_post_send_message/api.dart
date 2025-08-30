import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../../../../networks/dio/dio.dart';
import '../../../../../../networks/endpoints.dart';
import '../../../../../../networks/exception_handler/data_source.dart';
import '../model/send_message_response_model.dart';

final class SendMessageApi {
  static final SendMessageApi _singleton = SendMessageApi._internal();
  SendMessageApi._internal();

  static SendMessageApi get instance => _singleton;

  Future<SendMessageResponseModel> sendMessageApi({
    required int userId,
    required String text,
  }) async {
    try {
      FormData data = FormData.fromMap({"text": text});
      Response response = await postHttp(
        Endpoints.sendMessage(userId: userId),
        data,
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        SendMessageResponseModel data = SendMessageResponseModel.fromRawJson(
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
