import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/app_colors.dart';
import 'package:news_app/features/home/cubit/home_cubit.dart';
import 'package:news_app/widgets/articles.dart';
import 'package:news_app/widgets/header.dart';
import 'package:news_app/widgets/news_categories.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> categories = [
      "All",
      "Politic",
      "Sport",
      "Education",
      "Health",
      "Business",
      "Entertainment",
      "Science",
    ];
    // 1. BlocProvider on Scaffold
    return BlocProvider(
      // .. ==> بقوله هات الداتا من getHomeData اول ما الشاشة تفتح
      create: (context) => HomeCubit()..getHomeData(),
      child: Scaffold(
        backgroundColor: AppColors.white,
        drawer: Drawer(),

        appBar: AppBar(
          backgroundColor: AppColors.white,
          scrolledUnderElevation: 0,

          actions: [
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.search, color: AppColors.black),
            ),
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.notifications_outlined, color: AppColors.black),
            ),
          ],
        ),
        //2. BlocBuilder on body
        body: BlocBuilder<HomeCubit, HomeState>(
          // شبه setState
          builder: (context, state) {
            //3. Handle States
            // ========== Loading State ==========
            if (state is HomeLoading) {
              return Center(child: CircularProgressIndicator());
            }

            // ========== Failure State ==========
            if (state is HomeFailure) {
              return Center(child: Text(state.msg));
            }

            // ========== Success State ==========
            if (state is HomeSuccess) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Column(
                  children: [
                    Header(title: "Breaking News"),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.network(
                          state.model[0].urlToImage ??
                              'https://www.google.com/imgres?q=images&imgurl=https%3A%2F%2Fimg.magnific.com%2Ffree-photo%2Fcourage-man-jump-through-gap-hill-business-concept-idea_1323-262.jpg%3Fsemt%3Dais_hybrid%26w%3D740%26q%3D80&imgrefurl=https%3A%2F%2Fwww.magnific.com%2Ffree-photos-vectors%2Flife-change&docid=bgfoSqN_phuCKM&tbnid=2F771NtejnF3pM&vet=12ahUKEwjs-fvTp8WVAxVFwQIHHc0YBXwQnPAOegQIORAA..i&w=740&h=494&hcb=2&ved=2ahUKEwjs-fvTp8WVAxVFwQIHHc0YBXwQnPAOegQIORAA',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),

                    NewsCategories(categories: categories),
                    SizedBox(height: 8),
                    Header(title: 'News For You'),
                    Articles(state: state),
                  ],
                ),
              );
            }
            return SizedBox();
          },
        ),
      ),
    );
  }
}
