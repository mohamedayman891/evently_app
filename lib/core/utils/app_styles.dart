import 'package:evently_app/core/utils/app_colors.dart';
import 'package:flutter/material.dart';

abstract class AppStyles {
  static const lightText20SemiBold = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.lightTextColor,
  );
  static const grey16Regular = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.grayColor,
  );
  static const lightPrimry18Median = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w500,
    color: AppColors.lightPrimaryColor,
  );
  static const white14SemiBold = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.lightBgColor,
  );
  static const lightPrimary14Regular = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: AppColors.lightPrimaryColor,
  );
  static const grey14regular = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: AppColors.grayColor,
  );
  static const light20Median = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w500,
    color: AppColors.lightBgColor,
  );
  static const primary24SemiBold = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    color: AppColors.lightPrimaryColor,
  );
}
