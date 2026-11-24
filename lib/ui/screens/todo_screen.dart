import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/todo_bloc.dart';
import '../bloc/todo_event.dart';
import '../bloc/todo_state.dart';

class TodoScreen extends StatelessWidget {
  const TodoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Задание (Todo)')),
      body: Center(
        child: BlocBuilder<TodoBloc, TodoState>(
          builder: (context, state) {
            if (state is TodoLoadingState) {
              return const CircularProgressIndicator();
            }

            if (state is TodoErrorState) {
              return Text(
                state.message,
                style: const TextStyle(fontSize: 18, color: Colors.red),
              );
            }

            if (state is TodoLoadedState) {
              final todo = state.todo;
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('ID: ${todo.id}', style: const TextStyle(fontSize: 20)),
                  const SizedBox(height: 10),
                  Text(
                    'Задача: ${todo.todo}',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text('Выполнено: ${todo.completed ? "Да" : "Нет"}'),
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
