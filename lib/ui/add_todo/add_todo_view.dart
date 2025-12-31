import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:mt_todo/core/enums/priority_enums.dart';
import 'package:mt_todo/data/models/todo_models.dart';
import 'package:mt_todo/ui/add_todo/bloc/addtodo_bloc.dart';
import 'package:mt_todo/ui/add_todo/widget/todo_due_date_picker.dart';
import 'package:mt_todo/ui/add_todo/widget/todo_form_field.dart';
import 'package:mt_todo/ui/add_todo/widget/todo_form_priority.dart';

class AddTodoView extends StatefulWidget {
  final TodoModel? todoToEdit;

  const AddTodoView({super.key, this.todoToEdit});

  @override
  State<AddTodoView> createState() => _AddTodoViewState();
}

class _AddTodoViewState extends State<AddTodoView> {
  final TextEditingController taskNameController = TextEditingController();
  final TextEditingController taskDescController = TextEditingController();
  final TextEditingController duedateController = TextEditingController();
  PriorityEnum _selectedPriority = PriorityEnum.low;
  TodoModel? _todoToEdit;

  @override
  void initState() {
    super.initState();
    _todoToEdit = widget.todoToEdit;
    if (_todoToEdit != null) {
      // Load todo for editing
      context.read<AddtodoBloc>().add(LoadTodoForEdit(_todoToEdit!));
    }
  }

  @override
  void dispose() {
    taskNameController.dispose();
    taskDescController.dispose();
    duedateController.dispose();
    super.dispose();
  }

  DateTime? _parseDateFromController() {
    if (duedateController.text.isEmpty) return null;
    try {
      return DateFormat('dd MMM yyyy').parse(duedateController.text);
    } catch (e) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AddtodoBloc, AddtodoState>(
      listener: (context, state) {
        if (state is TodoLoadedForEdit) {
          // Populate form with todo data
          taskNameController.text = state.todo.title;
          taskDescController.text = state.todo.description;
          _selectedPriority = state.todo.priority;
          duedateController.text = DateFormat('dd MMM yyyy').format(state.todo.dueDate);
          _todoToEdit = state.todo;
          // Trigger date selection state
          context.read<AddtodoBloc>().add(DueDateSelected(state.todo.dueDate));
        } else if (state is AddtodoSaved) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                _todoToEdit != null
                    ? 'Todo updated successfully!'
                    : 'Todo saved successfully!',
                style: const TextStyle(color: Colors.black),
              ),
              backgroundColor: Colors.green,
              behavior: SnackBarBehavior.floating,
            ),
          );
          Navigator.of(context).pop();
        } else if (state is AddtodoError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                state.message,
                style: const TextStyle(color: Colors.white),
              ),
              backgroundColor: Colors.red,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(_todoToEdit != null ? 'E D I T   T O D O' : 'A D D   T O D O'),
        ),
        body: SafeArea(
          child: Container(
            padding: const EdgeInsets.all(15),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    TodoFormField(
                      hintText: 'Task Name',
                      controller: taskNameController,
                      header: 'Enter Task Name',
                    ),
                    TodoFormField(
                      hintText: 'Task Description',
                      controller: taskDescController,
                      header: 'Enter Task Description',
                    ),
                    const SizedBox(height: 10),
                    TodoFormPriority(
                      selectedPriority: _selectedPriority,
                      onChanged: (value) {
                        setState(() {
                          _selectedPriority = value!;
                        });
                      },
                    ),
                    const SizedBox(height: 20),
                    TodoDueDatePicker(controller: duedateController),
                  ],
                ),
                BlocBuilder<AddtodoBloc, AddtodoState>(
                  builder: (context, state) {
                    final isLoading = state is AddtodoSaving;
                    return ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.amber,
                        disabledBackgroundColor: Colors.grey,
                      ),
                      onPressed: isLoading
                          ? null
                          : () {
                              final dueDate = _parseDateFromController();
                              if (dueDate == null) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Please select a due date',
                                      style: TextStyle(color: Colors.white),
                                    ),
                                    backgroundColor: Colors.red,
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                                return;
                              }
                              if (taskNameController.text.trim().isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Please enter a task name',
                                      style: TextStyle(color: Colors.white),
                                    ),
                                    backgroundColor: Colors.red,
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                                return;
                              }
                              context.read<AddtodoBloc>().add(
                                 SaveTodoRequested(
                                   title: taskNameController.text.trim(),
                                   description: taskDescController.text.trim(),
                                   dueDate: dueDate,
                                   priority: _selectedPriority,
                                   todoToEdit: _todoToEdit,
                                 ),
                               );
                            },
                      child: SizedBox(
                        width: 400,
                        child: Center(
                          child: isLoading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.black,
                                    ),
                                  ),
                                )
                              : Text(
                                  _todoToEdit != null ? 'Update Todo' : 'Add Todo',
                                  style: const TextStyle(color: Colors.black),
                                ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
