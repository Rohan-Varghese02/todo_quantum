part of 'home_bloc.dart';

abstract class HomeEvent {
  const HomeEvent();
}

class LoadTodosRequested extends HomeEvent {
  const LoadTodosRequested();
}

class TodoAdded extends HomeEvent {
  const TodoAdded();
}

class SortTodosRequested extends HomeEvent {
  final SortOption? sortOption;

  const SortTodosRequested(this.sortOption);
}

class SearchTodosRequested extends HomeEvent {
  final String query;

  const SearchTodosRequested(this.query);
}

class FilterTodosRequested extends HomeEvent {
  final PriorityEnum? priorityFilter;
  final DateTime? dueDateFilter;

  const FilterTodosRequested({
    this.priorityFilter,
    this.dueDateFilter,
  });
}

class DeleteTodoRequested extends HomeEvent {
  final TodoModel todo;

  const DeleteTodoRequested(this.todo);
}

