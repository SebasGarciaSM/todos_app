import 'dart:convert';

import 'package:todos_app/data/models/todos_model.dart';
import 'package:todos_app/domain/entities/todo_entity.dart';
import 'package:todos_app/domain/repositories/todos_repository.dart';
import 'package:http/http.dart' as http;

class TodosRepositoryImpl implements TodosRepository {
  @override
  Future<List<TodoEntity>> getTodos() async {
    var url = Uri.parse('http://jsonplaceholder.typicode.com/todos');

    try {
      var response = await http.get(url);

      if (response.statusCode == 200) {
        List<dynamic> data = jsonDecode(response.body);

        return data.map((item) => TodoModel.fromJson(item)).toList();
      } else {
        throw Exception("Error fetching data: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error");
    }
  }
}
