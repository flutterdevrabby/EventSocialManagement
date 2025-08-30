import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import '../../../../../helpers/all_routes.dart';
import '../../../../../helpers/navigation_service.dart';
import '../../../../../helpers/toast.dart';
import '../../../../../networks/rx_base.dart';
import '../../../../helpers/strean_cleaner.dart';
import '../model/chat_list_response_model.dart';
import 'api.dart';

final class ChatListRx extends RxResponseInt<ChatListResponseModel> {
  final api = ChatListApi.instance;

  ChatListRx({required super.empty, required super.dataFetcher});

  ValueStream<ChatListResponseModel> get chatListRxStream =>
      dataFetcher.stream;

  Future<bool> chatListRx() async {
    try {
      ChatListResponseModel data = await api.chatListApi();
      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleSuccessWithReturn(ChatListResponseModel data) {
    dataFetcher.sink.add(data);
    return true;
  }

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException) {
      final statusCode = error.response?.statusCode;
      final errorMessage =
          error.response?.data["message"]?.toString() ?? 'Something went wrong';

      if (statusCode == 400) {
        ToastUtil.showShortToast(title: 'Warning', message: errorMessage);
      } else if (statusCode == 401) {
        totalDataClean();
        ToastUtil.showShortToast(title: 'Warning', message: errorMessage);
        NavigationService.navigateToReplacement(Routes.signinScreen);
      } else {
        ToastUtil.showShortToast(title: 'Warning', message: errorMessage);
      }
    }
    dataFetcher.sink.addError(error);
    return false;
  }
}
