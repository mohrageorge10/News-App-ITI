import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/app_colors.dart';
import 'package:news_app/core/app_text_styles.dart';
import 'package:news_app/features/home/cubit/home_cubit.dart';
import 'package:news_app/features/search/search_mixin.dart';
import 'package:news_app/widgets/search_bar.dart';
import 'package:news_app/widgets/search_results_list.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> with SearchMixin {
  @override
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit()..getHomeData(),
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                SearchBarWidget(
                  searchController: searchController,
                  focusNode: searchFocusNode,
                ),

                Expanded(
                  child: BlocBuilder<HomeCubit, HomeState>(
                    builder: (context, state) {
                      if (state is HomeLoading) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (state is HomeFailure) {
                        return Center(
                          child: Text(
                            state.msg,
                            style: AppTextStyles.kText16BlackBold,
                          ),
                        );
                      }
                      if (state is HomeSuccess) {
                        return SearchResultsList(state: state);
                      }
                      return SizedBox();
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
