import 'package:flutter/material.dart';
import 'package:news_app/core/app_colors.dart';
import 'package:news_app/core/app_text_styles.dart';

class SearchButton extends StatefulWidget {
  const SearchButton({
    super.key,
    required this.searchController,
    required this.onPressed,
  });
  final TextEditingController searchController;
  final VoidCallback onPressed;

  @override
  State<SearchButton> createState() => _SearchButtonState();
}

class _SearchButtonState extends State<SearchButton> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: widget.searchController.text.isNotEmpty ? widget.onPressed : null,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        minimumSize: const Size(double.infinity, 50),
      ),
      child: Text("Search", style: AppTextStyles.kText16WhiteBold),
    );
  }
}
