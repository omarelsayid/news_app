import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:news_app/features/daliy_news/data/datasources/remote/news_api_service.dart';
import 'package:news_app/features/daliy_news/data/repositories/article_reo_imp.dart';
import 'package:news_app/features/daliy_news/domain/repositories/article_repo.dart';
import 'package:news_app/features/daliy_news/domain/usecases/get_article_use_case.dart';
import 'package:news_app/features/daliy_news/presentation/cubit/article/remote/remote_article_bloc.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

final sl = GetIt.instance;

Future<void> initializeDependencies() async {
  // Network layer with Pretty Dio Logger
  sl.registerLazySingleton<Dio>(() {
    final dio = Dio();

    dio.interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        compact: false,
      ),
    );

    return dio;
  });

  sl.registerLazySingleton<NewsApiService>(() => NewsApiService(sl()));

  // Data layer
  sl.registerLazySingleton<ArticleRepo>(() => ArticleReoImp(sl()));

  // Domain layer
  sl.registerLazySingleton<GetArticleUseCase>(() => GetArticleUseCase(sl()));

  // Presentation layer (stateful, short-lived)
  sl.registerFactory<RemoteArticleBloc>(() => RemoteArticleBloc(sl()));
}
