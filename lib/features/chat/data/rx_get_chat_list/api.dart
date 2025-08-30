import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/exception_handler/data_source.dart';
import '../model/chat_list_response_model.dart';


final class ChatListApi {
  static final ChatListApi _singleton = ChatListApi._internal();
  ChatListApi._internal();
  static ChatListApi get instance => _singleton;

  Future<ChatListResponseModel> chatListApi() async {
    try {
      Response response = await getHttp(Endpoints.chatList());
      if (response.statusCode == 200 || response.statusCode == 201) {
        ChatListResponseModel data = ChatListResponseModel.fromRawJson(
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
