import 'package:flutter/material.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../../core/theme/theme.dart';

class SocialLoginButtons extends StatelessWidget {
  final VoidCallback onGooglePressed;

  const SocialLoginButtons({
    super.key,
    required this.onGooglePressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            const Expanded(child: Divider()),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Label(
                text: 'Or login with',
                style: AppTextTheme.bodyMedium.copyWith(color: Colors.grey),
              ),
            ),
            const Expanded(child: Divider()),
          ],
        ),
        const SizedBox(height: 20),
        CustomElevatedButton.bordered(
          title: 'Google',
          onPressed: onGooglePressed,
          context: context,
          backgroundColor: Colors.white,
          textColor: AppColors.color1,
          side: BorderSide(color: Colors.grey[300]!),
        ),
      ],
    );
  }
}
