import 'package:equatable/equatable.dart';
import 'package:news_app/features/daliy_news/data/models/atricle_model.dart';
import 'package:news_app/features/daliy_news/domain/entities/article_entity.dart';

abstract class LocalArticelEvent extends Equatable {
  final ArticleEntity? article;
  final AtricleModel? articleModel;

  const LocalArticelEvent({this.article, this.articleModel});

  @override
  List<Object?> get props => [article];
}

class GetSavedArticleEvent extends LocalArticelEvent {
  const GetSavedArticleEvent(ArticleEntity article) : super(article: article);
}

class SaveArticleEvent extends LocalArticelEvent {
  const SaveArticleEvent(AtricleModel article) : super(articleModel: article);
}

class RemoveArticleEvent extends LocalArticelEvent {
  const RemoveArticleEvent(AtricleModel article) : super(articleModel: article);
}
