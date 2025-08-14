import 'package:dio/dio.dart';

abstract class DataStates<T> {
  final T? data;
  final DioException? error;

  const DataStates({this.data, this.error});
}

class DataSuccess<T> extends DataStates<T> {
  const DataSuccess(T data) : super(data: data);
}

class DataFailed<T> extends DataStates<T> {
  const DataFailed(DioException error) : super(error: error);
}
