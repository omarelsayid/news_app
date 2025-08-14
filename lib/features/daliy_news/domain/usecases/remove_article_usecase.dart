import 'package:news_app/core/use_cases/use_case.dart';
import 'package:news_app/features/daliy_news/data/models/atricle_model.dart';
import 'package:news_app/features/daliy_news/domain/repositories/article_repo.dart';

class RemoveArticleUsecase implements UseCase<void, AtricleModel> {
  final ArticleRepo _articleRepo;

  RemoveArticleUsecase({required ArticleRepo articleRepo})
    : _articleRepo = articleRepo;
  @override
  Future<void> call({required AtricleModel params}) async {
    await _articleRepo.deleteArticle(params);
  }
}
