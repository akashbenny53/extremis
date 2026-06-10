import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'home/home_page.dart';
import 'calendar/calendar_page.dart';
import 'settings/settings_page.dart';
import 'add_task/add_task_page.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final selectedIndex = 0.obs;

  bool isFabPressed = false;
  late final List<Widget> pages;

  @override
  void initState() {
    super.initState();

    pages = [const HomePage(), const CalendarPage(), SettingsPage()];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      body: Obx(
        () => IndexedStack(index: selectedIndex.value, children: pages),
      ),

      floatingActionButton: Padding(
        padding: const EdgeInsets.only(right: 18, bottom: 12),

        child: GestureDetector(
          onTapDown: (_) {
            setState(() {
              isFabPressed = true;
            });
          },

          onTapUp: (_) {
            setState(() {
              isFabPressed = false;
            });

            Get.to(() => const AddTaskPage());
          },

          onTapCancel: () {
            setState(() {
              isFabPressed = false;
            });
          },

          child: AnimatedScale(
            duration: const Duration(milliseconds: 120),

            scale: isFabPressed ? 0.92 : 1,

            child: Container(
              height: 68,
              width: 68,

              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF4CAF50), Color(0xFF43A047)],
                ),

                shape: BoxShape.circle,

                boxShadow: [
                  BoxShadow(
                    color: Colors.green.withValues(alpha: 0.35),
                    blurRadius: 20,

                    offset: const Offset(0, 10),
                  ),
                ],
              ),

              child: const Icon(Icons.add, color: Colors.white, size: 34),
            ),
          ),
        ),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,

      bottomNavigationBar: Obx(
        () => Container(
          margin: const EdgeInsets.fromLTRB(18, 0, 18, 18),

          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),

          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.06),
            borderRadius: BorderRadius.circular(30),

            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.06),
                blurRadius: 20,

                offset: const Offset(0, 8),
              ),
            ],
          ),

          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,

            children: [
              _navItem(
                context,
                icon: Icons.home_rounded,
                label: "Home",
                index: 0,
              ),

              _navItem(
                context,
                icon: Icons.calendar_month_rounded,
                label: "Calendar",
                index: 1,
              ),

              _navItem(
                context,
                icon: Icons.settings_rounded,
                label: "Settings",
                index: 2,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required int index,
  }) {
    final isSelected = selectedIndex.value == index;

    return GestureDetector(
      onTap: () {
        selectedIndex.value = index;
      },

      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),

        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),

        decoration: BoxDecoration(
          color: isSelected
              ? Colors.green.withValues(alpha: 0.12)
              : Colors.transparent,

          borderRadius: BorderRadius.circular(18),
        ),

        child: Row(
          children: [
            Icon(
              icon,

              color: isSelected ? Colors.green : Colors.grey.shade500,

              size: 26,
            ),

            AnimatedSize(
              duration: const Duration(milliseconds: 250),

              child: isSelected
                  ? Row(
                      children: [
                        const SizedBox(width: 8),

                        Text(
                          label,

                          style: const TextStyle(
                            color: Colors.green,

                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    )
                  : const SizedBox(),
            ),
          ],
        ),
      ),
    );
  }
}
