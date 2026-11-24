import 'package:dio/dio.dart';
import '../models/todo_model.dart';

class TodoRepository {
  final Dio _dio = Dio(BaseOptions(baseUrl: 'https://dummyjson.com'));


  Future<TodoModel> getTodo() async {
    final response = await _dio.get('/todos/2');

    // response.data тут — это Map (объект), сразу кидаем в модель
    return TodoModel.fromJson(response.data);
  }
}
