import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/app_colors.dart';
import 'package:news_app/core/app_text_styles.dart';
import 'package:news_app/features/home/cubit/home_cubit.dart';
import 'package:news_app/widgets/search_results_list.dart';

class SearchResults extends StatelessWidget {
  const SearchResults({super.key, required this.query});
  final String query;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit()..getSearchData(query: query),
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: AppBar(
          backgroundColor: AppColors.white,
          centerTitle: true,
          title: const Text(
            "Search Results",
            style: AppTextStyles.kText18Black,
          ),
        ),
        body: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            if (state is HomeLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is HomeFailure) {
              return Center(
                child: Text(state.msg, style: AppTextStyles.kText16BlackBold),
              );
            }
            if (state is HomeSuccess) {
              return SearchResultsList(state: state);
            }
            return SizedBox();
          },
        ),
      ),
    );
  }
}
