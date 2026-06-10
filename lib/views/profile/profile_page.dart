import 'dart:io';
import '../../controllers/theme_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../controllers/todo_controller.dart';
import '../../controllers/profile.controller.dart';

class CapitalizeFirstLetterFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (newValue.text.isEmpty) {
      return newValue;
    }

    final text = newValue.text[0].toUpperCase() + newValue.text.substring(1);

    return TextEditingValue(text: text, selection: newValue.selection);
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final ProfileController controller = Get.find<ProfileController>();

    final theme = Theme.of(context);

    final bool isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,

      appBar: AppBar(
        systemOverlayStyle: isDark
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark,

        backgroundColor: theme.scaffoldBackgroundColor,

        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(26),

              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,

                  end: Alignment.bottomRight,

                  colors: isDark
                      ? [const Color(0xFF1F1F1F), const Color(0xFF141414)]
                      : [Colors.white, const Color(0xFFF7F7F7)],
                ),

                borderRadius: BorderRadius.circular(34),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: isDark ? 0.20 : 0.05),

                    blurRadius: 20,

                    offset: const Offset(0, 10),
                  ),
                ],
              ),

              child: Column(
                children: [
                  Obx(
                    () => Stack(
                      children: [
                        GestureDetector(
                          onTap: () async {
                            await controller.pickProfileImage();
                          },

                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 250),

                            height: 120,

                            width: 120,

                            decoration: BoxDecoration(
                              shape: BoxShape.circle,

                              gradient:
                                  controller.profileImagePath.value.isEmpty ||
                                      !File(
                                        controller.profileImagePath.value,
                                      ).existsSync()
                                  ? LinearGradient(
                                      colors: [
                                        controller.avatarColor.value,

                                        controller.avatarColor.value.withValues(
                                          alpha: 0.7,
                                        ),
                                      ],
                                    )
                                  : null,

                              image:
                                  controller
                                          .profileImagePath
                                          .value
                                          .isNotEmpty &&
                                      File(
                                        controller.profileImagePath.value,
                                      ).existsSync()
                                  ? DecorationImage(
                                      image: FileImage(
                                        File(controller.profileImagePath.value),
                                      ),

                                      fit: BoxFit.cover,
                                    )
                                  : null,

                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.10),

                                  blurRadius: 20,

                                  offset: const Offset(0, 10),
                                ),
                              ],
                            ),

                            child:
                                controller.profileImagePath.value.isEmpty ||
                                    !File(
                                      controller.profileImagePath.value,
                                    ).existsSync()
                                ? const Icon(
                                    Icons.person_rounded,

                                    size: 58,

                                    color: Colors.white,
                                  )
                                : null,
                          ),
                        ),

                        Positioned(
                          bottom: 0,

                          right: 0,

                          child: Container(
                            padding: const EdgeInsets.all(8),

                            decoration: BoxDecoration(
                              color: Colors.green,

                              shape: BoxShape.circle,

                              border: Border.all(
                                color: isDark
                                    ? const Color(0xFF141414)
                                    : Colors.white,

                                width: 3,
                              ),
                            ),

                            child: const Icon(
                              Icons.edit,

                              size: 18,

                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  Obx(
                    () => Text(
                      capitalizeName(controller.name.value),

                      textAlign: TextAlign.center,

                      style: TextStyle(
                        fontSize: 30,

                        fontWeight: FontWeight.w900,

                        letterSpacing: -1,

                        color: theme.textTheme.bodyLarge?.color,
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  Obx(
                    () => Text(
                      controller.email.value.isEmpty
                          ? "No email added"
                          : controller.email.value,

                      style: TextStyle(
                        fontSize: 15,

                        fontWeight: FontWeight.w500,

                        color: Colors.grey.shade500,
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            final themeController = Get.find<ThemeController>();

                            themeController.toggleTheme(
                              !themeController.isDarkMode.value,
                            );
                          },

                          child: Obx(() {
                            final themeController = Get.find<ThemeController>();

                            final isDark = themeController.isDarkMode.value;

                            return AnimatedContainer(
                              duration: const Duration(milliseconds: 250),

                              padding: const EdgeInsets.symmetric(vertical: 18),

                              decoration: BoxDecoration(
                                color: isDark
                                    ? Colors.blue.withValues(alpha: 0.15)
                                    : Colors.orange.withValues(alpha: 0.15),

                                borderRadius: BorderRadius.circular(20),
                              ),

                              child: Column(
                                children: [
                                  Icon(
                                    isDark
                                        ? Icons.dark_mode_rounded
                                        : Icons.light_mode_rounded,

                                    color: isDark ? Colors.blue : Colors.orange,

                                    size: 30,
                                  ),

                                  const SizedBox(height: 10),

                                  Text(
                                    "Theme",

                                    style: TextStyle(
                                      fontSize: 14,

                                      color: Colors.grey.shade600,
                                    ),
                                  ),

                                  const SizedBox(height: 4),

                                  Text(
                                    isDark ? "Dark Mode" : "Light Mode",

                                    textAlign: TextAlign.center,

                                    style: const TextStyle(
                                      fontSize: 16,

                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),
                        ),
                      ),

                      const SizedBox(width: 14),

                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 18),

                          decoration: BoxDecoration(
                            color: Colors.green.withValues(alpha: 0.10),

                            borderRadius: BorderRadius.circular(20),
                          ),

                          child: Column(
                            children: [
                              const Icon(
                                Icons.task_alt_rounded,

                                color: Colors.green,

                                size: 30,
                              ),

                              const SizedBox(height: 10),

                              Text(
                                "Tasks",

                                style: TextStyle(
                                  fontSize: 14,

                                  color: Colors.grey.shade600,
                                ),
                              ),

                              const SizedBox(height: 4),

                              GetX<TodoController>(
                                builder: (todoController) {
                                  final activeTasks = todoController.todos
                                      .where(
                                        (task) => task.isDone.value != true,
                                      )
                                      .length;

                                  return Text(
                                    activeTasks == 0
                                        ? "No Active Tasks"
                                        : "$activeTasks Active",

                                    textAlign: TextAlign.center,

                                    style: const TextStyle(
                                      fontSize: 16,

                                      fontWeight: FontWeight.bold,
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  SizedBox(
                    width: double.infinity,

                    height: 58,

                    child: ElevatedButton(
                      onPressed: () {
                        Get.bottomSheet(
                          _editProfileSheet(context, controller),

                          isScrollControlled: true,
                        );
                      },

                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,

                        elevation: 0,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),

                      child: const Text(
                        "Edit Profile",

                        style: TextStyle(
                          fontSize: 16,

                          fontWeight: FontWeight.w700,

                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String capitalizeName(String text) {
    if (text.isEmpty) {
      return "";
    }

    return text[0].toUpperCase() + text.substring(1);
  }

  Widget _editProfileSheet(BuildContext context, ProfileController controller) {
    final TextEditingController nameController = TextEditingController(
      text: controller.name.value,
    );

    final TextEditingController emailController = TextEditingController(
      text: controller.email.value,
    );

    final theme = Theme.of(context);

    final bool isDark = theme.brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(24),

      decoration: BoxDecoration(
        color: theme.cardColor,

        borderRadius: const BorderRadius.vertical(top: Radius.circular(34)),
      ),

      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,

          children: [
            Container(
              height: 5,

              width: 60,

              decoration: BoxDecoration(
                color: Colors.grey.shade400,

                borderRadius: BorderRadius.circular(20),
              ),
            ),

            const SizedBox(height: 24),

            Obx(
              () => GestureDetector(
                onTap: () async {
                  await controller.pickProfileImage();
                },

                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: 58,

                      backgroundColor: Colors.green,

                      backgroundImage:
                          controller.profileImagePath.value.isNotEmpty
                          ? FileImage(File(controller.profileImagePath.value))
                          : null,

                      child: controller.profileImagePath.value.isEmpty
                          ? const Icon(
                              Icons.person,

                              size: 52,

                              color: Colors.white,
                            )
                          : null,
                    ),

                    Positioned(
                      bottom: 0,

                      right: 0,

                      child: Container(
                        padding: const EdgeInsets.all(8),

                        decoration: BoxDecoration(
                          color: Colors.green,

                          shape: BoxShape.circle,

                          border: Border.all(
                            color: isDark
                                ? const Color(0xFF1A1A1A)
                                : Colors.white,

                            width: 3,
                          ),
                        ),

                        child: const Icon(
                          Icons.camera_alt,

                          size: 18,

                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            Text(
              "Tap to change profile photo",

              style: TextStyle(color: Colors.grey.shade500, fontSize: 14),
            ),

            const SizedBox(height: 30),

            TextField(
              controller: nameController,

              keyboardType: TextInputType.name,

              inputFormatters: [
                CapitalizeFirstLetterFormatter(),

                LengthLimitingTextInputFormatter(20),

                FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z ]')),
              ],

              style: TextStyle(color: theme.textTheme.bodyLarge?.color),

              decoration: InputDecoration(
                hintText: "Your Name",

                counterText: "",

                filled: true,

                fillColor: isDark
                    ? const Color(0xFF252525)
                    : Colors.grey.shade100,

                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 18,

                  vertical: 18,
                ),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),

                  borderSide: BorderSide.none,
                ),

                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),

                  borderSide: const BorderSide(color: Colors.green, width: 2),
                ),
              ),
            ),

            const SizedBox(height: 18),

            TextField(
              controller: emailController,

              keyboardType: TextInputType.emailAddress,

              style: TextStyle(color: theme.textTheme.bodyLarge?.color),

              decoration: InputDecoration(
                hintText: "Email (Optional)",

                filled: true,

                fillColor: isDark
                    ? const Color(0xFF252525)
                    : Colors.grey.shade100,

                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 18,

                  vertical: 18,
                ),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),

                  borderSide: BorderSide.none,
                ),

                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),

                  borderSide: const BorderSide(color: Colors.green, width: 2),
                ),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,

              height: 56,

              child: ElevatedButton(
                onPressed: () {
                  final name = nameController.text.trim();

                  final email = emailController.text.trim();

                  final nameRegex = RegExp(r'^[a-zA-Z ]+$');

                  final emailRegex = RegExp(
                    r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                  );

                  if (name.isEmpty) {
                    Get.snackbar(
                      "Invalid Name",

                      "Please enter your name",

                      snackPosition: SnackPosition.BOTTOM,

                      backgroundColor: Colors.red,

                      colorText: Colors.white,
                    );

                    return;
                  }

                  if (!nameRegex.hasMatch(name)) {
                    Get.snackbar(
                      "Invalid Name",

                      "Only alphabets are allowed",

                      snackPosition: SnackPosition.BOTTOM,

                      backgroundColor: Colors.red,

                      colorText: Colors.white,
                    );

                    return;
                  }

                  if (email.isNotEmpty && !emailRegex.hasMatch(email)) {
                    Get.snackbar(
                      "Invalid Email",

                      "Enter a valid email",

                      snackPosition: SnackPosition.BOTTOM,

                      backgroundColor: Colors.red,

                      colorText: Colors.white,
                    );

                    return;
                  }

                  controller.updateProfile(name, email);

                  Get.back();

                  Get.rawSnackbar(
                    snackPosition: SnackPosition.BOTTOM,

                    backgroundColor: isDark
                        ? const Color(0xFF111111)
                        : Colors.white,

                    borderRadius: 30,

                    margin: const EdgeInsets.fromLTRB(14, 0, 14, 18),

                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 15,
                    ),

                    duration: const Duration(seconds: 3),

                    boxShadows: [
                      BoxShadow(
                        color: Colors.black.withValues(
                          alpha: isDark ? 0.32 : 0.08,
                        ),

                        blurRadius: 26,

                        offset: const Offset(0, 12),
                      ),
                    ],

                    messageText: Row(
                      children: [
                        Container(
                          height: 54,
                          width: 54,

                          decoration: BoxDecoration(
                            shape: BoxShape.circle,

                            gradient: RadialGradient(
                              colors: [
                                const Color(0xFF00E676).withValues(alpha: 0.16),

                                Colors.transparent,
                              ],
                            ),
                          ),

                          child: const Icon(
                            Icons.person_rounded,

                            color: Color(0xFF00E676),

                            size: 30,
                          ),
                        ),

                        const SizedBox(width: 16),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            mainAxisSize: MainAxisSize.min,

                            children: [
                              Text(
                                "Profile Updated",

                                style: TextStyle(
                                  color: isDark ? Colors.white : Colors.black,

                                  fontWeight: FontWeight.w800,

                                  fontSize: 17,
                                ),
                              ),

                              const SizedBox(height: 5),

                              Text(
                                "Changes saved successfully",

                                maxLines: 1,

                                overflow: TextOverflow.ellipsis,

                                style: TextStyle(
                                  color: isDark
                                      ? Colors.grey.shade500
                                      : Colors.grey.shade700,

                                  fontSize: 13.5,

                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,

                  elevation: 0,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),

                child: const Text(
                  "Save Changes",

                  style: TextStyle(
                    fontSize: 16,

                    fontWeight: FontWeight.w700,

                    color: Colors.white,
                  ),
                ),
              ),
            ),

            SizedBox(height: MediaQuery.of(context).viewInsets.bottom),
          ],
        ),
      ),
    );
  }
}
