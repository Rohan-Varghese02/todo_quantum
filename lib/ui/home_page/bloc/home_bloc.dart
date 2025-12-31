import 'package:bloc/bloc.dart';
import 'package:mt_todo/core/enums/priority_enums.dart';
import 'package:mt_todo/core/enums/sort_enums.dart';
import 'package:mt_todo/core/services/notification_service.dart';
import 'package:mt_todo/data/models/todo_models.dart';
import 'package:mt_todo/data/repositories/todo_repository.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final TodoRepository repository;
  final NotificationService notificationService;
  List<TodoModel> _allTodos = [];
  SortOption? _currentSort;
  String? _searchQuery;
  PriorityEnum? _priorityFilter;
  DateTime? _dueDateFilter;

  HomeBloc(this.repository, this.notificationService) : super(HomeInitial()) {
    on<LoadTodosRequested>(_onLoadTodosRequested);
    on<TodoAdded>(_onTodoAdded);
    on<SortTodosRequested>(_onSortTodosRequested);
    on<SearchTodosRequested>(_onSearchTodosRequested);
    on<FilterTodosRequested>(_onFilterTodosRequested);
    on<DeleteTodoRequested>(_onDeleteTodoRequested);
  }

  List<TodoModel> _applySort(List<TodoModel> todos, SortOption? sortOption) {
    if (sortOption == null) return todos;

    final sorted = List<TodoModel>.from(todos);
    switch (sortOption) {
      case SortOption.priority:
        sorted.sort((a, b) {
          final priorityOrder = {
            PriorityEnum.high: 0,
            PriorityEnum.medium: 1,
            PriorityEnum.low: 2,
          };
          return priorityOrder[a.priority]!
              .compareTo(priorityOrder[b.priority]!);
        });
        break;
      case SortOption.dueDate:
        sorted.sort((a, b) => a.dueDate.compareTo(b.dueDate));
        break;
      case SortOption.creationDate:
        sorted.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        break;
    }
    return sorted;
  }

  List<TodoModel> _applySearch(List<TodoModel> todos, String? query) {
    if (query == null || query.isEmpty) return todos;

    final lowerQuery = query.toLowerCase();
    return todos.where((todo) {
      return todo.title.toLowerCase().contains(lowerQuery) ||
          todo.description.toLowerCase().contains(lowerQuery);
    }).toList();
  }

  List<TodoModel> _applyFilters(
    List<TodoModel> todos,
    PriorityEnum? priorityFilter,
    DateTime? dueDateFilter,
  ) {
    var filtered = todos;

    if (priorityFilter != null) {
      filtered = filtered.where((todo) => todo.priority == priorityFilter).toList();
    }

    if (dueDateFilter != null) {
      final filterDate = DateTime(
        dueDateFilter.year,
        dueDateFilter.month,
        dueDateFilter.day,
      );
      filtered = filtered.where((todo) {
        final todoDate = DateTime(
          todo.dueDate.year,
          todo.dueDate.month,
          todo.dueDate.day,
        );
        return todoDate == filterDate;
      }).toList();
    }

    return filtered;
  }

  void _emitFilteredTodos(Emitter<HomeState> emit) {
    var filtered = _allTodos;
    filtered = _applySearch(filtered, _searchQuery);
    filtered = _applyFilters(filtered, _priorityFilter, _dueDateFilter);
    filtered = _applySort(filtered, _currentSort);
    emit(HomeLoaded(
      todos: filtered,
      currentSort: _currentSort,
      searchQuery: _searchQuery,
      priorityFilter: _priorityFilter,
      dueDateFilter: _dueDateFilter,
    ));
  }

  Future<void> _onLoadTodosRequested(
    LoadTodosRequested event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoading());
    try {
      _allTodos = repository.getTodos();
      _emitFilteredTodos(emit);
    } catch (e) {
      emit(HomeError('Failed to load todos'));
    }
  }

  Future<void> _onTodoAdded(
    TodoAdded event,
    Emitter<HomeState> emit,
  ) async {
    try {
      _allTodos = repository.getTodos();
      _emitFilteredTodos(emit);
    } catch (e) {
      emit(HomeError('Failed to refresh todos'));
    }
  }

  void _onSortTodosRequested(
    SortTodosRequested event,
    Emitter<HomeState> emit,
  ) {
    _currentSort = event.sortOption;
    _emitFilteredTodos(emit);
  }

  void _onSearchTodosRequested(
    SearchTodosRequested event,
    Emitter<HomeState> emit,
  ) {
    _searchQuery = event.query.isEmpty ? null : event.query;
    _emitFilteredTodos(emit);
  }

  void _onFilterTodosRequested(
    FilterTodosRequested event,
    Emitter<HomeState> emit,
  ) {
    _priorityFilter = event.priorityFilter;
    _dueDateFilter = event.dueDateFilter;
    _emitFilteredTodos(emit);
  }

  Future<void> _onDeleteTodoRequested(
    DeleteTodoRequested event,
    Emitter<HomeState> emit,
  ) async {
    try {
      if (event.todo.notificationId != null) {
        await notificationService.cancelNotification(event.todo.notificationId!);
      }
      await repository.deleteTodo(event.todo);
      _allTodos = repository.getTodos();
      _emitFilteredTodos(emit);
    } catch (e) {
      emit(HomeError('Failed to delete todo'));
    }
  }
}

