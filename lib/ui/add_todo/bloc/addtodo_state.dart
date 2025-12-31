part of 'addtodo_bloc.dart';

@immutable
sealed class AddtodoState {}

final class AddtodoInitial extends AddtodoState {}

final class TodoLoadedForEdit extends AddtodoState {
  final TodoModel todo;

  TodoLoadedForEdit(this.todo);
}

final class DateSelectedState extends AddtodoState {
  final DateTime selectedDate;

  DateSelectedState(this.selectedDate);
}

class AddtodoSaving extends AddtodoState {}

class AddtodoSaved extends AddtodoState {}

class AddtodoError extends AddtodoState {
  final String message;
  AddtodoError(this.message);
}