part of 'router.dart';

abstract interface class Routes {
  static const String initial = "/";
  static const String splash = "/splash";
  static const String onboarding = "/onboarding";
  static const String login = "/login";
  static const String register = "/register";
  static const String otp = "/otp";
  static const String forgotPassword = "/forgot-password";
  static const String forgotPasswordOtp = "/forgot-password/otp";
  static const String resetPassword = "/forgot-password/reset";
  static const String accountCreated = "/account-created";

  // Lost Phone Flow
  static const String lostPhone = "/lost-phone";
  static const String lostPhoneVerify = "/lost-phone/verify";
  static const String newPhone = "/lost-phone/new-phone";
  static const String phoneChangedSuccess = "/lost-phone/success";

  // Main App Routes
  static const String main = "/main";
  static const String home = "/main/home";
  static const String stamps = "/main/stamps";
  static const String collection = "/main/collection";
  static const String profile = "/profile";
  static const String camera = "/camera";

  // Role-based Home Routes
  static const String userHome = "/home/user";
  static const String adminHome = "/home/admin";
  static const String managerHome = "/home/manager";
  static const String usersList = "/users";
  static const String reportsList = "/reports";
}
