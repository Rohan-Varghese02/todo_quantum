import 'dart:async';
import 'dart:math';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:mt_todo/core/enums/priority_enums.dart';
import 'package:mt_todo/core/services/notification_service.dart';
import 'package:mt_todo/data/models/todo_models.dart';
import 'package:mt_todo/data/repositories/todo_repository.dart';

part 'addtodo_event.dart';
part 'addtodo_state.dart';

class AddtodoBloc extends Bloc<AddtodoEvent, AddtodoState> {
  final TodoRepository repository;
  final NotificationService notificationService;
  
  AddtodoBloc(this.repository, this.notificationService) : super(AddtodoInitial()) {
    on<DueDateSelected>(onDueDateSelected);
    on<SaveTodoRequested>(_onSaveTodoRequested);
    on<LoadTodoForEdit>(_onLoadTodoForEdit);
  }

  DateTime get _today {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  FutureOr<void> onDueDateSelected(
    DueDateSelected event,
    Emitter<AddtodoState> emit,
  ) {
    if (event.date.isBefore(_today)) return null;

    emit(DateSelectedState(event.date));
  }



  Future<void> _onLoadTodoForEdit(
    LoadTodoForEdit event,
    Emitter<AddtodoState> emit,
  ) async {
    emit(TodoLoadedForEdit(event.todo));
  }

  Future<void> _onSaveTodoRequested(
    SaveTodoRequested event,
    Emitter<AddtodoState> emit,
  ) async {
    try {
      emit(AddtodoSaving());

      int? notificationId;

      if (event.todoToEdit != null) {
        if (event.todoToEdit!.notificationId != null) {
          await notificationService.cancelNotification(event.todoToEdit!.notificationId!);
        }

        notificationId = await _scheduleReminder(
          title: event.title,
          dueDate: event.dueDate,
        );

        final updatedTodo = TodoModel(
          title: event.title,
          description: event.description,
          dueDate: event.dueDate,
          priorityString: event.priority.name,
          createdAt: event.todoToEdit!.createdAt,
          notificationId: notificationId,
        );
        await repository.updateTodo(updatedTodo, key: event.todoToEdit!.key);
      } else {
        notificationId = await _scheduleReminder(
          title: event.title,
          dueDate: event.dueDate,
        );

        final todo = TodoModel.fromPriority(
          title: event.title,
          description: event.description,
          dueDate: event.dueDate,
          priority: event.priority,
          notificationId: notificationId,
        );
        await repository.addTodo(todo);
      }

      emit(AddtodoSaved());
    } catch (e) {
      emit(AddtodoError('Failed to save todo: ${e.toString()}'));
    }
  }

  Future<int?> _scheduleReminder({
    required String title,
    required DateTime dueDate,
  }) async {
    final now = DateTime.now();
    final dueDateTime = DateTime(
      dueDate.year,
      dueDate.month,
      dueDate.day,
      9,
      0,
    );

    if (dueDateTime.isBefore(now)) {
      return null;
    }

    final notificationId = Random().nextInt(2147483647);
    final reminderDate = dueDateTime.subtract(const Duration(hours: 1));

    await notificationService.scheduleNotification(
      id: notificationId,
      title: 'Task Reminder',
      body: '$title is due soon',
      scheduledDate: reminderDate.isBefore(now) ? dueDateTime : reminderDate,
    );

    return notificationId;
  }
}
