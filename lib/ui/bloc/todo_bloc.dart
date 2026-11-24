import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/todo_repository.dart';
import 'todo_event.dart';
import 'todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final TodoRepository _repository = TodoRepository();

  TodoBloc() : super(TodoInitialState()) {
    on<LoadTodoEvent>((event, emit) async {
      emit(TodoLoadingState());
      try {
        final todo = await _repository.getTodo();
        emit(TodoLoadedState(todo));
      } catch (e) {
        emit(TodoErrorState('Ошибка: $e'));
      }
    });
  }
}
