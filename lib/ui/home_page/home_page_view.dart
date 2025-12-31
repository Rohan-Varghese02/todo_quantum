import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mt_todo/ui/add_todo/add_todo_view.dart';
import 'package:mt_todo/ui/home_page/bloc/home_bloc.dart';
import 'package:mt_todo/ui/home_page/widgets/filter_button.dart';
import 'package:mt_todo/ui/home_page/widgets/filter_expanded_content.dart';
import 'package:mt_todo/ui/home_page/widgets/search_bar.dart';
import 'package:mt_todo/ui/home_page/widgets/todo_list.dart';

class HomePageView extends StatefulWidget {
  const HomePageView({super.key});

  @override
  State<HomePageView> createState() => _HomePageViewState();
}

class _HomePageViewState extends State<HomePageView> {
  bool _isFilterExpanded = false;

  @override
  void initState() {
    super.initState();
    context.read<HomeBloc>().add(const LoadTodosRequested());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('T O D O')),
      body: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          if (state is HomeLoading) {
            return const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.amber),
              ),
            );
          }
          if (state is HomeLoaded) {
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: TodoSearchBar(
                              initialQuery: state.searchQuery,
                              onSearchChanged: (query) {
                                context.read<HomeBloc>().add(SearchTodosRequested(query));
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          FilterButton(
                            isExpanded: _isFilterExpanded,
                            selectedPriority: state.priorityFilter,
                            selectedDueDate: state.dueDateFilter,
                            onTap: () => setState(() => _isFilterExpanded = !_isFilterExpanded),
                          ),
                        ],
                      ),
                      if (_isFilterExpanded) ...[
                        const SizedBox(height: 12),
                        FilterExpandedContent(
                          selectedPriority: state.priorityFilter,
                          selectedDueDate: state.dueDateFilter,
                          onPriorityChanged: (priority) {
                            context.read<HomeBloc>().add(
                              FilterTodosRequested(
                                priorityFilter: priority,
                                dueDateFilter: state.dueDateFilter,
                              ),
                            );
                          },
                          onDueDateChanged: (dueDate) {
                            context.read<HomeBloc>().add(
                              FilterTodosRequested(
                                priorityFilter: state.priorityFilter,
                                dueDateFilter: dueDate,
                              ),
                            );
                          },
                          onClearFilters: () {
                            context.read<HomeBloc>().add(
                              const FilterTodosRequested(
                                priorityFilter: null,
                                dueDateFilter: null,
                              ),
                            );
                          },
                        ),
                      ],
                    ],
                  ),
                ),
                Expanded(child: TodoList(todos: state.todos)),
              ],
            );
          }
          if (state is HomeError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 64, color: Colors.red.shade300),
                  const SizedBox(height: 16),
                  Text(state.message, style: TextStyle(fontSize: 16, color: Colors.grey.shade300)),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.amber),
                    onPressed: () => context.read<HomeBloc>().add(const LoadTodosRequested()),
                    child: const Text('Retry', style: TextStyle(color: Colors.black)),
                  ),
                ],
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => const AddTodoView()),
          );
          if (context.mounted) {
            context.read<HomeBloc>().add(const LoadTodosRequested());
          }
        },
        child: const Icon(Icons.add, color: Colors.black),
      ),
    );
  }
}
