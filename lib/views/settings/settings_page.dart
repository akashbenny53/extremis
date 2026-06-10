import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter/services.dart';
import '../../controllers/settings_controller.dart';
import '../../controllers/todo_controller.dart';

class SettingsPage extends StatelessWidget {
  SettingsPage({super.key});

  final TodoController controller = Get.find<TodoController>();

  final SettingsController settingsController = Get.find<SettingsController>();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,

      appBar: AppBar(
        systemOverlayStyle: isDark
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark,

        backgroundColor: theme.scaffoldBackgroundColor,

        scrolledUnderElevation: 0,
        elevation: 0,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            _tile(
              context,

              icon: Icons.notifications_active_rounded,

              title: "Notifications",

              subtitle: "Manage reminder settings",

              onTap: () {
                Get.bottomSheet(
                  SingleChildScrollView(
                    child: Container(
                      padding: const EdgeInsets.all(24),

                      decoration: BoxDecoration(
                        color: Theme.of(context).cardColor,

                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(30),
                        ),
                      ),

                      child: Obx(() {
                        return Column(
                          mainAxisSize: MainAxisSize.min,

                          children: [
                            Container(
                              width: 50,
                              height: 5,

                              decoration: BoxDecoration(
                                color: Colors.grey.shade400,

                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),

                            const SizedBox(height: 24),

                            Row(
                              children: [
                                const Icon(
                                  Icons.notifications_active_rounded,

                                  color: Colors.green,
                                  size: 30,
                                ),

                                const SizedBox(width: 14),

                                Text(
                                  "Notification Settings",

                                  style: TextStyle(
                                    fontSize: 22,

                                    fontWeight: FontWeight.w800,

                                    color: Theme.of(
                                      context,
                                    ).textTheme.bodyLarge?.color,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 30),

                            SwitchListTile(
                              activeColor: Colors.green,

                              value:
                                  settingsController.notificationsEnabled.value,

                              onChanged: settingsController.toggleNotifications,

                              title: const Text("Enable Notifications"),

                              subtitle: const Text("Receive task reminders"),
                            ),

                            SwitchListTile(
                              activeColor: Colors.green,

                              value: settingsController.vibrationEnabled.value,

                              onChanged: settingsController.toggleVibration,

                              title: const Text("Vibration"),

                              subtitle: const Text("Enable vibration"),
                            ),

                            SwitchListTile(
                              activeColor: Colors.green,

                              value: settingsController.soundEnabled.value,

                              onChanged: settingsController.toggleSound,

                              title: const Text("Notification Sound"),

                              subtitle: const Text("Play reminder sound"),
                            ),

                            const SizedBox(height: 20),

                            DropdownButtonFormField<String>(
                              value: settingsController.reminderTiming.value,
                              decoration: InputDecoration(
                                filled: true,

                                fillColor: isDark
                                    ? const Color(0xFF252525)
                                    : Colors.grey.shade100,

                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(18),

                                  borderSide: BorderSide.none,
                                ),
                              ),

                              dropdownColor: theme.cardColor,

                              items:
                                  [
                                    "At time",
                                    "5 min before",
                                    "15 min before",
                                    "30 min before",
                                    "1 hour before",
                                  ].map((e) {
                                    return DropdownMenuItem(
                                      value: e,

                                      child: Text(e),
                                    );
                                  }).toList(),

                              onChanged: (value) {
                                if (value != null) {
                                  settingsController.updateReminderTiming(
                                    value,
                                  );
                                }
                              },
                            ),

                            const SizedBox(height: 28),

                            SizedBox(
                              width: double.infinity,
                              height: 54,

                              child: ElevatedButton(
                                onPressed: () {
                                  Get.back();
                                },

                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.green,

                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(18),
                                  ),
                                ),

                                child: const Text(
                                  "Done",

                                  style: TextStyle(
                                    color: Colors.white,

                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),

                            SizedBox(
                              height:
                                  MediaQuery.of(context).viewInsets.bottom + 20,
                            ),
                          ],
                        );
                      }),
                    ),
                  ),

                  isScrollControlled: true,
                );
              },
            ),

            const SizedBox(height: 14),

            _tile(
              context,

              icon: Icons.lock,

              title: "Privacy & Security",

              subtitle: "Your data is stored locally",

              onTap: () {
                Get.dialog(
                  Dialog(
                    backgroundColor: Theme.of(context).cardColor,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),

                    child: Padding(
                      padding: const EdgeInsets.all(22),

                      child: Column(
                        mainAxisSize: MainAxisSize.min,

                        children: [
                          Container(
                            padding: const EdgeInsets.all(16),

                            decoration: BoxDecoration(
                              color: Colors.green.withValues(alpha: 0.12),

                              shape: BoxShape.circle,
                            ),

                            child: const Icon(
                              Icons.security,

                              color: Colors.green,
                              size: 34,
                            ),
                          ),

                          const SizedBox(height: 18),

                          const Text(
                            "Privacy & Security",

                            style: TextStyle(
                              fontSize: 21,

                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 14),

                          Text(
                            "All tasks and profile data are stored securely on your device.",

                            textAlign: TextAlign.center,

                            style: TextStyle(
                              height: 1.5,

                              color: Colors.grey.shade500,
                            ),
                          ),

                          const SizedBox(height: 26),

                          SizedBox(
                            width: double.infinity,

                            child: ElevatedButton(
                              onPressed: () => Get.back(),

                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,

                                padding: const EdgeInsets.symmetric(
                                  vertical: 14,
                                ),

                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),

                              child: Text(
                                "OK",
                                style: TextStyle(
                                  color: isDark ? Colors.white : Colors.black,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 14),

            _tile(
              context,

              icon: Icons.delete,

              title: "Clear All Tasks",

              subtitle: "Delete all saved tasks",

              color: Colors.red,

              onTap: () {
                showModalBottomSheet(
                  context: context,

                  backgroundColor: Colors.transparent,

                  barrierColor: Colors.black.withValues(alpha: 0.65),

                  isScrollControlled: true,

                  builder: (context) {
                    final isDark =
                        Theme.of(context).brightness == Brightness.dark;

                    return Container(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),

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
                            color: Colors.black.withValues(
                              alpha: isDark ? 0.45 : 0.08,
                            ),

                            blurRadius: 40,

                            offset: const Offset(0, 20),
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(22, 16, 22, 26),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,

                          children: [
                            Container(
                              width: 72,
                              height: 6,

                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),

                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFF00E676),
                                    Color(0xFFCFD8DC),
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
                                    const Color(
                                      0xFFFF005C,
                                    ).withValues(alpha: 0.32),

                                    const Color(
                                      0xFFFF005C,
                                    ).withValues(alpha: 0.02),
                                  ],
                                ),

                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(
                                      0xFFFF005C,
                                    ).withValues(alpha: 0.45),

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
                              "Delete All Tasks?",

                              textAlign: TextAlign.center,

                              style: TextStyle(
                                fontSize: 20,

                                fontWeight: FontWeight.w700,

                                color: isDark ? Colors.white : Colors.black,
                              ),
                            ),

                            const SizedBox(height: 18),

                            Text(
                              "This action will permanently remove all your saved tasks from the device.",

                              textAlign: TextAlign.center,

                              style: TextStyle(
                                fontSize: 14,

                                height: 1.5,

                                fontWeight: FontWeight.w400,

                                color: isDark
                                    ? Colors.grey.shade400
                                    : Colors.grey.shade700,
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

                                            color: isDark
                                                ? Colors.white
                                                : Colors.black,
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
                                      controller.clearAll();

                                      Get.back();

                                      Get.rawSnackbar(
                                        snackPosition: SnackPosition.BOTTOM,

                                        backgroundColor: isDark
                                            ? const Color(0xFF111111)
                                            : Colors.white,

                                        borderRadius: 28,

                                        margin: const EdgeInsets.fromLTRB(
                                          14,
                                          0,
                                          14,
                                          18,
                                        ),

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
                                                    ).withValues(alpha: 0.22),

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
                                                    "Tasks Cleared",

                                                    style: TextStyle(
                                                      color: isDark
                                                          ? Colors.white
                                                          : Colors.black,

                                                      fontWeight:
                                                          FontWeight.w700,

                                                      fontSize: 18,
                                                    ),
                                                  ),

                                                  const SizedBox(height: 4),

                                                  Text(
                                                    "All tasks deleted successfully",

                                                    style: TextStyle(
                                                      color: isDark
                                                          ? Colors.grey.shade500
                                                          : Colors
                                                                .grey
                                                                .shade700,

                                                      fontSize: 14,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),

                                            GestureDetector(
                                              onTap: () {
                                                controller.undoClearAll();

                                                Get.closeCurrentSnackbar();
                                              },

                                              child: const Padding(
                                                padding: EdgeInsets.only(
                                                  left: 10,
                                                ),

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

                                    child: Container(
                                      height: 58,

                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(18),

                                        gradient: const LinearGradient(
                                          colors: [
                                            Color(0xFFFF1744),
                                            Color(0xFFFF005C),
                                          ],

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
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,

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

                            SizedBox(
                              height: MediaQuery.of(context).padding.bottom,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),

            const SizedBox(height: 30),

            Container(
              width: double.infinity,

              padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 20),

              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF111111) : Colors.white,

                borderRadius: BorderRadius.circular(28),

                border: Border.all(
                  color: isDark
                      ? Colors.white.withValues(alpha: 0.04)
                      : Colors.black.withValues(alpha: 0.05),
                ),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: isDark ? 0.25 : 0.06),

                    blurRadius: 20,

                    offset: const Offset(0, 10),
                  ),
                ],
              ),

              child: Column(
                children: [
                  Image.asset(
                    isDark
                        ? "assets/extremis_logo_dark.png"
                        : "assets/extremis_logo_light.png",

                    width: 300,
                    fit: BoxFit.contain,
                  ),

                  const SizedBox(height: 10),

                  Container(
                    width: 150,
                    height: 1.4,

                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.transparent,

                          Colors.green.withValues(alpha: 0.7),

                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    "Todo App v1.1",

                    style: TextStyle(
                      fontSize: 16,

                      fontWeight: FontWeight.w700,

                      letterSpacing: 0.4,

                      color: isDark ? Colors.white : Colors.black87,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "Built with Flutter",

                    style: TextStyle(
                      fontSize: 13,

                      letterSpacing: 0.8,

                      color: isDark
                          ? Colors.grey.shade500
                          : Colors.grey.shade600,
                    ),
                  ),

                  const SizedBox(height: 18),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [
                      Container(
                        width: 8,
                        height: 8,

                        decoration: const BoxDecoration(
                          color: Colors.green,

                          shape: BoxShape.circle,
                        ),
                      ),

                      const SizedBox(width: 10),

                      Text(
                        "Developed by GARAGE 53",

                        style: TextStyle(
                          fontSize: 13,

                          fontWeight: FontWeight.w600,

                          letterSpacing: 0.7,

                          color: isDark
                              ? Colors.grey.shade300
                              : Colors.grey.shade800,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "Credits : LORD CYANIUM",

                    style: TextStyle(
                      fontSize: 11,

                      letterSpacing: 1.4,

                      color: isDark
                          ? Colors.grey.shade600
                          : Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _tile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    VoidCallback? onTap,
    Color? color,
  }) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        padding: const EdgeInsets.all(18),

        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,

          borderRadius: BorderRadius.circular(22),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(
                alpha: Theme.of(context).brightness == Brightness.dark
                    ? 0.15
                    : 0.04,
              ),

              blurRadius: 14,

              offset: const Offset(0, 4),
            ),
          ],
        ),

        child: Row(
          children: [
            Container(
              height: 52,
              width: 52,

              decoration: BoxDecoration(
                color: (color ?? Colors.green).withValues(alpha: 0.12),

                borderRadius: BorderRadius.circular(16),
              ),

              child: Icon(icon, color: color ?? Colors.green, size: 26),
            ),

            const SizedBox(width: 16),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    title,

                    style: const TextStyle(
                      fontSize: 16,

                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    subtitle,

                    style: TextStyle(fontSize: 13, color: Colors.grey.shade500),
                  ),
                ],
              ),
            ),

            Icon(
              Icons.arrow_forward_ios_rounded,

              size: 16,

              color: Colors.grey.shade500,
            ),
          ],
        ),
      ),
    );
  }
}
