import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../../../../networks/dio/dio.dart';
import '../../../../../../networks/endpoints.dart';
import '../../../../../../networks/exception_handler/data_source.dart';
import '../models/delete_event_response_model.dart';

final class DeleteEventApi {
  static final DeleteEventApi _singleton = DeleteEventApi._internal();
  DeleteEventApi._internal();

  static DeleteEventApi get instance => _singleton;

  Future<DeleteEventResponseModel> deleteEventApi({required int id}) async {
    try {
      Response response = await deleteHttp(Endpoints.deleteEvent(id: id));
      if (response.statusCode == 200 || response.statusCode == 201) {
        DeleteEventResponseModel data = DeleteEventResponseModel.fromRawJson(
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
