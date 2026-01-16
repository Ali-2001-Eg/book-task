import 'package:flutter/material.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/widgets.dart';

class MainView extends StatelessWidget {
  const MainView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.home_rounded, size: 100, color: AppColors.primary),
            const SizedBox(height: 20),
            Label(
              text: 'Main Screen Placeholder',
              style: AppTextTheme.headlineLarge,
            ),
            const SizedBox(height: 10),
            Label(
              text: 'Successful Authentication!',
              style: AppTextTheme.bodyLarge.copyWith(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
