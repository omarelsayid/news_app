import 'package:floor/floor.dart';
import 'package:news_app/features/daliy_news/data/local/DAO/article_dao.dart';
import 'package:news_app/features/daliy_news/data/models/atricle_model.dart';
import 'dart:async';
import 'package:sqflite/sqflite.dart' as sqflite;
part 'app_data_base.g.dart';

@Database(version: 1, entities: [AtricleModel])
abstract class AppDataBase extends FloorDatabase {
  ArticleDao get articleDao;
}
