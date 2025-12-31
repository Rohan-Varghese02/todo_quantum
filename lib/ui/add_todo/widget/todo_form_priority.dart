import 'package:flutter/material.dart';
import 'package:mt_todo/core/enums/priority_enums.dart';

class TodoFormPriority extends StatelessWidget {
  final PriorityEnum selectedPriority;
  final void Function(PriorityEnum?)? onChanged;
  const TodoFormPriority({
    super.key,
    required this.selectedPriority,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<PriorityEnum>(
      dropdownColor: Colors.black,
      initialValue: selectedPriority,
      decoration: const InputDecoration(
        labelText: 'Priority',
        labelStyle: TextStyle(color: Colors.amber),
        border: OutlineInputBorder(borderSide: BorderSide(color: Colors.amber)),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.amber),
        ),
      ),
      items: PriorityEnum.values.map((priority) {
        return DropdownMenuItem(
          value: priority,
          child: Row(
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: priority.color,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(priority.label, style: TextStyle(color: Colors.amber)),
            ],
          ),
        );
      }).toList(),
      onChanged: onChanged,
    );
  }
}
