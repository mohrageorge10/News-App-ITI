
import 'package:flutter/material.dart';
import 'package:news_app/core/app_text_styles.dart';

class Header extends StatelessWidget {
  const Header({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        Text(
          "Show More",
          style: AppTextStyles.kText12Blue
        ),
      ],
    );
  }
}
