import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../main_screen.dart';
import '../../controllers/todo_controller.dart';
import '../edit_task/edit_task_page.dart';

class TaskDetailPage extends StatelessWidget {
  static const Color primaryGreen = Color(0xFF22C55E);
  final dynamic todo;
  final int index;

  const TaskDetailPage({super.key, required this.todo, required this.index});

  @override
  Widget build(BuildContext context) {
    final TodoController controller = Get.find<TodoController>();

    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF0B0B0B)
          : const Color(0xFFF5F7FB),

      body: Stack(
        children: [
          Container(
            height: 360,
            width: double.infinity,

            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,

                colors: [Color(0xFF0B0B0B), primaryGreen, Color(0xFF0B0B0B)],
              ),
            ),
          ),

          Positioned.fill(
            child: IgnorePointer(
              child: Opacity(
                opacity: 0.12,

                child: CustomPaint(painter: WavePainter()),
              ),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),

              child: Column(
                children: [
                  const SizedBox(height: 18),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 22),

                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                      children: [
                        _topButton(
                          icon: Icons.arrow_back_ios_new_rounded,

                          iconColor: isDark ? Colors.white : Colors.black,
                          onTap: () {
                            Get.back();
                          },
                          isDark: isDark,
                        ),

                        Row(
                          children: [
                            _topButton(
                              icon: Icons.edit_rounded,

                              iconColor: isDark ? Colors.white : Colors.black,
                              onTap: () async {
                                await Get.off(
                                  () => EditTaskPage(todo: todo, index: index),
                                );
                              },

                              isDark: isDark,
                            ),

                            const SizedBox(width: 14),

                            _topButton(
                              icon: Icons.delete_rounded,

                              iconColor: Colors.redAccent,

                              onTap: () {
                                _showDeleteDialog(context, controller, isDark);
                              },
                              isDark: isDark,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 42),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 34),

                    child: Align(
                      alignment: Alignment.centerLeft,

                      child: Text(
                        todo.title ?? "Task",

                        maxLines: 2,

                        overflow: TextOverflow.ellipsis,

                        style: const TextStyle(
                          fontSize: 42,

                          fontWeight: FontWeight.w700,

                          color: Colors.white,

                          letterSpacing: -1,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 26),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 34),

                    child: Row(
                      children: [
                        Obx(
                          () => _tag(
                            icon: Icons.access_time_rounded,

                            text: todo.isDone.value ? "Completed" : "Pending",

                            bg: isDark
                                ? Colors.white.withValues(alpha: 0.15)
                                : Colors.white.withValues(alpha: 0.15),

                            border: todo.isDone.value
                                ? const Color(
                                    0xFF22C55E,
                                  ).withValues(alpha: 0.55)
                                : const Color(
                                    0xFFFFC107,
                                  ).withValues(alpha: 0.55),

                            textColor: isDark
                                ? Colors.white
                                : const Color(0xFF111827),

                            iconColor: todo.isDone.value
                                ? primaryGreen
                                : const Color(0xFFFFC107),
                          ),
                        ),

                        const SizedBox(width: 14),

                        _tag(
                          icon: Icons.circle,

                          text: todo.category ?? "General",

                          bg: _getCategoryColor(
                            todo.category,
                          ).withValues(alpha: 0.16),

                          border: _getCategoryColor(
                            todo.category,
                          ).withValues(alpha: 0.90),

                          textColor: isDark ? Colors.white : Colors.black87,

                          iconColor: _getCategoryColor(todo.category),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 34),

                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 22),

                    padding: const EdgeInsets.all(24),

                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(34),

                      color: isDark
                          ? const Color(0xFF1E1E1E)
                          : Colors.white.withValues(alpha: 0.96),

                      border: Border.all(
                        color: isDark
                            ? Colors.white.withValues(alpha: 0.04)
                            : Colors.black.withValues(alpha: 0.05),
                      ),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(
                            alpha: isDark ? 0.45 : 0.08,
                          ),

                          blurRadius: 28,

                          offset: const Offset(0, 18),
                        ),
                      ],
                    ),

                    child: Column(
                      children: [
                        _detailTile(
                          icon: Icons.description_outlined,

                          title: "Description",

                          subtitle: todo.description ?? "No description",

                          isDark: isDark,
                        ),

                        _divider(isDark),

                        _detailTile(
                          icon: Icons.calendar_month_rounded,

                          title: "Start Date",

                          subtitle:
                              "${todo.startDate?.day}/${todo.startDate?.month}/${todo.startDate?.year}",

                          isDark: isDark,
                        ),

                        _divider(isDark),

                        _detailTile(
                          icon: Icons.access_time_rounded,

                          title: "Start Time",

                          subtitle:
                              "${todo.startDate?.hour.toString().padLeft(2, '0')}:${todo.startDate?.minute.toString().padLeft(2, '0')}",

                          isDark: isDark,
                        ),

                        _divider(isDark),

                        _detailTile(
                          icon: Icons.event_available_rounded,

                          title: "End Date",

                          subtitle:
                              "${todo.endDate?.day}/${todo.endDate?.month}/${todo.endDate?.year}",

                          isDark: isDark,
                        ),

                        _divider(isDark),

                        _detailTile(
                          icon: Icons.watch_later_outlined,

                          title: "End Time",

                          subtitle:
                              "${todo.endDate?.hour.toString().padLeft(2, '0')}:${todo.endDate?.minute.toString().padLeft(2, '0')}",

                          isDark: isDark,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 26),

                  GestureDetector(
                    onTapDown: (_) {
                      controller.isPressed.value = true;
                    },

                    onTapUp: (_) {
                      controller.isPressed.value = false;
                    },

                    onTapCancel: () {
                      controller.isPressed.value = false;
                    },

                    onTap: () {
                      todo.isDone.value = !todo.isDone.value;

                      controller.todos.refresh();
                    },
                    child: Obx(
                      () => AnimatedScale(
                        duration: const Duration(milliseconds: 120),

                        scale: controller.isPressed.value ? 0.97 : 1,

                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 350),

                          curve: Curves.easeInOut,

                          height: 68,

                          margin: const EdgeInsets.symmetric(horizontal: 22),

                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(24),

                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,

                              colors: todo.isDone.value
                                  ? [
                                      const Color(0xFF166534),
                                      const Color(0xFF15803D),
                                    ]
                                  : [
                                      const Color(0xFF00E676),
                                      const Color(0xFF00C853),
                                    ],
                            ),

                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF22C55E).withValues(
                                  alpha: todo.isDone.value ? 0.42 : 0.28,
                                ),

                                blurRadius: todo.isDone.value ? 32 : 18,

                                spreadRadius: todo.isDone.value ? 1 : 0,

                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),

                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,

                            children: [
                              AnimatedSwitcher(
                                duration: const Duration(milliseconds: 250),

                                child: Icon(
                                  todo.isDone.value
                                      ? Icons.check_circle_rounded
                                      : Icons.radio_button_unchecked,

                                  key: ValueKey(todo.isDone.value),

                                  color: Colors.white,

                                  size: 24,
                                ),
                              ),

                              const SizedBox(width: 14),

                              AnimatedSwitcher(
                                duration: const Duration(milliseconds: 250),

                                child: Text(
                                  todo.isDone.value
                                      ? "Mark as Pending"
                                      : "Mark as Completed",

                                  key: ValueKey(todo.isDone.value),

                                  style: const TextStyle(
                                    color: Colors.white,

                                    fontWeight: FontWeight.w700,

                                    fontSize: 18,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _topButton({
    required IconData icon,
    required Color iconColor,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    return GestureDetector(
      onTap: onTap,

      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),

        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),

          child: Container(
            height: 50,
            width: 50,

            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(34),

              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,

                colors: isDark
                    ? [const Color(0xFF2A2A2A), const Color(0xFF171717)]
                    : [const Color(0xFFFFFFFF), const Color(0xFFEDEDED)],
              ),

              border: Border.all(
                color: isDark
                    ? Colors.white.withValues(alpha: 0.04)
                    : Colors.black.withValues(alpha: 0.05),
              ),

              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: isDark ? 0.45 : 0.08),

                  blurRadius: 28,

                  offset: const Offset(0, 18),
                ),
              ],
            ),
            child: Icon(icon, color: iconColor, size: 26),
          ),
        ),
      ),
    );
  }

  Widget _tag({
    required IconData icon,
    required String text,
    required Color bg,
    required Color border,
    required Color textColor,
    required Color iconColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),

      decoration: BoxDecoration(
        color: bg,

        borderRadius: BorderRadius.circular(18),

        border: Border.all(color: border),
      ),

      child: Row(
        children: [
          Icon(icon, color: iconColor, size: 16),

          const SizedBox(width: 10),

          Text(
            text,

            style: TextStyle(
              color: textColor,

              fontWeight: FontWeight.w600,

              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }

  Color _getCategoryColor(String? category) {
    switch (category?.toLowerCase()) {
      case "personal":
        return const Color(0xFF00C853);

      case "work":
        return const Color(0xFF2196F3);

      case "study":
        return const Color(0xFFFF9800);

      case "health":
        return const Color(0xFFFF3D00);

      case "shopping":
        return const Color(0xFFB000E6);

      default:
        return primaryGreen;
    }
  }

  Widget _detailTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool isDark,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Container(
          height: 58,
          width: 58,

          decoration: BoxDecoration(
            shape: BoxShape.circle,

            color: primaryGreen.withValues(alpha: 0.15),
          ),

          child: Icon(icon, color: primaryGreen, size: 28),
        ),

        const SizedBox(width: 18),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Text(
                title,

                style: TextStyle(
                  fontSize: 18,

                  fontWeight: FontWeight.w700,

                  color: isDark ? Colors.white : Colors.black,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                subtitle,

                style: TextStyle(
                  height: 1.7,

                  fontSize: 16,

                  color: isDark
                      ? Colors.white.withValues(alpha: 0.72)
                      : Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _divider(bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),

      child: Divider(
        color: isDark
            ? Colors.white.withValues(alpha: 0.06)
            : Colors.black.withValues(alpha: 0.05),

        thickness: 1,
      ),
    );
  }

  void _showDeleteDialog(
    BuildContext context,
    TodoController controller,
    bool isDark,
  ) {
    Get.bottomSheet(
      Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),

        padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),

        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF111111) : Colors.white,

          borderRadius: BorderRadius.circular(38),

          border: Border.all(
            color: isDark
                ? Colors.white.withValues(alpha: 0.05)
                : Colors.black.withValues(alpha: 0.05),
          ),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.45 : 0.08),

              blurRadius: 40,

              offset: const Offset(0, 20),
            ),
          ],
        ),

        child: Column(
          mainAxisSize: MainAxisSize.min,

          children: [
            Container(
              width: 72,
              height: 6,

              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),

                gradient: const LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,

                  colors: [
                    Color(0xFF00FF87),
                    Color(0xFF60EFFF),
                    Color(0xFFE5E7EB),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 22),

            Container(
              height: 76,
              width: 76,

              decoration: BoxDecoration(
                shape: BoxShape.circle,

                gradient: RadialGradient(
                  colors: [
                    const Color(0xFFFF005C).withValues(alpha: 0.32),

                    const Color(0xFFFF005C).withValues(alpha: 0.02),
                  ],
                ),

                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFF005C).withValues(alpha: 0.45),

                    blurRadius: 28,

                    spreadRadius: 1,
                  ),
                ],
              ),

              child: const Icon(
                Icons.delete_rounded,

                color: Color(0xFFFF005C),

                size: 36,
              ),
            ),

            const SizedBox(height: 24),

            Text(
              "Delete Task?",

              textAlign: TextAlign.center,

              style: TextStyle(
                fontSize: 20,

                fontWeight: FontWeight.w700,

                color: isDark ? Colors.white : Colors.black,
              ),
            ),

            const SizedBox(height: 18),

            Text(
              "This task will be permanently deleted.",

              textAlign: TextAlign.center,

              style: TextStyle(
                fontSize: 14,

                height: 1.5,

                fontWeight: FontWeight.w400,

                color: isDark ? Colors.grey.shade400 : Colors.grey.shade700,
              ),
            ),

            const SizedBox(height: 28),

            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Get.back();
                    },

                    child: Container(
                      height: 54,

                      decoration: BoxDecoration(
                        color: isDark
                            ? const Color(0xFF111111)
                            : const Color(0xFFF3F4F6),

                        borderRadius: BorderRadius.circular(20),

                        border: Border.all(
                          color: const Color(
                            0xFF00E676,
                          ).withValues(alpha: 0.18),
                        ),

                        boxShadow: [
                          BoxShadow(
                            color: const Color(
                              0xFF00E676,
                            ).withValues(alpha: 0.06),

                            blurRadius: 12,

                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),

                      child: Center(
                        child: Text(
                          "Cancel",

                          style: TextStyle(
                            fontSize: 15,

                            fontWeight: FontWeight.w600,

                            color: isDark ? Colors.white : Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 18),

                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      final deletedTask = todo;

                      final deletedIndex = index;

                      controller.todos.removeAt(index);

                      controller.searchTasks("");

                      controller.update();

                      Get.back();

                      Get.offAll(() => MainScreen());

                      Future.delayed(const Duration(milliseconds: 250), () {
                        bool isUndoPressed = false;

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
                                  crossAxisAlignment: CrossAxisAlignment.start,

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
                                      "${deletedTask.title} removed",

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

                                  controller.searchTasks("");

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
                      });
                    },

                    child: Container(
                      height: 58,

                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),

                        gradient: const LinearGradient(
                          colors: [Color(0xFFFF1744), Color(0xFFFF005C)],

                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),

                        boxShadow: [
                          BoxShadow(
                            color: const Color(
                              0xFFFF005C,
                            ).withValues(alpha: 0.55),

                            blurRadius: 18,

                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),

                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,

                        children: [
                          Icon(
                            Icons.delete_outline_rounded,

                            color: Colors.white,

                            size: 18,
                          ),

                          SizedBox(width: 12),

                          Text(
                            "Delete",

                            style: TextStyle(
                              fontSize: 15,

                              fontWeight: FontWeight.w700,

                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: MediaQuery.of(context).padding.bottom),
          ],
        ),
      ),

      isScrollControlled: true,

      backgroundColor: Colors.transparent,
    );
  }
}

class WavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.18)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final path = Path();

    path.moveTo(0, size.height * 0.48);

    path.cubicTo(
      size.width * 0.18,
      size.height * 0.26,

      size.width * 0.45,
      size.height * 0.78,

      size.width,
      size.height * 0.40,
    );

    canvas.drawPath(path, paint);

    final path2 = Path();

    path2.moveTo(0, size.height * 0.72);

    path2.cubicTo(
      size.width * 0.24,
      size.height * 0.42,

      size.width * 0.60,
      size.height * 0.92,

      size.width,
      size.height * 0.56,
    );

    canvas.drawPath(path2, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
