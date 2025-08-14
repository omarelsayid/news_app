import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/config/theme/app_theme.dart';
import 'package:news_app/features/daliy_news/presentation/cubit/article/remote/remote_article_bloc.dart';
import 'package:news_app/features/daliy_news/presentation/cubit/article/remote/remote_article_events.dart';
import 'package:news_app/features/daliy_news/presentation/pages/daliy_news.dart';
import 'package:news_app/injection_container.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initializeDependencies();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider<RemoteArticleBloc>(
      create: (context) => sl()..add(GetRemoteArticles()),
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: appTheme(),
        home: const DaliyNews(),
      ),
    );
  }
}
