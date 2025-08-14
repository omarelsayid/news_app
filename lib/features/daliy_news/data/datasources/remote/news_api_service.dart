import 'package:news_app/core/constants/constants.dart';
import 'package:news_app/features/daliy_news/data/models/atricle_model.dart';
import 'package:retrofit/dio.dart';
import 'package:retrofit/http.dart';
import 'package:dio/dio.dart';
part 'news_api_service.g.dart';

@RestApi(baseUrl: baseUrl)
abstract class NewsApiService {
  factory NewsApiService(Dio dio) = _NewsApiService;

  @GET('/top-headlines')
  Future<HttpResponse<List<AtricleModel>>> getArticles({
    @Query('country') required String country,
    @Query('category') required String category,
    @Query('apiKey') required String apiKey,
  });
}
