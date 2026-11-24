import '../../data/models/todo_model.dart';

sealed class TodoState {}

final class TodoInitialState extends TodoState {}

final class TodoLoadingState extends TodoState {}

final class TodoLoadedState extends TodoState {
  final TodoModel todo;
  TodoLoadedState(this.todo);
}

final class TodoErrorState extends TodoState {
  final String message;
  TodoErrorState(this.message);
}
