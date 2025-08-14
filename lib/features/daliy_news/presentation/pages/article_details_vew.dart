import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/daliy_news/data/models/atricle_model.dart';
import 'package:news_app/features/daliy_news/presentation/cubit/article/local/local_articel_event.dart';
import 'package:news_app/features/daliy_news/presentation/cubit/article/local/local_article_bloc.dart';

class ArticleDetailsView extends StatelessWidget {
  final AtricleModel article;

  const ArticleDetailsView({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          article.title ?? "Article Details",
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Article Image
            CachedNetworkImage(
              imageUrl: article.urlToImage ?? "",
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(
                height: 250,
                alignment: Alignment.center,
                child: const CircularProgressIndicator(),
              ),
              errorWidget: (context, url, error) =>
                  const Icon(Icons.broken_image, size: 80),
            ),

            const SizedBox(height: 16),

            /// Title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                article.title ?? "No Title",
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ),

            const SizedBox(height: 8),

            /// Author & Date
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  if (article.author != null)
                    Text(
                      "By ${article.author}",
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  const Spacer(),
                  if (article.publishedAt != null)
                    Text(
                      article.publishedAt!.toString().split(" ").first,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            /// Description
            if (article.description != null)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  article.description!,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),

            const SizedBox(height: 16),

            /// Content
            if (article.content != null)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  article.content!,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),
          ],
        ),
      ),

      /// Floating Action Button to Save Article
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.read<LocalArticleBloc>().add(SaveArticleEvent(article));
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Article saved successfully"),
              duration: Duration(seconds: 2),
            ),
          );
        },
        child: const Icon(Icons.bookmark_add),
      ),
    );
  }
}
