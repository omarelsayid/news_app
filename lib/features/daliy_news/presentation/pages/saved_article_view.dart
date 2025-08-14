import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:news_app/features/daliy_news/data/models/atricle_model.dart';
import 'package:news_app/features/daliy_news/domain/entities/article_entity.dart';
import 'package:news_app/features/daliy_news/presentation/cubit/article/local/local_articel_event.dart';
import 'package:news_app/features/daliy_news/presentation/cubit/article/local/local_article_bloc.dart';
import 'package:news_app/features/daliy_news/presentation/cubit/article/local/local_article_states.dart';
import 'package:news_app/features/daliy_news/presentation/pages/article_details_vew.dart';

class SavedArticlesView extends StatelessWidget {
  const SavedArticlesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Saved Articles")),
      body: BlocBuilder<LocalArticleBloc, LocalArticleStates>(
        builder: (context, state) {
          if (state is LocalArticleLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is LocalArticleDone) {
            final List<ArticleEntity> articles = state.articles!;

            if (articles.isEmpty) {
              return const Center(child: Text("No saved articles yet."));
            }

            return ListView.builder(
              itemCount: articles.length,
              itemBuilder: (context, index) {
                final article = articles[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: ListTile(
                    leading: CachedNetworkImage(
                      imageUrl: article.urlToImage ?? "",
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                      placeholder: (context, url) =>
                          const CircularProgressIndicator(strokeWidth: 2),
                      errorWidget: (context, url, error) =>
                          const Icon(Icons.broken_image, size: 40),
                    ),
                    title: Text(
                      article.title ?? "No Title",
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Text(
                      article.author ?? "Unknown Author",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        context.read<LocalArticleBloc>().add(
                          RemoveArticleEvent(AtricleModel.fromEntity(article)),
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Article removed"),
                            duration: Duration(seconds: 2),
                          ),
                        );
                      },
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ArticleDetailsView(
                            article: AtricleModel.fromEntity(article),
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            );
          }

          return const Center(child: Text("Something went wrong"));
        },
      ),
    );
  }
}
