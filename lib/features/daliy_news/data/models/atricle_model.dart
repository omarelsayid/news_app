import 'package:floor/floor.dart';
import 'package:news_app/features/daliy_news/domain/entities/article_entity.dart';

@Entity(tableName: 'articles', primaryKeys: ['id'])
class AtricleModel extends ArticleEntity {
  final String? sourceId;
  final String? sourceName;

  const AtricleModel({
    this.sourceId,
    this.sourceName,
    int? id, // if you don't really have this, you might remove it entirely
    String? title,
    String? description,
    String? url,
    String? urlToImage,
    String? publishedAt,
    String? content,
    String? author,
  }) : super(
         id: id,
         title: title,
         description: description,
         url: url,
         urlToImage: urlToImage,
         publishedAt: publishedAt,
         content: content,
         author: author,
       );

  factory AtricleModel.fromJson(Map<String, dynamic> json) {
    final source = json['source'] ?? {};
    return AtricleModel(
      sourceId: source['id']?.toString(),
      sourceName: source['name'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      url: json['url'] ?? '',
      urlToImage: json['urlToImage'] ?? '',
      publishedAt: json['publishedAt'] ?? '',
      content: json['content'] ?? '',
      author: json['author'] ?? '',
    );
  }
  factory AtricleModel.fromEntity(ArticleEntity entity) {
    return AtricleModel(
      sourceId: entity.id.toString(),
      sourceName: entity.author,
      id: entity.id,
      title: entity.title,
      description: entity.description,
      url: entity.url,
      urlToImage: entity.urlToImage,
      publishedAt: entity.publishedAt,
      content: entity.content,
      author: entity.author,
    );
  }
}
