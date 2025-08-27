import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../../../../networks/dio/dio.dart';
import '../../../../../../networks/endpoints.dart';
import '../../../../../../networks/exception_handler/data_source.dart';
import '../model/location_preferences_response_model.dart';

final class LocationPreferencesApi {
  static final LocationPreferencesApi _singleton =
      LocationPreferencesApi._internal();
  LocationPreferencesApi._internal();

  static LocationPreferencesApi get instance => _singleton;

  Future<LocationPreferencesResponseModel> signInApi({
    String? address,
    String? city,
    String? state,
    String? zipCode,
    String? latitude,
    String? longitude,
  }) async {
    try {
      FormData data = FormData.fromMap({
        "address": address,
        "city": city,
        "state": state,
        "zip_code": zipCode,
        "latitude": latitude,
        "longitude": longitude,
      });
      Response response = await postHttp(Endpoints.updateLocation(), data);
      if (response.statusCode == 200 || response.statusCode == 201) {
        LocationPreferencesResponseModel data =
            LocationPreferencesResponseModel.fromRawJson(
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
