import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:mt_todo/ui/add_todo/bloc/addtodo_bloc.dart';

class TodoDueDatePicker extends StatelessWidget {
  final TextEditingController controller;
  const TodoDueDatePicker({super.key, required this.controller});

  DateTime? _extractSelectedDate(AddtodoState state) {
    if (state is DateSelectedState) {
      return state.selectedDate;
    }
    return null;
  }

  Future<void> _pickDate(BuildContext context, DateTime? selectedDate) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    final pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? today,
      firstDate: today,
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      context.read<AddtodoBloc>().add(DueDateSelected(pickedDate));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AddtodoBloc, AddtodoState>(
      listener: (_, state) {
        final date = _extractSelectedDate(state);

        controller.text = date != null
            ? DateFormat('dd MMM yyyy').format(date)
            : '';
      },
      child: TextField(
        controller: controller,
        style: TextStyle(color: Colors.amber),
        readOnly: true,
        onTap: () {
          final state = context.read<AddtodoBloc>().state;
          final selectedDate = _extractSelectedDate(state);
          _pickDate(context, selectedDate);
        },
        decoration: const InputDecoration(
          labelText: 'Due date',
          labelStyle: TextStyle(color: Colors.amber),
          hintText: 'Select date',
          suffixIcon: Icon(Icons.calendar_today),
          border: OutlineInputBorder(),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.amber),
          ),
        ),
      ),
    );
  }
}
