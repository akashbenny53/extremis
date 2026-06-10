import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todo_list/views/task_detail/task_detail_page.dart';
import '../../controllers/profile.controller.dart';
import '../../controllers/todo_controller.dart';
import '../../models/todo_model.dart';
import '../profile/profile_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool isSearchOpen = false;

  String selectedFilter = "today";

  final TextEditingController searchController = TextEditingController();

  @override
  void dispose() {
    searchController.dispose();

    super.dispose();
  }

  List<Todo> getFilteredTasks(TodoController controller) {
    switch (selectedFilter) {
      case "completed":
        return controller.filteredTodos
            .where((todo) => todo.isDone.value)
            .toList();

      case "all":
        return controller.filteredTodos;

      default:
        return controller.filteredTodos.where((todo) {
          if (todo.startDate == null) {
            return false;
          }

          final now = DateTime.now();

          return todo.startDate!.year == now.year &&
              todo.startDate!.month == now.month &&
              todo.startDate!.day == now.day;
        }).toList();
    }
  }

  @override
  Widget build(BuildContext context) {
    final TodoController controller = Get.find<TodoController>();

    final ProfileController profileController = Get.find<ProfileController>();

    final theme = Theme.of(context);

    final bool isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),

          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),

            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Obx(
                            () => Text(
                              "Hi, ${profileController.name.value}",

                              maxLines: 1,

                              overflow: TextOverflow.ellipsis,

                              style: const TextStyle(
                                fontSize: 34,

                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 10),

                        AnimatedContainer(
                          duration: const Duration(milliseconds: 450),

                          curve: Curves.easeInOutCubic,

                          width: isSearchOpen ? 180 : 48,

                          height: 48,

                          decoration: BoxDecoration(
                            color: isDark
                                ? const Color(0xFF1F1F1F)
                                : Colors.white,

                            borderRadius: BorderRadius.circular(24),

                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.06),
                                blurRadius: 15,

                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),

                          child: Row(
                            children: [
                              IconButton(
                                splashRadius: 20,

                                iconSize: 20,

                                icon: Icon(
                                  isSearchOpen
                                      ? Icons.close_rounded
                                      : Icons.search_rounded,

                                  color: isDark ? Colors.white : Colors.black,
                                ),

                                onPressed: () {
                                  setState(() {
                                    isSearchOpen = !isSearchOpen;

                                    if (!isSearchOpen) {
                                      searchController.clear();

                                      controller.searchTasks("");
                                    }
                                  });
                                },
                              ),

                              if (isSearchOpen)
                                Expanded(
                                  child: TextField(
                                    controller: searchController,

                                    cursorColor: isDark
                                        ? Colors.white
                                        : Colors.black,

                                    onChanged: (value) {
                                      controller.searchTasks(value);
                                    },

                                    style: TextStyle(
                                      color: isDark
                                          ? Colors.white
                                          : Colors.black,

                                      fontSize: 15,

                                      fontWeight: FontWeight.w500,
                                    ),

                                    decoration: InputDecoration(
                                      hintText: "Search tasks...",

                                      hintStyle: TextStyle(
                                        color: Colors.grey.shade500,

                                        fontSize: 15,
                                      ),

                                      border: InputBorder.none,

                                      isCollapsed: true,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),

                        const SizedBox(width: 10),

                        GestureDetector(
                          onTap: () {
                            Get.to(() => const ProfilePage());
                          },

                          child: Obx(() {
                            final imagePath =
                                profileController.profileImagePath.value;

                            final bool hasImage =
                                imagePath.isNotEmpty &&
                                File(imagePath).existsSync();

                            return Container(
                              width: 48,

                              height: 48,

                              decoration: BoxDecoration(
                                shape: BoxShape.circle,

                                color: Colors.green,

                                image: hasImage
                                    ? DecorationImage(
                                        image: FileImage(File(imagePath)),

                                        fit: BoxFit.cover,
                                      )
                                    : null,

                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.green.withValues(alpha: 0.25),
                                    blurRadius: 12,

                                    offset: const Offset(0, 5),
                                  ),
                                ],
                              ),

                              child: !hasImage
                                  ? const Icon(
                                      Icons.person,

                                      color: Colors.white,

                                      size: 22,
                                    )
                                  : null,
                            );
                          }),
                        ),
                      ],
                    ),

                    const SizedBox(height: 26),

                    Obx(
                      () => Container(
                        width: double.infinity,

                        padding: const EdgeInsets.all(22),

                        decoration: BoxDecoration(
                          color: theme.cardColor,

                          borderRadius: BorderRadius.circular(30),

                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(
                                alpha: isDark ? 0.18 : 0.05,
                              ),

                              blurRadius: 20,

                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Text(
                              "Today's Progress",

                              style: TextStyle(
                                fontSize: 16,

                                fontWeight: FontWeight.w600,

                                color: Colors.grey.shade500,
                              ),
                            ),

                            const SizedBox(height: 14),

                            Text(
                              "${(controller.progress * 100).toInt()}%",

                              style: const TextStyle(
                                fontSize: 40,

                                fontWeight: FontWeight.w900,

                                color: Colors.green,
                              ),
                            ),

                            const SizedBox(height: 16),

                            ClipRRect(
                              borderRadius: BorderRadius.circular(20),

                              child: LinearProgressIndicator(
                                minHeight: 10,

                                value: controller.progress,

                                backgroundColor: isDark
                                    ? Colors.grey.shade800
                                    : Colors.grey.shade200,

                                valueColor: const AlwaysStoppedAnimation(
                                  Colors.green,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    Row(
                      children: [
                        Expanded(
                          child: buildFilterButton(title: "All", value: "all"),
                        ),

                        const SizedBox(width: 10),

                        Expanded(
                          child: buildFilterButton(
                            title: "Today's",
                            value: "today",
                          ),
                        ),

                        const SizedBox(width: 10),

                        Expanded(
                          child: buildFilterButton(
                            title: "Completed",
                            value: "completed",
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),
                  ],
                ),
              ),

              Obx(() {
                final filteredTasks = getFilteredTasks(controller);

                if (filteredTasks.isEmpty) {
                  return SliverFillRemaining(
                    hasScrollBody: false,

                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,

                        children: [
                          Icon(
                            Icons.task_alt_rounded,

                            size: 90,

                            color: Colors.grey.shade300,
                          ),

                          const SizedBox(height: 18),

                          Text(
                            controller.todos.isEmpty
                                ? "No tasks yet"
                                : "No matching tasks",

                            style: TextStyle(
                              fontSize: 28,

                              fontWeight: FontWeight.w800,

                              color: theme.textTheme.bodyLarge?.color,
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            controller.todos.isEmpty
                                ? "Tap + to add your first task"
                                : "Try another keyword",

                            style: TextStyle(
                              fontSize: 16,

                              color: Colors.grey.shade500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return SliverList(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final Todo todo = filteredTasks[index];

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),

                      child: Dismissible(
                        key: Key(todo.title + index.toString()),

                        direction: DismissDirection.endToStart,

                        background: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(28),

                            gradient: const LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,

                              colors: [Color(0xFFFF1744), Color(0xFFFF005C)],
                            ),

                            boxShadow: [
                              BoxShadow(
                                color: const Color(
                                  0xFFFF005C,
                                ).withValues(alpha: 0.35),

                                blurRadius: 20,

                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),

                          alignment: Alignment.centerRight,

                          padding: const EdgeInsets.only(right: 26),

                          child: const Icon(
                            Icons.delete_rounded,

                            color: Colors.white,

                            size: 28,
                          ),
                        ),
                        onDismissed: (_) {
                          final deletedTask = todo;

                          final deletedIndex = controller.todos.indexOf(todo);

                          controller.todos.removeAt(deletedIndex);

                          controller.searchTasks(searchController.text);

                          controller.update();

                          bool isUndoPressed = false;

                          Get.closeAllSnackbars();

                          Get.rawSnackbar(
                            snackPosition: SnackPosition.BOTTOM,

                            backgroundColor: isDark
                                ? const Color(0xFF111111)
                                : Colors.white,

                            borderRadius: 28,

                            margin: const EdgeInsets.fromLTRB(14, 0, 14, 18),

                            padding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 16,
                            ),

                            duration: const Duration(seconds: 4),

                            boxShadows: [
                              BoxShadow(
                                color: Colors.black.withValues(
                                  alpha: isDark ? 0.35 : 0.08,
                                ),
                                blurRadius: 24,

                                offset: const Offset(0, 10),
                              ),
                            ],

                            messageText: Row(
                              children: [
                                Container(
                                  height: 52,
                                  width: 52,

                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,

                                    gradient: RadialGradient(
                                      colors: [
                                        const Color(
                                          0xFFFF005C,
                                        ).withValues(alpha: 0.20),
                                        Colors.transparent,
                                      ],
                                    ),
                                  ),

                                  child: const Icon(
                                    Icons.delete_rounded,

                                    color: Color(0xFFFF005C),

                                    size: 28,
                                  ),
                                ),

                                const SizedBox(width: 16),

                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,

                                    mainAxisSize: MainAxisSize.min,

                                    children: [
                                      Text(
                                        "Task Deleted",

                                        style: TextStyle(
                                          color: isDark
                                              ? Colors.white
                                              : Colors.black,

                                          fontWeight: FontWeight.w700,

                                          fontSize: 18,
                                        ),
                                      ),

                                      const SizedBox(height: 4),

                                      Text(
                                        "${todo.title} removed",

                                        maxLines: 1,

                                        overflow: TextOverflow.ellipsis,

                                        style: TextStyle(
                                          color: isDark
                                              ? Colors.grey.shade500
                                              : Colors.grey.shade700,

                                          fontSize: 14,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                GestureDetector(
                                  onTap: () {
                                    if (isUndoPressed) return;

                                    isUndoPressed = true;

                                    controller.todos.insert(
                                      deletedIndex,
                                      deletedTask,
                                    );

                                    controller.searchTasks(
                                      searchController.text,
                                    );

                                    controller.update();

                                    Get.closeCurrentSnackbar();
                                  },

                                  child: const Padding(
                                    padding: EdgeInsets.only(left: 10),

                                    child: Text(
                                      "UNDO",

                                      style: TextStyle(
                                        color: Color(0xFF00E676),

                                        fontWeight: FontWeight.w700,

                                        fontSize: 15,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },

                        child: GestureDetector(
                          onTap: () {
                            Get.to(
                              () => TaskDetailPage(
                                todo: todo,

                                index: controller.todos.indexOf(todo),
                              ),
                            );
                          },

                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 18,
                            ),

                            decoration: BoxDecoration(
                              color: theme.cardColor,

                              borderRadius: BorderRadius.circular(28),

                              border: Border.all(
                                color: isDark
                                    ? Colors.white.withValues(alpha: 0.04)
                                    : Colors.black.withValues(alpha: 0.05),
                              ),

                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(
                                    alpha: isDark ? 0.16 : 0.04,
                                  ),

                                  blurRadius: 18,

                                  offset: const Offset(0, 8),
                                ),
                              ],
                            ),

                            child: Row(
                              children: [
                                Container(
                                  height: 14,

                                  width: 14,

                                  decoration: BoxDecoration(
                                    color: todo.categoryColor,

                                    shape: BoxShape.circle,
                                  ),
                                ),

                                const SizedBox(width: 18),

                                Expanded(
                                  child: Obx(
                                    () => Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,

                                      children: [
                                        Text(
                                          todo.title,

                                          maxLines: 1,

                                          overflow: TextOverflow.ellipsis,

                                          style: TextStyle(
                                            fontSize: 18,

                                            fontWeight: FontWeight.w800,

                                            decoration: todo.isDone.value
                                                ? TextDecoration.lineThrough
                                                : null,

                                            color: todo.isDone.value
                                                ? Colors.grey
                                                : theme
                                                      .textTheme
                                                      .bodyLarge
                                                      ?.color,
                                          ),
                                        ),

                                        const SizedBox(height: 6),

                                        Text(
                                          todo.category,

                                          style: TextStyle(
                                            fontSize: 13,

                                            fontWeight: FontWeight.w600,

                                            color: Colors.grey.shade500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),

                                const SizedBox(width: 16),

                                Obx(
                                  () => GestureDetector(
                                    onTap: () {
                                      todo.isDone.toggle();

                                      controller.todos.refresh();
                                    },

                                    child: AnimatedContainer(
                                      duration: const Duration(
                                        milliseconds: 250,
                                      ),

                                      height: 28,
                                      width: 28,

                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,

                                        color: todo.isDone.value
                                            ? Colors.green
                                            : Colors.transparent,

                                        border: Border.all(
                                          color: todo.isDone.value
                                              ? Colors.green
                                              : Colors.grey.shade500,

                                          width: 2,
                                        ),
                                      ),

                                      child: todo.isDone.value
                                          ? const Icon(
                                              Icons.check_rounded,

                                              color: Colors.white,

                                              size: 16,
                                            )
                                          : null,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }, childCount: filteredTasks.length),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildFilterButton({required String title, required String value}) {
    final bool isSelected = selectedFilter == value;

    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedFilter = value;
        });
      },

      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),

        curve: Curves.easeInOut,

        height: 54,

        decoration: BoxDecoration(
          color: isSelected
              ? Colors.green.withValues(alpha: 0.14)
              : (isDark ? const Color(0xFF161616) : Colors.white),

          borderRadius: BorderRadius.circular(20),

          border: Border.all(
            color: isSelected
                ? Colors.green
                : (isDark
                      ? Colors.white.withValues(alpha: 0.04)
                      : Colors.black.withValues(alpha: 0.05)),
          ),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.18 : 0.04),
              blurRadius: 18,

              offset: const Offset(0, 8),
            ),
          ],
        ),

        child: Center(
          child: Text(
            title,

            style: TextStyle(
              color: isSelected
                  ? Colors.green
                  : (isDark ? Colors.white : Colors.black87),

              fontWeight: FontWeight.w700,

              fontSize: 15,
            ),
          ),
        ),
      ),
    );
  }
}
