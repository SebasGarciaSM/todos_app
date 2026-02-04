import 'package:flutter/material.dart';
import 'package:todos_app/domain/repositories/todos_repository.dart';
import 'package:todos_app/presentation/ui_state.dart';

class TodosProvider extends ChangeNotifier {
  final TodosRepository repository;
  TodosProvider(this.repository);

  // List<TodoEntity> _todos = [];
  // List<TodoEntity> get todos => _todos;

  UiState _uiState = Initial();
  UiState get uiState => _uiState;

  // bool _isLoading = false;
  // bool get isLoading => _isLoading;

  Future<void> fetchTodos() async {
    _uiState = Loading();
    notifyListeners();

    try {
      //_todos = await repository.getTodos();
      final data = await repository.getTodos();
      _uiState = Success(data);
    } catch (e) {
      // Manage error
      _uiState = Error(e.toString());
    } finally {
      notifyListeners();
    }
  }
}
