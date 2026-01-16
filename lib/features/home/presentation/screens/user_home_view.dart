import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/local_storage/local_storage.dart';
import '../../../../core/router/router.dart';
import '../../../../core/service_locator/service_locator.dart';
import '../widgets/welcome_header.dart';
import '../widgets/home_action_button.dart';

class UserHomeView extends StatelessWidget {
  const UserHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final user = getIt<IUserCache>().getCachedUserModel();
    final userName = user?.userData?.name ?? 'User';

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              WelcomeHeader(userName: userName),
              const Spacer(),
              Center(
                child: HomeActionButton(
                  title: 'Profile',
                  icon: Icons.person,
                  onPressed: () => context.push(Routes.profile),
                ),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
