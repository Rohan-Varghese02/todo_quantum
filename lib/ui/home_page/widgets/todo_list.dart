import 'package:flutter/material.dart';
import 'package:mt_todo/data/models/todo_models.dart';
import 'package:mt_todo/ui/home_page/widgets/todo_card.dart';

class TodoList extends StatelessWidget {
  final List<TodoModel> todos;

  const TodoList({
    super.key,
    required this.todos,
  });

  @override
  Widget build(BuildContext context) {
    if (todos.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.task_alt,
              size: 80,
              color: Colors.amber.withOpacity(0.5),
            ),
            const SizedBox(height: 16),
            Text(
              'No todos yet',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.amber.shade300,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Tap the + button to add your first todo',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade400,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: todos.length,
      itemBuilder: (context, index) {
        return TodoCard(todo: todos[index]);
      },
    );
  }
}

