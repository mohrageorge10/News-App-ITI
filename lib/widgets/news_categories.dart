import 'package:flutter/material.dart';
import 'package:news_app/core/app_colors.dart';
import 'package:news_app/core/app_text_styles.dart';

class NewsCategories extends StatefulWidget {
  const NewsCategories({super.key, required this.categories});

  final List<String> categories;

  @override
  State<NewsCategories> createState() => _NewsCategoriesState();
}

class _NewsCategoriesState extends State<NewsCategories> {
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 1,
      child: ListView.separated(
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = index;
              });
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(32),
                border: index == selectedIndex
                    ? Border.all(color: AppColors.yellow)
                    : Border.all(color: AppColors.black),
                color: index == selectedIndex
                    ? AppColors.yellow
                    : AppColors.white,
              ),
              child: Text(
                widget.categories[index],
                style: index == selectedIndex
                    ? AppTextStyles.kText16BlackBold
                    : AppTextStyles.kText16Black,
              ),
            ),
          );
        },
        separatorBuilder: (context, index) => SizedBox(width: 10),
        itemCount: widget.categories.length,
        shrinkWrap: true,
        physics: BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
      ),
    );
  }
}
