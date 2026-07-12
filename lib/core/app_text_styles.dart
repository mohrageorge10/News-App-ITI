import 'package:flutter/material.dart';
import 'package:news_app/core/app_colors.dart';

class AppTextStyles {
  static const kText12Black = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
  );

  static const kText12BlackBold = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.bold,
  );

  static const kText16Black = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
  );

  static const kText18Black = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
  );

  static const kText16BlackBold = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
  );

  static const kText10Grey = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w600,
    color: Colors.grey,
  );

  static const kText12Grey = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: Color(0xff6D6265),
  );

  static const kText12Blue = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w700,
    color: AppColors.blue,
  );

  static const kText12White = TextStyle(
    color: AppColors.white,
    fontWeight: FontWeight.w500,
    fontSize: 12,
  );

  static const kText16WhiteBold = TextStyle(
    color: AppColors.white,
    fontWeight: FontWeight.bold,
    fontSize: 16,
  );
}
