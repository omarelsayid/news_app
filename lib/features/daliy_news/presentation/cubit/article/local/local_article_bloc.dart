import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/daliy_news/data/models/atricle_model.dart';
import 'package:news_app/features/daliy_news/domain/usecases/get_saved_article.dart';
import 'package:news_app/features/daliy_news/domain/usecases/remove_article_usecase.dart';
import 'package:news_app/features/daliy_news/domain/usecases/save_article_use_case.dart';
import 'package:news_app/features/daliy_news/presentation/cubit/article/local/local_articel_event.dart';
import 'package:news_app/features/daliy_news/presentation/cubit/article/local/local_article_states.dart';

class LocalArticleBloc extends Bloc<LocalArticelEvent, LocalArticleStates> {
  final GetSavedArticleUseCase getSavedArticleUseCase;
  final RemoveArticleUsecase removeArticleUsecase;
  final SaveArticleUseCase saveArticleUseCase;

  LocalArticleBloc(
    this.getSavedArticleUseCase,
    this.removeArticleUsecase,
    this.saveArticleUseCase,
  ) : super(LocalArticleLoading()) {
    on<GetSavedArticleEvent>(_onGetSavedArticles);
    on<SaveArticleEvent>(_onSaveArticle);
    on<RemoveArticleEvent>(_onRemoveArticle);
  }

  Future<void> _onGetSavedArticles(
    GetSavedArticleEvent event,
    Emitter<LocalArticleStates> emit,
  ) async {
    final result = await getSavedArticleUseCase.call(params: null);
    emit(LocalArticleDone(result));
  }

  Future<void> _onRemoveArticle(
    RemoveArticleEvent event,
    Emitter<LocalArticleStates> emit,
  ) async {
    await removeArticleUsecase.call(params: event.articleModel!);
    final result = await getSavedArticleUseCase.call(params: null);
    emit(LocalArticleDone(result));
  }

  Future<void> _onSaveArticle(
    SaveArticleEvent event,
    Emitter<LocalArticleStates> emit,
  ) async {
    await saveArticleUseCase.call(params: event.articleModel!);
    final result = await getSavedArticleUseCase.call(params: null);
    emit(LocalArticleDone(result));
  }
}
