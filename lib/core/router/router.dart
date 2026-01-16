import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/theme.dart';
import '../service_locator/service_locator.dart';

import '../../main.dart';
import '../widgets/widgets.dart';
import '../../features/auth/presentation/screens/splash_view.dart';
import '../../features/auth/presentation/screens/onboarding_view.dart';
import '../../features/auth/presentation/screens/login_view.dart';
import '../../features/auth/presentation/screens/register_view.dart';
import '../../features/auth/presentation/screens/otp_view.dart';
import '../../features/auth/presentation/screens/forgot_password_view.dart';
import '../../features/auth/presentation/screens/reset_password_view.dart';
import '../../features/auth/presentation/screens/main_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../features/auth/presentation/blocs/forgot_password/forgot_password_bloc.dart';
import '../../features/auth/presentation/blocs/reset_password/reset_password_bloc.dart';
import '../../features/auth/presentation/blocs/verify_otp/verify_otp_bloc.dart';
// Home Feature
import '../../features/home/presentation/screens/user_home_view.dart';
import '../../features/home/presentation/screens/admin_home_view.dart';
import '../../features/home/presentation/screens/manager_home_view.dart';
import '../../features/home/presentation/screens/profile_view.dart';
import '../../features/home/presentation/screens/users_list_view.dart';
import '../../features/home/presentation/screens/reports_list_view.dart';

part 'app_router.dart';
part 'routes.dart';
