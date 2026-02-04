import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todos_app/domain/entities/todo_entity.dart';
import 'package:todos_app/presentation/providers/todos_provider.dart';
import 'package:todos_app/presentation/ui_state.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final state = context.watch<TodosProvider>().uiState;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Todos"),
      ),
      body: switch (state) {
        Initial() => Container(),
        Loading() => const Center(child: CircularProgressIndicator()),
        Success(data: var todos) => ListView.builder(
          itemCount: todos.length,
          itemBuilder: (context, index) {
            final todo = todos[index] as TodoEntity;
            return ListTile(
              title: Text(todo.title),
              leading: Text(todo.id.toString()),
              trailing: (todo.completed)
                  ? Icon(
                      Icons.check_circle,
                      color: Colors.green,
                    )
                  : Icon(
                      Icons.cancel,
                      color: Colors.red,
                    ),
            );
          },
        ),
        Error(message: String msg) => Center(
          child: Text(msg),
        ),
      },
    );
  }
}
