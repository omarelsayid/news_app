import 'package:news_app/core/resources/data_states.dart';
import 'package:news_app/features/daliy_news/data/models/atricle_model.dart';
import 'package:news_app/features/daliy_news/domain/entities/article_entity.dart';

abstract interface class ArticleRepo {
  Future<DataStates<List<AtricleModel>>> getArticles();
  Future<void> saveArticle(AtricleModel articleModel);
  Future<void> deleteArticle(AtricleModel articleModel);
  Future<List<AtricleModel>> getSavedArticles();

}
