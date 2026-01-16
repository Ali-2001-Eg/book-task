import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/router.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/widgets.dart';

class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            Icon(Icons.auto_stories_rounded,
                size: 120, color: AppColors.color1),
            const SizedBox(height: 40),
            Label(
              text: 'Welcome to Book App',
              style: AppTextTheme.headlineLarge.copyWith(color: AppColors.color1),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Label(
              text:
                  'Discover your next favorite book and manage your collection effortlessly.',
              style: AppTextTheme.bodyMedium.copyWith(color: Colors.grey[600]),
              textAlign: TextAlign.center,
              maxLines: 3,
            ),
            const Spacer(),
            CustomElevatedButton.filled(
              title: 'Get Started',
              onPressed: () => context.go(Routes.login),
              context: context,
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
