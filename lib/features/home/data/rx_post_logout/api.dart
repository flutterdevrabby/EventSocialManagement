import 'dart:convert';

import 'package:dio/dio.dart';
import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';
import '../model/logout_response_model.dart';

final class LogoutApi {

  LogoutApi._internal();
  static final LogoutApi _singleton = LogoutApi._internal();

  static LogoutApi get instance => _singleton;

  Future<LogoutResponseModel> logoutApi() async {
    try {
      Response response = await postHttp(Endpoints.logout());
      if (response.statusCode == 200 || response.statusCode == 201) {
        LogoutResponseModel data = LogoutResponseModel.fromRawJson(json.encode(response.data));
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (e) {
      rethrow;
    }
  }
}