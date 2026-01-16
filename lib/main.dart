import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'core/helpers/helpers.dart';
import 'core/local_storage/local_storage.dart';
import 'core/localization/translation_service.dart';
import 'core/notification/messaging_config.dart';
import 'core/router/router.dart';
import 'core/service_locator/service_locator.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  EasyLocalization.ensureInitialized();
  try {
    await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform);
    await HiveServiceImpl.init();
    await DI.execute();
  } on Exception catch (e) {
    loggerWarn(e.toString());
  }

  SystemChrome.setPreferredOrientations(DeviceOrientation.values).then((_) {
    runApp(LocalizationService.rootWidget(child: const MyApp()));

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final context = navigatorKey.currentContext;

      if (context != null) {
        await MessagingConfig.initFirebaseMessaging();
        FirebaseMessaging.onBackgroundMessage(MessagingConfig.messageHandler);
      } else {
        loggerWarn('Navigator context is not available');
      }
    });
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return ScreenUtilInit(
          designSize: constraints.maxWidth > constraints.maxHeight
              ? const Size(1334, 750)
              : const Size(750, 1334),
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (context, _) {
            return AppRouter.getRootApp(
              context: context,
              scaffoldMessengerKey: scaffoldMessengerKey,
            );
          },
        );
      },
    );
  }
}

GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey =
    GlobalKey<ScaffoldMessengerState>();
