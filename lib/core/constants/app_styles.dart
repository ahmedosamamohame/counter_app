import 'package:counter_app/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

abstract class AppStyles {
  static const TextStyle appBarTitle = TextStyle(color: AppColors.appBarText);
  static const TextStyle teamName =
      TextStyle(color: AppColors.text, fontSize: 32);
  static const TextStyle teamScore =
      TextStyle(color: AppColors.text, fontSize: 80);
  static const TextStyle buttonText = TextStyle(color: AppColors.text);
}
