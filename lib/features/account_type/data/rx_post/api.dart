import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../../../networks/dio/dio.dart';
import '../../../../../../networks/endpoints.dart';
import '../../../../../../networks/exception_handler/data_source.dart';
import '../model/account_type_response_model.dart';

final class AccountTypeApi {
  static final AccountTypeApi _singleton = AccountTypeApi._internal();
  AccountTypeApi._internal();

  static AccountTypeApi get instance => _singleton;

  Future<AccountTypeResponseModel> accountTypeApi({
    required String role,
   
  }) async {
    try {
      FormData data = FormData.fromMap({"role": role});
      Response response = await postHttp(Endpoints.updateRole(), data);
      if (response.statusCode == 200 || response.statusCode == 201) {
        AccountTypeResponseModel data = AccountTypeResponseModel.fromRawJson(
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
