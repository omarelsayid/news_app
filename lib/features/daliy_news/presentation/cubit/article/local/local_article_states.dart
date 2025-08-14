import 'package:equatable/equatable.dart';
import 'package:news_app/features/daliy_news/domain/entities/article_entity.dart';

abstract class LocalArticleStates extends Equatable {
  final List<ArticleEntity>? articles;
  const LocalArticleStates({this.articles});

  @override
  List<Object> get props => [];
}

class LocalArticleDone extends LocalArticleStates {
  const LocalArticleDone(List<ArticleEntity> articles)
    : super(articles: articles);
}

class LocalArticleLoading extends LocalArticleStates {
  const LocalArticleLoading();
}

