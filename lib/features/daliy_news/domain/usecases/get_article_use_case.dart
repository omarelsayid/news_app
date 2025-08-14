import 'package:news_app/core/resources/data_states.dart';
import 'package:news_app/core/use_cases/use_case.dart';
import 'package:news_app/features/daliy_news/data/models/atricle_model.dart';
import 'package:news_app/features/daliy_news/domain/repositories/article_repo.dart';

class GetArticleUseCase
    implements UseCase<DataStates<List<AtricleModel>>, void> {
  final ArticleRepo _articleRepo;

  GetArticleUseCase(this._articleRepo);
  @override
  Future<DataStates<List<AtricleModel>>> call({void params}) async {
    return await _articleRepo.getArticles();
  }
}
