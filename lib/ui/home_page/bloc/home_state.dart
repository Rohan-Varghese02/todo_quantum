part of 'home_bloc.dart';

abstract class HomeState {
  const HomeState();
}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<TodoModel> todos;
  final SortOption? currentSort;
  final String? searchQuery;
  final PriorityEnum? priorityFilter;
  final DateTime? dueDateFilter;

  const HomeLoaded({
    required this.todos,
    this.currentSort,
    this.searchQuery,
    this.priorityFilter,
    this.dueDateFilter,
  });
}

class HomeError extends HomeState {
  final String message;

  const HomeError(this.message);
}

