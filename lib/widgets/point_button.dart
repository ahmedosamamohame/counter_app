import 'package:counter_app/core/constants/app_colors.dart';
import 'package:counter_app/core/constants/app_styles.dart';
import 'package:flutter/material.dart';

class PointButton extends StatelessWidget {
  const PointButton({super.key, required this.title, required this.onPressed});

  final String title;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        minimumSize: const Size(150, 50),
      ),
      onPressed: onPressed,
      child: Text(title, style: AppStyles.buttonText),
    );
  }
}
