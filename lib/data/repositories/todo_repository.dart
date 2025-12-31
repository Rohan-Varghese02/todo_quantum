import 'package:hive/hive.dart';
import 'package:mt_todo/data/models/todo_models.dart';

class TodoRepository {
  Box<TodoModel> get _box => Hive.box<TodoModel>('todos');

  Future<void> addTodo(TodoModel todo) async {
    try {
      await _box.add(todo);
    } catch (e) {
      throw Exception('Failed to save todo: $e');
    }
  }

  List<TodoModel> getTodos() {
    try {
      return _box.values.toList();
    } catch (e) {
      throw Exception('Failed to load todos: $e');
    }
  }

  Future<void> updateTodo(TodoModel updatedTodo, {required dynamic key}) async {
    try {
      await _box.putAt(key as int, updatedTodo);
    } catch (e) {
      throw Exception('Failed to update todo: $e');
    }
  }

  Future<void> deleteTodo(TodoModel todo) async {
    try {
      await todo.delete();
    } catch (e) {
      throw Exception('Failed to delete todo: $e');
    }
  }
}
