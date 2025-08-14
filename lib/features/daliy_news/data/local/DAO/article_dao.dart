import 'package:floor/floor.dart';
import 'package:news_app/features/daliy_news/data/models/atricle_model.dart';

@dao
abstract class ArticleDao {
  @insert
  Future<void> insertArticle(AtricleModel articleModel);

  @delete
  Future<void> deleteArticle(AtricleModel articleModel);
  @Query('SELECT * FROM articles')
  Future<List<AtricleModel>> getArticles();
}
