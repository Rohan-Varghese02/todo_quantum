part of 'addtodo_bloc.dart';

@immutable
sealed class AddtodoEvent {}


class DueDateSelected extends AddtodoEvent {
  final DateTime date;

  DueDateSelected(this.date);
}

class SaveTodoRequested extends AddtodoEvent {
  final String title;
  final String description;
  final DateTime dueDate;
  final PriorityEnum priority;
  final TodoModel? todoToEdit; // If provided, update instead of create

  SaveTodoRequested({
    required this.title,
    required this.description,
    required this.dueDate,
    required this.priority,
    this.todoToEdit,
  });
}

class LoadTodoForEdit extends AddtodoEvent {
  final TodoModel todo;

  LoadTodoForEdit(this.todo);
}