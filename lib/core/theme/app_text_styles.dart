import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {

  AppTextStyles._();

  static const heading = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: AppColors.black,
  );

  static const title = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.black,
  );

  static const body = TextStyle(
    fontSize: 14,
    color: AppColors.black,
  );

  static const price = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: Colors.green,
  );

}