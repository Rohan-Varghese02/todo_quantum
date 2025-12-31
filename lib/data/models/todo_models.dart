import 'package:hive/hive.dart';
import 'package:mt_todo/core/enums/priority_enums.dart';

part 'todo_models.g.dart';

@HiveType(typeId: 0)
class TodoModel extends HiveObject {
  @HiveField(0)
  final String title;

  @HiveField(1)
  final String description;

  @HiveField(2)
  final DateTime dueDate;

  @HiveField(3)
  final String priorityString; // Store as string for Hive compatibility

  @HiveField(4)
  final DateTime createdAt; // Creation date

  @HiveField(5)
  final int? notificationId; // Notification ID for cancellation

  TodoModel({
    required this.title,
    required this.description,
    required this.dueDate,
    required this.priorityString,
    required this.createdAt,
    this.notificationId,
  });

  // Factory constructor to create from PriorityEnum
  factory TodoModel.fromPriority({
    required String title,
    required String description,
    required DateTime dueDate,
    required PriorityEnum priority,
    int? notificationId,
  }) {
    return TodoModel(
      title: title,
      description: description,
      dueDate: dueDate,
      priorityString: priority.name,
      createdAt: DateTime.now(),
      notificationId: notificationId,
    );
  }

  // Getter to convert string back to enum
  PriorityEnum get priority {
    return PriorityEnum.values.firstWhere(
      (e) => e.name == priorityString,
      orElse: () => PriorityEnum.low,
    );
  }
}
