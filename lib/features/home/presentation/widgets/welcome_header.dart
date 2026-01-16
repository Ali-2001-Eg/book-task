import 'package:flutter/material.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/widgets.dart';

class WelcomeHeader extends StatelessWidget {
  final String userName;

  const WelcomeHeader({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Label(
          text: 'Welcome Back!',
          style: AppTextTheme.headlineLarge.copyWith(
            color: AppColors.color1,
          ),
        ),
        const SizedBox(height: 8),
        Label(
          text: userName,
          style: AppTextTheme.displayLarge.copyWith(
            color: AppColors.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
