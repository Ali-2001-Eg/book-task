import 'package:book_task/core/local_storage/local_storage.dart';
import 'package:easy_localization/easy_localization.dart';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../extensions/extensions.dart';
import 'package:get_it/get_it.dart';

import '../../main.dart';
import '../helpers/helpers.dart';
import '../http/http.dart';

import '../../features/auth/presentation/blocs/login/login_bloc.dart';
import '../../features/auth/presentation/blocs/register/register_bloc.dart';
import '../../features/auth/presentation/blocs/verify_otp/verify_otp_bloc.dart';
import '../../features/auth/presentation/blocs/forgot_password/forgot_password_bloc.dart';
import '../../features/auth/presentation/blocs/reset_password/reset_password_bloc.dart';
import '../../features/auth/data/data_sources/auth_data_source.dart';
// Home Feature
import '../../features/home/data/data_sources/users_data_source.dart';
import '../../features/home/data/data_sources/profile_data_source.dart';
import '../../features/home/data/data_sources/reports_data_source.dart';
import '../../features/home/presentation/blocs/users/users_bloc.dart';
import '../../features/home/presentation/blocs/profile/profile_bloc.dart';
import '../../features/home/presentation/blocs/reports/reports_bloc.dart';

part 'init/init.dart';
part 'shared_service_locator/shared_service_locator.dart';
part 'hive_service_locator/hive_service_locator.dart';
part 'home_service_locator/home_service_locator.dart';
part 'auth_service_locator/auth_service_locator.dart';
