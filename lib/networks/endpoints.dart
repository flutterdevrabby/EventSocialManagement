// ignore_for_file: constant_identifier_names

const String url = "https://sandbox.iva.makeasy.pt";

final class NetworkConstants {
  NetworkConstants._();
  static const ACCEPT = "Accept";
  static const APP_KEY = "App-Key";
  static const ACCEPT_LANGUAGE = "Accept-Language";
  static const ACCEPT_LANGUAGE_VALUE = "pt";
  static const APP_KEY_VALUE = String.fromEnvironment("APP_KEY_VALUE");
  static const ACCEPT_TYPE = "application/json";
  static const AUTHORIZATION = "Authorization";
  static const CONTENT_TYPE = "content-Type";
}

final class PaymentGateway {
  PaymentGateway._();
  static String gateway(String orderId) => "";
}

final class Endpoints {
  Endpoints._();
  //backend_url

  //Authentication Section
  static String addVote() => "/wp-json/rdo-task-points/v1/vote";
  static String logIn() => "/wp-json/rdo-jwt-auth/v1/token";
  static String logout() => "/wp-json/rdo-jwt-auth/v1/logout";
  static String passwordReset() => "/wp-json/rdo-task-points/v1/request-password-reset";

  static String signup() => "/wp-json/rdo-task-points/v1/register-user";
  static String companyJobPosition() =>
      "/wp-json/rdo-task-points/v1/job-positions";

  static String userProfile({required int userId}) =>
      "/wp-json/rdo-task-points/v1/user?user_id=$userId";
  static String favorite({required int userId}) =>
      "/wp-json/rdo-task-points/v1/social-posts/get-favorites?user_id=$userId";
  static String coreTask({required int userId}) =>
      "/wp-json/rdo-task-points/v1/user-tasks/core-tasks?user_id=$userId";
  static String userProfileUpdate() =>
      "/wp-json/rdo-task-points/v1/update-user-profile";
  static String taskFilter({required int userId}) =>
      "/wp-json/rdo-task-points/v1/user-tasks/submitted-tasks?user_id=$userId";

  //Socail Bottom Bar
 static String socailPost({bool? isCompany, bool? trendings}) {
  final params = <String, String>{};
  if (isCompany != null) params['is_company_post'] = isCompany.toString();
  if (trendings != null) params['trendings'] = trendings.toString();

  if (params.isEmpty) return "/wp-json/rdo-task-points/v1/social-posts";

  final query = params.entries
      .map((e) => "${e.key}=${Uri.encodeComponent(e.value)}")
      .join('&');

  return "/wp-json/rdo-task-points/v1/social-posts?$query";
}

  static String getComments({required int id}) =>
      "/wp-json/rdo-task-points/v1/social-posts/comments?post_id=$id";
  static String getBookmarks({required int id}) =>
      "/wp-json/rdo-task-points/v1/social-posts/get-favorites?user_id=$id";

  static String submitSocialPost() =>
      "/wp-json/rdo-task-points/v1/submit-social-post";
  static String addLikePost() =>
      "/wp-json/rdo-task-points/v1/social-posts/like";
  static String addfavoritePost() =>
      "/wp-json/rdo-task-points/v1/social-posts/favorite";
  static String addCommentsPost() =>
      "/wp-json/rdo-task-points/v1/social-posts/comment";

  static String taskPost() =>
      "/wp-json/rdo-task-points/v1/user-tasks/submit-task";
  static String historytask({required int userId}) =>
      "/wp-json/rdo-task-points/v1/user-tasks/submitted-tasks?user_id=$userId";
  static String evoluation1Days({required int userId}) =>
      "/wp-json/rdo-task-points/v1/user-points/history?evolution=1d&user_id=$userId";
  static String evoluation7Days({required int userId}) =>
      "/wp-json/rdo-task-points/v1/user-points/history?evolution=7d&user_id=$userId";
  static String evoluation3W({required int userId}) =>
      "/wp-json/rdo-task-points/v1/user-points/history?evolution=3w&user_id=$userId";
  static String evoluation1Y({required int userId}) =>
      "/wp-json/rdo-task-points/v1/user-points/history?evolution=1y&user_id=$userId";
  static String rankingLevel({required int userId}) =>
      "/wp-json/rdo-task-points/v1/user-points/ranking?user_id=$userId";

      static String home({required int userId}) =>
      "/wp-json/rdo-task-points/v1/user?user_id=$userId";
      static String getVote() =>
      "/wp-json/rdo-task-points/v1/votings";

  /* // static String pro({required int categoryId}) => "/api/providers?category_id=$categoryId";
  static String providers({
    int? categoryId,
    double? latitude,
    double? longitude,
    int? subcategoryId,
    double? avgRating,
    int? radius,
  }) {
    return "/api/providers?category_id=$categoryId"
        "${longitude == null ? '' : '&longitude=$longitude'}"
        "${latitude == null ? '' : '&latitude=$latitude'}"
        "${subcategoryId == null ? '' : '&sub_category_id=$subcategoryId'}"
        "${radius == null ? '' : '&radius=$radius'}"
        "${avgRating == null ? '' : '&avg_rating=$avgRating'}";
  } */
}
