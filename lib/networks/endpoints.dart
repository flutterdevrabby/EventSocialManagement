// ignore_for_file: constant_identifier_names

const String url = "https://collegepark.softvencefsd.xyz/api";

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
  static String signup() => "/register";
  static String signupotp() => "/register-otp-verify";
  static String signIn() => "/login";
  static String forgetPassword() => "/forgot-password";
  static String forgetPasswordOtp() => "/verify-otp";
  static String forgetPasswordResendOtp() => "/resend-otp";
  static String resetPassword() => "/reset-password";
  static String logout() => "/logout";
  static String updateRole() => "/update-role";

  // Profile BottomBar  api

  static String userPost() => "/post/index";
  static String deletePost({required int postId}) => "/post/delete/$postId";
  static String likeUnlikePost({required int postId}) => "/post/delete/$postId";
  static String friends() => "/friends";
  static String followers() => "/followers";
  static String followings() => "/followings";
  static String gallery() => "/gallery";

  // Home
  static String allUserPost() => "/post/all";
  static String feedLikeUnlike({required int id}) => "/post/like/$id";
  static String feedAllLike({required int id}) => "/post/like/index/$id";
  static String feedAllComments({required int id}) => "/post/comment/list/$id";
  // Event Section
  static String allEvent() => "/event";
  static String upcommingEvent() => "/event/upcoming";
  static String pastEvent() => "/event/past";
  static String myEvent() => "/event/my";
  static String venueList() => "/venue/list";
  static String createEvent() => "/event/store";
    static String deleteEvent({required int id}) => "/event/delete/$id";

  // Venue
  static String venue() => "/venue";
  static String venueRating({required int id}) => "/venue/reviews/$id";

  // Manage Profile
  static String profile() => "/profile";
  static String updateProfile() => "/update-profile";

  // Create Post
  static String createPost() => "/post/store";

  ///update-location
  static String updateLocation() => "/update-location";

  // Chat
  static String chatList() => "/auth/chat/list";
  static String sendMessage({required int userId}) => "/auth/chat/send/$userId";
  static String chatConversion({required int userId}) =>
      "/auth/chat/conversation/$userId";
}
