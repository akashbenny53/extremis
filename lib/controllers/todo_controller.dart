import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../models/todo_model.dart';

class TodoController extends GetxController {
  final GetStorage box = GetStorage();

  final RxList<Todo> todos = <Todo>[].obs;

  final RxList<Todo> filteredTodos = <Todo>[].obs;

  RxBool isPressed = false.obs;

  Todo? lastDeleted;

  int? lastDeletedIndex;

  List<Todo>? lastClearedTodos;

  @override
  void onInit() {
    super.onInit();

    loadTodos();
  }

  void saveTodos() {
    final data = todos
        .map(
          (t) => {
            "title": t.title,
            "description": t.description,
            "start": t.startDate?.toIso8601String(),
            "end": t.endDate?.toIso8601String(),
            "category": t.category,
            "color": t.categoryColor.toARGB32(),
            "done": t.isDone.value,
          },
        )
        .toList();

    box.write("todos", data);
  }

  void refreshTodos() {
    saveTodos();

    todos.refresh();

    filteredTodos.assignAll(todos);

    update();
  }

  void loadTodos() {
    final data = box.read("todos") ?? [];

    todos.value = List<Map<String, dynamic>>.from(data).map((e) {
      return Todo(
        title: e["title"],
        description: e["description"],
        startDate: e["start"] != null ? DateTime.parse(e["start"]) : null,
        endDate: e["end"] != null ? DateTime.parse(e["end"]) : null,
        category: e["category"],
        categoryColor: Color(e["color"] as int),
        isDone: e["done"],
      );
    }).toList();

    filteredTodos.assignAll(todos);
  }

  void addTodo(
    String title,
    String desc,
    DateTime? start,
    DateTime? end,
    String category,
    Color color,
  ) {
    if (title.trim().isEmpty) return;

    todos.add(
      Todo(
        title: title,
        description: desc,
        startDate: start,
        endDate: end,
        category: category,
        categoryColor: color,
      ),
    );

    Future.microtask(() {
      filteredTodos.assignAll(todos);
    });

    saveTodos();
  }

  void toggleTodo(int index) {
    if (index < 0 || index >= todos.length) return;

    todos[index].isDone.toggle();

    Future.microtask(() {
      filteredTodos.assignAll(todos);
    });

    saveTodos();
  }

  void deleteTodo(int index) {
    if (index < 0 || index >= todos.length) return;

    lastDeleted = todos[index];

    lastDeletedIndex = index;

    todos.removeAt(index);

    Future.microtask(() {
      filteredTodos.assignAll(todos);
    });

    saveTodos();
    update();
  }

  void undoDelete() {
    if (lastDeleted != null && lastDeletedIndex != null) {
      todos.insert(lastDeletedIndex!, lastDeleted!);

      Future.microtask(() {
        filteredTodos.assignAll(todos);
      });

      saveTodos();
      update();

      lastDeleted = null;

      lastDeletedIndex = null;
    }
  }

  void updateTodo(
    int index,
    String title,
    String desc,
    DateTime? start,
    DateTime? end,
    String category,
    Color color,
  ) {
    if (index < 0 || index >= todos.length) return;

    if (title.trim().isEmpty) return;

    todos[index].title = title;

    todos[index].description = desc;

    todos[index].startDate = start;

    todos[index].endDate = end;

    todos[index].category = category;

    todos[index].categoryColor = color;

    todos.refresh();

    Future.microtask(() {
      filteredTodos.assignAll(todos);
    });

    saveTodos();
  }

  double get progress {
    final today = todayTasks;

    if (today.isEmpty) return 0;

    final int completed = today.where((t) => t.isDone.value).length;

    return completed / today.length;
  }

  void clearAll() {
    lastClearedTodos = List.from(todos);

    todos.clear();

    Future.microtask(() {
      filteredTodos.assignAll(todos);
    });

    saveTodos();
  }

  void undoClearAll() {
    if (lastClearedTodos != null) {
      todos.assignAll(lastClearedTodos!);

      Future.microtask(() {
        filteredTodos.assignAll(todos);
      });

      saveTodos();
    }
  }

  void searchTasks(String query) {
    if (query.isEmpty) {
      filteredTodos.assignAll(todos);
    } else {
      final lowerQuery = query.toLowerCase();

      filteredTodos.assignAll(
        todos.where(
          (todo) =>
              todo.title.toLowerCase().contains(lowerQuery) ||
              todo.description.toLowerCase().contains(lowerQuery),
        ),
      );
    }
  }

  List<Todo> get completedTasks => todos.where((t) => t.isDone.value).toList();

  List<Todo> get pendingTasks => todos.where((t) => !t.isDone.value).toList();

  List<Todo> get todayTasks {
    final now = DateTime.now();

    return todos.where((todo) {
      if (todo.startDate == null) {
        return false;
      }

      return todo.startDate!.year == now.year &&
          todo.startDate!.month == now.month &&
          todo.startDate!.day == now.day;
    }).toList();
  }
}
