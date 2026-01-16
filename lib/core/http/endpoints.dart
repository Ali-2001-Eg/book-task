part of 'http.dart';

abstract interface class Endpoints {
  static const String baseUrl = 'https://shaarapp.com/user_managment/api/v1';
  static const String login = "/login";
  static const String register = "/register";
  static const String forgotPassword = "/forgot-password";
  static const String resetPassword = "/reset-password";
  static const String socialLogin = "/social-login";
  static const String verifyOtp = "/verify";
  static const String users = "/users";
  static const String reports = "/reports";
  static const String profile = "/profile";
}
