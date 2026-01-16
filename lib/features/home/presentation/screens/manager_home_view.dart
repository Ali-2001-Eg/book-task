import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/local_storage/local_storage.dart';
import '../../../../core/router/router.dart';
import '../../../../core/service_locator/service_locator.dart';
import '../widgets/welcome_header.dart';
import '../widgets/home_action_button.dart';

class ManagerHomeView extends StatelessWidget {
  const ManagerHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final user = getIt<IUserCache>().getCachedUserModel();
    final userName = user?.userData?.name ?? 'Manager';

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              WelcomeHeader(userName: userName),
              const SizedBox(height: 60),
              HomeActionButton(
                title: 'Profile',
                icon: Icons.person,
                onPressed: () => context.push(Routes.profile),
              ),
              const SizedBox(height: 16),
              HomeActionButton(
                title: 'Get All Users',
                icon: Icons.people,
                onPressed: () => context.push(Routes.usersList),
              ),
              const SizedBox(height: 16),
              HomeActionButton(
                title: 'View Reports',
                icon: Icons.report,
                onPressed: () => context.push(Routes.reportsList),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
