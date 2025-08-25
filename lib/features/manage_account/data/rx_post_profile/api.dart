import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';

import '../../../../../../networks/dio/dio.dart';
import '../../../../../../networks/endpoints.dart';
import '../../../../../../networks/exception_handler/data_source.dart';
import '../model/update_profile_response.dart';

final class UpdateProfileApi {
  static final UpdateProfileApi _singleton = UpdateProfileApi._internal();
  UpdateProfileApi._internal();

  static UpdateProfileApi get instance => _singleton;

  Future<UpdateProfileResponseModel> updateProfileApi({
    File? avatar,
    required String fName,
    required String lName,
    String? profession,
    String? gender,
    String? country,
    String? age,
    String? address,
  }) async {
    try {
      FormData fromMap = FormData.fromMap({
        if (avatar != null)
          "avatar": await MultipartFile.fromFile(
            avatar.path,
            filename: avatar.path.split('/').last,
          ),
        "f_name": fName,
        "l_name": lName,
        "profession": profession,
        "gender": gender,
        "country": country,
        "age": age,
        "address": address,
      });
      Response response = await postHttp(Endpoints.updateProfile(), fromMap);
      if (response.statusCode == 200 || response.statusCode == 201) {
        UpdateProfileResponseModel data =
            UpdateProfileResponseModel.fromRawJson(json.encode(response.data));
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
