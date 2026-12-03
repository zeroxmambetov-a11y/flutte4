import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/todo_bloc.dart';
import '../bloc/todo_event.dart';
import '../bloc/todo_state.dart';

class TodoScreen extends StatelessWidget {
  const TodoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // ❌ НЕТУ BlocProvider!
    return Scaffold(
      appBar: AppBar(title: const Text('Задание (Todo)')),
      body: Center(
        child: BlocBuilder<TodoBloc, TodoState>(
          builder: (context, state) {
            if (state is TodoLoadingState) {
              return const CircularProgressIndicator();
            }
            if (state is TodoErrorState) {
              return Text(state.message, style: const TextStyle(color: Colors.red));
            }
            if (state is TodoLoadedState) {
              final todo = state.todo;
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('ID: ${todo.id}'),
                  Text('Задача: ${todo.todo}'),
                  Text('Выполнено: ${todo.completed}'),
                  Text('User ID: ${todo.userId}'),
                ],
              );
            }
            return ElevatedButton(
              onPressed: () {
                context.read<TodoBloc>().add(LoadTodoEvent());
              },
              child: const Text('Загрузить задание'),
            );
          },
        ),
      ),
    );
  }
}