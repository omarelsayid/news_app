import 'dart:io';

import 'package:dio/dio.dart';
import 'package:news_app/core/constants/constants.dart';
import 'package:news_app/core/resources/data_states.dart';
import 'package:news_app/features/daliy_news/data/datasources/remote/news_api_service.dart';
import 'package:news_app/features/daliy_news/data/local/DAO/app_data_base.dart';
import 'package:news_app/features/daliy_news/data/models/atricle_model.dart';
import 'package:news_app/features/daliy_news/domain/entities/article_entity.dart';
import 'package:news_app/features/daliy_news/domain/repositories/article_repo.dart';

class ArticleReoImp implements ArticleRepo {
  final NewsApiService _newsApiService;
  final AppDataBase _appDataBase;
  ArticleReoImp(this._newsApiService, this._appDataBase);
  @override
  Future<DataStates<List<AtricleModel>>> getArticles() async {
    try {
      final response = await _newsApiService.getArticles(
        apiKey: newsAPIKey,
        category: categoryQuery,
        country: countryQuery,
      );
      if (response.response.statusCode == HttpStatus.ok) {
        return DataSuccess(response.data);
      } else {
        return DataFailed(
          DioException(
            requestOptions: response.response.requestOptions,
            response: response.response,
            type: DioExceptionType.badResponse,
          ),
        );
      }
    } on DioException catch (e) {
      return DataFailed(e);
    }
  }

  @override
  Future<void> deleteArticle(articleEntity) async {
    return await _appDataBase.articleDao.deleteArticle(articleEntity);
  }

  @override
  Future<List<AtricleModel>> getSavedArticles() async {
    return await _appDataBase.articleDao.getArticles();
  }

  @override
  Future<void> saveArticle(AtricleModel articleModel) async {
    return _appDataBase.articleDao.insertArticle(articleModel);
  }
}
