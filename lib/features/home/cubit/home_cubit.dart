import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/Models/article_model.dart';
import 'package:news_app/core/api_constants.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());
  // ============= Dio Object =============
  final Dio dio = Dio();

  // ============= Get Home Data =============
  Future<void> getHomeData() async {
    try {
      emit(HomeLoading());
      final Response response = await dio.get(
        "${ApiConstants.baseUrl}${ApiConstants.topHeadlines}",
        queryParameters: {
          ApiConstants.country: "us",
          ApiConstants.apiKey: ApiConstants.apiKeyValue,
        },
      );

    final articles = response.data[ApiConstants.articles] as List;
    final data = articles.map((art) => ArticleModel.fromJson(art)).toList();

      emit(HomeSuccess(data));
    }on DioException catch (e) {
      
      emit(HomeFailure(e.message??"Error found"));
    }
    catch (e) {
      emit(HomeFailure(e.toString()));
    }
  }

  // ============= Get Search Data =============
  Future<void> getSearchData({required String query}) async {
    try {
      emit(HomeLoading());
      final Response response = await dio.get(
        "${ApiConstants.baseUrl}${ApiConstants.everything}",
        queryParameters: {
          "q": query,
          ApiConstants.apiKey: ApiConstants.apiKeyValue,
        },
      );

    final data = (response.data[ApiConstants.articles] as List).map((art) => ArticleModel.fromJson(art)).toList();

      emit(HomeSuccess(data));
    }on DioException catch (e) {
      
      emit(HomeFailure(e.message??"Error found"));
    }
    catch (e) {
      emit(HomeFailure(e.toString()));
    }
  }
}
