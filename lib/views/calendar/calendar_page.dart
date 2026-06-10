import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:table_calendar/table_calendar.dart';
import '../task_detail/task_detail_page.dart';
import '../../controllers/todo_controller.dart';

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  final TodoController controller = Get.find<TodoController>();

  DateTime focusedDay = DateTime.now();

  DateTime selectedDay = DateTime.now();

  bool isTaskInRange(DateTime selected, DateTime? start, DateTime? end) {
    if (start == null || end == null) {
      return false;
    }

    final selectedDate = DateTime(selected.year, selected.month, selected.day);

    final startDate = DateTime(start.year, start.month, start.day);

    final endDate = DateTime(end.year, end.month, end.day);

    return (selectedDate.isAfter(startDate) ||
            isSameDay(selectedDate, startDate)) &&
        (selectedDate.isBefore(endDate) || isSameDay(selectedDate, endDate));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final bool isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Obx(() {
            final allTasks = controller.todos;

            final tasks = allTasks.where((task) {
              return isTaskInRange(selectedDay, task.startDate, task.endDate);
            }).toList();

            return CustomScrollView(
              physics: const BouncingScrollPhysics(),

              slivers: [
                SliverToBoxAdapter(
                  child: Column(
                    children: [
                      const SizedBox(height: 10),

                      Text(
                        "Calendar",
                        style: TextStyle(
                          fontSize: 34,
                          fontWeight: FontWeight.bold,
                          color: theme.textTheme.bodyLarge?.color,
                        ),
                      ),

                      const SizedBox(height: 24),

                      Container(
                        padding: const EdgeInsets.all(16),

                        decoration: BoxDecoration(
                          color: theme.cardColor,

                          borderRadius: BorderRadius.circular(30),

                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(
                                alpha: isDark ? 0.15 : 0.03,
                              ),

                              blurRadius: 14,
                              offset: Offset(0, 6),
                            ),
                          ],
                        ),

                        child: TableCalendar(
                          firstDay: DateTime.utc(2020, 1, 1),

                          lastDay: DateTime.utc(2035, 12, 31),

                          focusedDay: focusedDay,

                          selectedDayPredicate: (day) =>
                              isSameDay(selectedDay, day),

                          onDaySelected: (selected, focused) {
                            setState(() {
                              selectedDay = selected;

                              focusedDay = focused;
                            });
                          },

                          calendarStyle: CalendarStyle(
                            todayDecoration: BoxDecoration(
                              color: Colors.green.withValues(alpha: 0.4),
                              shape: BoxShape.circle,
                            ),

                            selectedDecoration: const BoxDecoration(
                              color: Colors.green,

                              shape: BoxShape.circle,
                            ),

                            markersMaxCount: 4,

                            markerSize: 7,

                            markersAlignment: Alignment.bottomCenter,

                            markerMargin: const EdgeInsets.symmetric(
                              horizontal: 1,
                            ),

                            markerDecoration: const BoxDecoration(
                              shape: BoxShape.circle,
                            ),

                            weekendTextStyle: TextStyle(
                              color: Colors.grey.shade500,
                            ),

                            defaultTextStyle: TextStyle(
                              color: theme.textTheme.bodyLarge?.color,
                            ),
                          ),

                          headerStyle: const HeaderStyle(
                            formatButtonVisible: false,

                            titleCentered: true,
                          ),

                          eventLoader: (day) {
                            return allTasks.where((task) {
                              return isTaskInRange(
                                day,
                                task.startDate,
                                task.endDate,
                              );
                            }).toList();
                          },

                          calendarBuilders: CalendarBuilders(
                            markerBuilder: (context, day, events) {
                              if (events.isEmpty) {
                                return const SizedBox();
                              }

                              return Positioned(
                                bottom: 4,

                                child: Row(
                                  mainAxisSize: MainAxisSize.min,

                                  children: events.take(4).map((event) {
                                    final task = event as dynamic;

                                    return Container(
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 1,
                                      ),

                                      width: 7,

                                      height: 7,

                                      decoration: BoxDecoration(
                                        color: task.categoryColor,

                                        shape: BoxShape.circle,
                                      ),
                                    );
                                  }).toList(),
                                ),
                              );
                            },
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),
                    ],
                  ),
                ),

                if (tasks.isEmpty)
                  SliverFillRemaining(
                    hasScrollBody: false,

                    child: Center(
                      child: Text(
                        "No tasks scheduled",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey.shade500,
                        ),
                      ),
                    ),
                  )
                else
                  SliverList(
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final task = tasks[index];

                      return GestureDetector(
                        onTap: () {
                          Get.to(
                            () => TaskDetailPage(
                              todo: task,
                              index: controller.todos.indexOf(task),
                            ),
                          );
                        },

                        child: Container(
                          margin: const EdgeInsets.only(bottom: 16),

                          padding: const EdgeInsets.all(16),

                          decoration: BoxDecoration(
                            color: theme.cardColor,

                            borderRadius: BorderRadius.circular(24),

                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(
                                  alpha: isDark ? 0.15 : 0.03,
                                ),

                                blurRadius: 14,

                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),

                          child: Row(
                            children: [
                              Container(
                                height: 14,

                                width: 14,

                                decoration: BoxDecoration(
                                  color: task.categoryColor,

                                  shape: BoxShape.circle,
                                ),
                              ),

                              const SizedBox(width: 16),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,

                                  children: [
                                    Text(
                                      task.title,

                                      maxLines: 1,

                                      overflow: TextOverflow.ellipsis,

                                      style: TextStyle(
                                        fontSize: 17,

                                        fontWeight: FontWeight.bold,

                                        decoration: task.isDone.value
                                            ? TextDecoration.lineThrough
                                            : null,
                                      ),
                                    ),

                                    const SizedBox(height: 6),

                                    Text(
                                      task.category,
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: task.categoryColor,
                                      ),
                                    ),

                                    const SizedBox(height: 8),

                                    Text(
                                      "${task.startDate?.day}/${task.startDate?.month} → ${task.endDate?.day}/${task.endDate?.month}",

                                      style: const TextStyle(
                                        fontSize: 12,

                                        color: Colors.green,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }, childCount: tasks.length),
                  ),
              ],
            );
          }),
        ),
      ),
    );
  }
}
