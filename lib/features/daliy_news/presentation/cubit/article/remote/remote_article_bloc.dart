import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/resources/data_states.dart';
import 'package:news_app/features/daliy_news/domain/usecases/get_article_use_case.dart';
import 'package:news_app/features/daliy_news/presentation/cubit/article/remote/remote_article_events.dart';
import 'package:news_app/features/daliy_news/presentation/cubit/article/remote/remote_article_states.dart';

class RemoteArticleBloc extends Bloc<RemoteArticleEvents, RemoteArticleStates> {
  final GetArticleUseCase _getArticleUseCase;
  RemoteArticleBloc(this._getArticleUseCase) : super(RemoteArticleLoading()) {
    on<GetRemoteArticles>(onGetArticles);
  }
  void onGetArticles(
    GetRemoteArticles event,
    Emitter<RemoteArticleStates> emit,
  ) async {
    final dataStates = await _getArticleUseCase.call();
    if (dataStates is DataSuccess && dataStates.data!.isNotEmpty) {
      emit(RemoteArticleLoaded(dataStates.data!));
    }
    if (dataStates is DataFailed) {
      log(dataStates.error.toString());
      emit(RemoteArticleError(dataStates.error!));
    }
  }
}
