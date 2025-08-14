import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/daliy_news/presentation/cubit/article/remote/remote_article_bloc.dart';
import 'package:news_app/features/daliy_news/presentation/cubit/article/remote/remote_article_states.dart';
import 'package:news_app/features/daliy_news/presentation/widgets/article_list_tile.dart';

class DaliyNews extends StatelessWidget {
  const DaliyNews({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: _buildAppBar(), body: _buildBody());
  }

  AppBar _buildAppBar() {
    return AppBar(title: const Text('Daily News', style: TextStyle()));
  }

  _buildBody() {
    return BlocBuilder<RemoteArticleBloc, RemoteArticleStates>(
      builder: (context, state) {
        if (state is RemoteArticleLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is RemoteArticleLoaded) {
          return ListView.separated(
      padding: const EdgeInsets.all(8),
      itemCount:state.articles!.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        return ArticleListTile(article:state.articles![index]);
      },
    );
        } else if (state is RemoteArticleError) {
          return Center(child: Text(state.error.toString()));
        }
        return SizedBox();
      },
    );
  }
}
