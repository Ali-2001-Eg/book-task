import 'package:flutter/material.dart';
import '../../../../core/widgets/widgets.dart';

class HomeActionButton extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onPressed;

  const HomeActionButton({
    super.key,
    required this.title,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: CustomElevatedButton.bordered(
        title: title,
        context: context,
        onPressed: onPressed,
      ),
    );
  }
}
