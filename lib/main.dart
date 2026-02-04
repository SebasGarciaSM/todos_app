import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todos_app/data/repositories_impl/todos_repository_impl.dart';
import 'package:todos_app/domain/repositories/todos_repository.dart';
import 'package:todos_app/presentation/providers/todos_provider.dart';
import 'package:todos_app/presentation/screens/home_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        Provider<TodosRepository>(create: (_) => TodosRepositoryImpl()),
        ChangeNotifierProvider(
          create: (context) =>
              TodosProvider(context.read<TodosRepository>())..fetchTodos(),
        ),
      ],
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: HomeScreen(),
    );
  }
}
