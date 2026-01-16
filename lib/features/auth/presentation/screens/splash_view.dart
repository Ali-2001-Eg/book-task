import 'package:book_task/core/local_storage/local_storage.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/router.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/widgets.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      final user = HiveServiceImpl.instance.getCachedUserModel();

      if (mounted) {
        if (user == null) {
          context.go(Routes.onboarding);
        } else {
          if (user.userData?.role == 'admin') {
            context.go(Routes.adminHome);
          } else if (user.userData?.role == 'user') {
            context.go(Routes.userHome);
          } else {
            context.go(Routes.managerHome);
          }
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: AppColors.primaryGradient),
        child: Center(
          child: Label(
            text: 'Book App',
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
        ),
      ),
    );
  }
}
