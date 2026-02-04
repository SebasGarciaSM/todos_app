import 'package:todos_app/domain/entities/todo_entity.dart';

abstract class TodosRepository {
  Future<List<TodoEntity>> getTodos();
}
