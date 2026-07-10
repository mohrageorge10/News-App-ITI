import 'package:curved_labeled_navigation_bar/curved_navigation_bar.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar_item.dart';
import 'package:flutter/material.dart';
import 'package:news_app/core/app_colors.dart';
import 'package:news_app/core/app_text_styles.dart';
import 'package:news_app/features/home/home.dart';
import 'package:news_app/features/search/search_screen.dart';

class NavScreen extends StatefulWidget {
  const NavScreen({super.key});

  @override
  State<NavScreen> createState() => _NavScreenState();
}

class _NavScreenState extends State<NavScreen> {
  int _page = 0;
  final GlobalKey<CurvedNavigationBarState> _bottomNavigationKey = GlobalKey();
  late List<Widget> pages = [
    Home(),
    SearchScreen(),
    Container(child: Center(child: Text("Save"))),
  ];

  @override
  Widget build(BuildContext context) {
    List<CurvedNavigationBarItem> navBarItems = [
      CurvedNavigationBarItem(
        child: Icon(
          _page == 0 ? Icons.home : Icons.home_outlined,
          color: AppColors.white,
        ),
        label: _page == 0 ? 'Home' : null,
        labelStyle: AppTextStyles.kText12White,
      ),
      CurvedNavigationBarItem(
        child: Icon(
          _page == 1 ? Icons.search : Icons.search,
          color: AppColors.white,
        ),
        label: _page == 1 ? 'Search' : null,
        labelStyle: AppTextStyles.kText12White,
      ),
      CurvedNavigationBarItem(
        child: Icon(
          _page == 2 ? Icons.bookmark : Icons.bookmark_border,
          color: AppColors.white,
        ),
        label: _page == 2 ? 'Save' : null,
        labelStyle: AppTextStyles.kText12White,
      ),
    ];

    return Scaffold(
      bottomNavigationBar: CurvedNavigationBar(
        key: _bottomNavigationKey,
        index: 0,
        items: navBarItems,
        color: AppColors.primary,
        buttonBackgroundColor: AppColors.yellow,
        backgroundColor: Colors.transparent,
        animationCurve: Curves.easeInOut,
        animationDuration: Duration(milliseconds: 400),
        onTap: (index) {
          setState(() {
            _page = index;
          });
        },
        letIndexChange: (index) => true,
      ),
      body: pages[_page],
    );
  }
}
