import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:mt_todo/core/services/notification_service.dart';
import 'package:mt_todo/core/theme/app_theme.dart';
import 'package:mt_todo/data/models/todo_models.dart';
import 'package:mt_todo/data/repositories/todo_repository.dart';
import 'package:mt_todo/ui/add_todo/bloc/addtodo_bloc.dart';
import 'package:mt_todo/ui/home_page/bloc/home_bloc.dart';
import 'package:mt_todo/ui/home_page/home_page_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(TodoModelAdapter());
  await Hive.openBox<TodoModel>('todos');

  final notificationService = LocalNotificationService();
  await notificationService.initialize();

  final todoRepository = TodoRepository();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AddtodoBloc(todoRepository, notificationService)),
        BlocProvider(create: (_) => HomeBloc(todoRepository, notificationService)),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme().darkTheme,
      debugShowCheckedModeBanner: false,
      home: const HomePageView(),
    );
  }
}
