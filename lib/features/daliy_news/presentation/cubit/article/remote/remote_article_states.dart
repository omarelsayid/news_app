import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:news_app/features/daliy_news/data/models/atricle_model.dart';

abstract class RemoteArticleStates extends Equatable {
  final List<AtricleModel>? articles;
  final DioException? error;
  const RemoteArticleStates({this.articles, this.error});
  @override
  List<Object?> get props => [articles, error];
}

class RemoteArticleLoading extends RemoteArticleStates {
  const RemoteArticleLoading();
}

class RemoteArticleLoaded extends RemoteArticleStates {
  const RemoteArticleLoaded(List<AtricleModel> articles)
    : super(articles: articles);
}

class RemoteArticleError extends RemoteArticleStates {
  const RemoteArticleError(DioException error) : super(error: error);
}
