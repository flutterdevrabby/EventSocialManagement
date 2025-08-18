import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../../../../networks/dio/dio.dart';
import '../../../../../../networks/endpoints.dart';
import '../../../../../../networks/exception_handler/data_source.dart';
import '../models/all_event_response_model.dart';

final class AllEventApi {
  static final AllEventApi _singleton = AllEventApi._internal();
  AllEventApi._internal();

  static AllEventApi get instance => _singleton;

  Future<AllEventResponseModel> allEventApi() async {
    try {
      Response response = await getHttp(Endpoints.allEvent());
      if (response.statusCode == 200 || response.statusCode == 201) {
        AllEventResponseModel data = AllEventResponseModel.fromRawJson(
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
