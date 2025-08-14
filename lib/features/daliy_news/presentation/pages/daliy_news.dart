import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/daliy_news/presentation/cubit/article/local/local_article_bloc.dart';
import 'package:news_app/features/daliy_news/presentation/cubit/article/remote/remote_article_bloc.dart';
import 'package:news_app/features/daliy_news/presentation/cubit/article/remote/remote_article_states.dart';
import 'package:news_app/features/daliy_news/presentation/pages/saved_article_view.dart';
import 'package:news_app/features/daliy_news/presentation/widgets/article_list_tile.dart';
import 'package:news_app/injection_container.dart';

class DaliyNews extends StatelessWidget {
  const DaliyNews({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: _buildAppBar(context), body: _buildBody());
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      title: const Text('Daily News'),
      actions: [
        // Navigate to Saved Articles
        IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => BlocProvider(
                  create: (context) => sl.get<LocalArticleBloc>(),
                  child: const SavedArticlesView()),
              ),
            );
          },
          icon: const Icon(Icons.bookmark),
          tooltip: 'Saved Articles',
        ),

        // Refresh Button
        // IconButton(
        //   onPressed: () {
        //     context.read<RemoteArticleBloc>().add(GetRemoteArticles());
        //   },
        //   icon: const Icon(Icons.refresh),
        //   tooltip: 'Refresh',
        // ),
      ],
    );
  }

  Widget _buildBody() {
    return BlocBuilder<RemoteArticleBloc, RemoteArticleStates>(
      builder: (context, state) {
        if (state is RemoteArticleLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is RemoteArticleLoaded) {
          return ListView.separated(
            padding: const EdgeInsets.all(8),
            itemCount: state.articles?.length ?? 0,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              return ArticleListTile(article: state.articles![index]);
            },
          );
        } else if (state is RemoteArticleError) {
          return Center(child: Text(state.error.toString()));
        }
        return const SizedBox();
      },
    );
  }
}
