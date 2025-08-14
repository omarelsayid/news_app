import 'package:news_app/core/use_cases/use_case.dart';
import 'package:news_app/features/daliy_news/domain/entities/article_entity.dart';
import 'package:news_app/features/daliy_news/domain/repositories/article_repo.dart';

class GetSavedArticleUseCase implements UseCase<List<ArticleEntity>, void> {
  final ArticleRepo _articleRepo;

  GetSavedArticleUseCase(this._articleRepo);

  @override
  Future<List<ArticleEntity>> call({void params}) {
    return _articleRepo.getSavedArticles();
  }
}
