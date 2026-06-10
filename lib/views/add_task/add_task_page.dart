import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter/services.dart';
import '../../controllers/todo_controller.dart';
import '../../services/notification_service.dart';

class AddTaskPage extends StatefulWidget {
  const AddTaskPage({super.key});

  @override
  State<AddTaskPage> createState() => _AddTaskPageState();
}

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

class TitleInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final filteredText = newValue.text.replaceAll(RegExp(r'[^a-zA-Z ]'), '');

    return TextEditingValue(
      text: filteredText,
      selection: TextSelection.collapsed(offset: filteredText.length),
    );
  }
}

class DescriptionInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final filteredText = newValue.text.replaceAll(
      RegExp(r"[^a-zA-Z0-9\s.,!?()'-]"),
      '',
    );

    return TextEditingValue(
      text: filteredText,
      selection: TextSelection.collapsed(offset: filteredText.length),
    );
  }
}

class _AddTaskPageState extends State<AddTaskPage> {
  final TodoController controller = Get.find<TodoController>();

  final TextEditingController titleController = TextEditingController();

  final TextEditingController descController = TextEditingController();

  DateTime? startDate;
  DateTime? endDate;
  TimeOfDay? startTime;
  TimeOfDay? endTime;
  String selectedCategory = "Personal";

  Color selectedColor = Colors.green;

  Color getCategoryColor(String category) {
    switch (category) {
      case "Work":
        return Colors.blue;

      case "Study":
        return Colors.orange;

      case "Health":
        return Colors.red;

      case "Shopping":
        return Colors.purple;

      default:
        return Colors.green;
    }
  }

  DateTime _getRoundedFutureTime() {
    final now = DateTime.now();

    int remainder = now.minute % 5;

    int minutesToAdd = remainder == 0 ? 5 : 5 - remainder;

    return now.add(Duration(minutes: minutesToAdd));
  }

  @override
  void initState() {
    super.initState();

    selectedColor = getCategoryColor(selectedCategory);

    final roundedTime = _getRoundedFutureTime();

    final DateTime autoEnd = roundedTime.add(const Duration(hours: 1));

    startDate = roundedTime;

    startTime = TimeOfDay.fromDateTime(roundedTime);

    endDate = DateTime(autoEnd.year, autoEnd.month, autoEnd.day);

    endTime = TimeOfDay.fromDateTime(autoEnd);
  }

  Future<void> _pickStartDate() async {
    final picked = await showDatePicker(
      context: context,

      initialDate: startDate ?? DateTime.now(),

      firstDate: DateTime(2020),

      lastDate: DateTime(2035),

      builder: (context, child) {
        final theme = Theme.of(context);

        final bool isDark = theme.brightness == Brightness.dark;

        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme(
              brightness: isDark ? Brightness.dark : Brightness.light,

              primary: Colors.green,

              onPrimary: Colors.white,

              secondary: Colors.green,

              onSecondary: Colors.white,

              error: Colors.red,

              onError: Colors.white,

              surface: isDark ? const Color(0xFF1E1E1E) : Colors.white,

              onSurface: isDark ? Colors.white : Colors.black,
            ),

            datePickerTheme: DatePickerThemeData(
              backgroundColor: isDark ? const Color(0xFF1E1E1E) : Colors.white,

              headerBackgroundColor: Colors.green,

              headerForegroundColor: Colors.white,

              todayForegroundColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return Colors.white;
                }

                return Colors.green;
              }),

              todayBorder: const BorderSide(color: Colors.green),
              dayShape: WidgetStateProperty.all(const CircleBorder()),

              dayBackgroundColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return Colors.green;
                }

                return null;
              }),

              dayForegroundColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return Colors.white;
                }

                return isDark ? Colors.white : Colors.black;
              }),

              dividerColor: isDark ? Colors.white12 : Colors.black12,
            ),
          ),

          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        startDate = picked;

        if (endDate != null && endDate!.isBefore(picked)) {
          endDate = picked;
        }
      });
    }
  }

  Future<void> _pickEndDate() async {
    final picked = await showDatePicker(
      context: context,

      initialDate: endDate ?? startDate ?? DateTime.now(),

      firstDate: startDate ?? DateTime.now(),

      lastDate: DateTime(2035),

      builder: (context, child) {
        final theme = Theme.of(context);

        final bool isDark = theme.brightness == Brightness.dark;

        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme(
              brightness: isDark ? Brightness.dark : Brightness.light,

              primary: Colors.green,

              onPrimary: Colors.white,

              secondary: Colors.green,

              onSecondary: Colors.white,

              error: Colors.red,

              onError: Colors.white,

              surface: isDark ? const Color(0xFF1E1E1E) : Colors.white,

              onSurface: isDark ? Colors.white : Colors.black,
            ),

            datePickerTheme: DatePickerThemeData(
              backgroundColor: isDark ? const Color(0xFF1E1E1E) : Colors.white,

              headerBackgroundColor: Colors.green,

              headerForegroundColor: Colors.white,

              todayForegroundColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return Colors.white;
                }

                return Colors.green;
              }),

              todayBorder: const BorderSide(color: Colors.green),
              dayShape: WidgetStateProperty.all(const CircleBorder()),

              dayBackgroundColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return Colors.green;
                }

                return null;
              }),

              dayForegroundColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return Colors.white;
                }

                return isDark ? Colors.white : Colors.black;
              }),

              dividerColor: isDark ? Colors.white12 : Colors.black12,
            ),
          ),

          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        endDate = picked;
      });
    }
  }

  Future<void> _pickStartTime() async {
    final picked = await showTimePicker(
      context: context,

      initialTime: startTime ?? TimeOfDay.fromDateTime(_getRoundedFutureTime()),

      builder: (context, child) {
        final theme = Theme.of(context);

        final bool isDark = theme.brightness == Brightness.dark;

        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme(
              brightness: isDark ? Brightness.dark : Brightness.light,

              primary: Colors.green,

              onPrimary: Colors.white,

              secondary: Colors.green,

              onSecondary: Colors.white,

              error: Colors.red,

              onError: Colors.white,

              surface: isDark ? const Color(0xFF1E1E1E) : Colors.white,

              onSurface: isDark ? Colors.white : Colors.black,
            ),

            textSelectionTheme: TextSelectionThemeData(
              cursorColor: isDark ? Colors.white : Colors.black,
            ),

            timePickerTheme: TimePickerThemeData(
              backgroundColor: isDark ? const Color(0xFF1E1E1E) : Colors.white,

              hourMinuteColor: WidgetStateColor.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return Colors.green;
                }

                return isDark ? Colors.white10 : Colors.black12;
              }),

              hourMinuteTextColor: WidgetStateColor.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return Colors.white;
                }

                return isDark ? Colors.white : Colors.black;
              }),

              dayPeriodColor: WidgetStateColor.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return Colors.green;
                }

                return isDark ? Colors.white10 : Colors.black12;
              }),

              dayPeriodTextColor: WidgetStateColor.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return Colors.white;
                }

                return isDark ? Colors.white : Colors.black;
              }),

              dialHandColor: Colors.green,

              dialBackgroundColor: isDark ? Colors.white10 : Colors.black12,

              dialTextColor: WidgetStateColor.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return Colors.white;
                }

                return isDark ? Colors.white : Colors.black;
              }),

              entryModeIconColor: Colors.green,
            ),
          ),

          child: child!,
        );
      },
    );

    if (picked != null) {
      final DateTime selectedDateTime = DateTime(
        startDate?.year ?? DateTime.now().year,
        startDate?.month ?? DateTime.now().month,
        startDate?.day ?? DateTime.now().day,
        picked.hour,
        picked.minute,
      );

      if (selectedDateTime.isBefore(DateTime.now())) {
        Get.snackbar(
          "Invalid Time",

          "Please select a future time",

          snackPosition: SnackPosition.BOTTOM,

          backgroundColor: Colors.red,

          colorText: Colors.white,
        );

        return;
      }

      setState(() {
        startTime = picked;

        final DateTime startDateTime = DateTime(
          startDate!.year,
          startDate!.month,
          startDate!.day,
          picked.hour,
          picked.minute,
        );

        final DateTime autoEnd = startDateTime.add(const Duration(hours: 1));

        endDate = DateTime(autoEnd.year, autoEnd.month, autoEnd.day);

        endTime = TimeOfDay.fromDateTime(autoEnd);
      });
    }
  }

  Future<void> _pickEndTime() async {
    final picked = await showTimePicker(
      context: context,

      initialTime: endTime ?? TimeOfDay.now(),

      builder: (context, child) {
        final theme = Theme.of(context);

        final bool isDark = theme.brightness == Brightness.dark;

        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme(
              brightness: isDark ? Brightness.dark : Brightness.light,

              primary: Colors.green,

              onPrimary: Colors.white,

              secondary: Colors.green,

              onSecondary: Colors.white,

              error: Colors.red,

              onError: Colors.white,

              surface: isDark ? const Color(0xFF1E1E1E) : Colors.white,

              onSurface: isDark ? Colors.white : Colors.black,
            ),

            textSelectionTheme: TextSelectionThemeData(
              cursorColor: isDark ? Colors.white : Colors.black,
            ),

            timePickerTheme: TimePickerThemeData(
              backgroundColor: isDark ? const Color(0xFF1E1E1E) : Colors.white,

              hourMinuteColor: WidgetStateColor.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return Colors.green;
                }

                return isDark ? Colors.white10 : Colors.black12;
              }),

              hourMinuteTextColor: WidgetStateColor.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return Colors.white;
                }

                return isDark ? Colors.white : Colors.black;
              }),

              dayPeriodColor: WidgetStateColor.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return Colors.green;
                }

                return isDark ? Colors.white10 : Colors.black12;
              }),

              dayPeriodTextColor: WidgetStateColor.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return Colors.white;
                }

                return isDark ? Colors.white : Colors.black;
              }),

              dialHandColor: Colors.green,

              dialBackgroundColor: isDark ? Colors.white10 : Colors.black12,

              dialTextColor: WidgetStateColor.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return Colors.white;
                }

                return isDark ? Colors.white : Colors.black;
              }),

              entryModeIconColor: Colors.green,
            ),
          ),

          child: child!,
        );
      },
    );

    if (picked != null) {
      if (startDate == null || startTime == null) {
        Get.snackbar(
          "Select Start Time",
          "Please select start date and time first",

          snackPosition: SnackPosition.BOTTOM,

          backgroundColor: Colors.red,

          colorText: Colors.white,
        );

        return;
      }

      final DateTime selectedEndDateTime = DateTime(
        endDate?.year ?? startDate!.year,

        endDate?.month ?? startDate!.month,

        endDate?.day ?? startDate!.day,

        picked.hour,
        picked.minute,
      );

      final DateTime selectedStartDateTime = DateTime(
        startDate!.year,
        startDate!.month,
        startDate!.day,
        startTime!.hour,
        startTime!.minute,
      );

      if (selectedEndDateTime.isBefore(selectedStartDateTime) ||
          selectedEndDateTime.isAtSameMomentAs(selectedStartDateTime)) {
        Get.snackbar(
          "Invalid End Time",
          "End time must be after start time",

          snackPosition: SnackPosition.BOTTOM,

          backgroundColor: Colors.red,

          colorText: Colors.white,
        );

        return;
      }

      setState(() {
        endTime = picked;
      });
    }
  }

  Future<void> _addTask() async {
    if (titleController.text.trim().length < 3) {
      Get.snackbar(
        "Missing Title",
        "Title must contain at least 3 letters",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );

      return;
    }

    if (descController.text.trim().length < 4) {
      Get.snackbar(
        "Missing Description",
        "Description must contain at least 4 characters",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );

      return;
    }

    if (startDate == null ||
        endDate == null ||
        startTime == null ||
        endTime == null) {
      Get.snackbar(
        "Missing Dates",
        "Please select dates",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );

      return;
    }

    final DateTime fullStartDate = DateTime(
      startDate!.year,
      startDate!.month,
      startDate!.day,
      startTime!.hour,
      startTime!.minute,
    );

    final DateTime fullEndDate = DateTime(
      endDate!.year,
      endDate!.month,
      endDate!.day,
      endTime!.hour,
      endTime!.minute,
    );

    final now = DateTime.now();

    final currentMinute = DateTime(
      now.year,
      now.month,
      now.day,
      now.hour,
      now.minute,
    );

    if (fullStartDate.isBefore(currentMinute)) {
      Get.snackbar(
        "Invalid Start Time",
        "Start time cannot be in the past",

        snackPosition: SnackPosition.BOTTOM,

        backgroundColor: Colors.red,

        colorText: Colors.white,
      );

      return;
    }

    if (fullEndDate.isBefore(fullStartDate) ||
        fullEndDate.isAtSameMomentAs(fullStartDate)) {
      Get.snackbar(
        "Invalid End Time",
        "End time must be after start time",

        snackPosition: SnackPosition.BOTTOM,

        backgroundColor: Colors.red,

        colorText: Colors.white,
      );

      return;
    }

    controller.addTodo(
      titleController.text.trim(),
      descController.text.trim(),
      fullStartDate,
      fullEndDate,
      selectedCategory,
      selectedColor,
    );

    await NotificationService.scheduleNotification(
      id: DateTime.now().millisecondsSinceEpoch ~/ 1000,

      title: titleController.text.trim(),

      body: descController.text.trim(),

      scheduledDate: fullStartDate,
    );

    Get.back();

    if (!mounted) return;

    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    Get.rawSnackbar(
      snackPosition: SnackPosition.BOTTOM,

      backgroundColor: isDark ? const Color(0xFF111111) : Colors.white,

      borderRadius: 30,

      margin: const EdgeInsets.fromLTRB(14, 0, 14, 18),

      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),

      duration: const Duration(seconds: 3),

      boxShadows: [
        BoxShadow(
          color: Colors.black.withValues(alpha: isDark ? 0.32 : 0.08),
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
              Icons.check_circle_rounded,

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
                  "Task Added",

                  style: TextStyle(
                    color: isDark ? Colors.white : Colors.black,

                    fontWeight: FontWeight.w800,

                    fontSize: 17,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  "Added successfully",

                  maxLines: 1,

                  overflow: TextOverflow.ellipsis,

                  style: TextStyle(
                    color: isDark ? Colors.grey.shade500 : Colors.grey.shade700,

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
  }

  @override
  Widget build(BuildContext context) {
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
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            TextField(
              controller: titleController,
              maxLength: 40,
              inputFormatters: [
                TitleInputFormatter(),
                CapitalizeFirstLetterFormatter(),
              ],
              textCapitalization: TextCapitalization.sentences,

              style: TextStyle(color: theme.textTheme.bodyLarge?.color),

              decoration: _inputStyle(context, "Task Title"),
            ),

            const SizedBox(height: 18),

            TextField(
              controller: descController,
              inputFormatters: [
                DescriptionInputFormatter(),
                CapitalizeFirstLetterFormatter(),
              ],
              textCapitalization: TextCapitalization.sentences,

              maxLines: 4,

              style: TextStyle(color: theme.textTheme.bodyLarge?.color),

              decoration: _inputStyle(context, "Description"),
            ),

            const SizedBox(height: 30),

            Text(
              "Category",

              style: TextStyle(
                fontSize: 18,

                fontWeight: FontWeight.bold,

                color: theme.textTheme.bodyLarge?.color,
              ),
            ),

            const SizedBox(height: 16),

            Wrap(
              spacing: 10,
              runSpacing: 10,

              children: ["Personal", "Work", "Study", "Health", "Shopping"].map(
                (category) {
                  final bool isSelected = selectedCategory == category;

                  final Color color = getCategoryColor(category);

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedCategory = category;

                        selectedColor = color;
                      });
                    },

                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),

                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 14,
                      ),

                      decoration: BoxDecoration(
                        color: isSelected ? color : theme.cardColor,

                        borderRadius: BorderRadius.circular(18),

                        border: Border.all(
                          color: isSelected
                              ? color
                              : isDark
                              ? Colors.white12
                              : Colors.black12,
                        ),

                        boxShadow: isSelected
                            ? [
                                BoxShadow(
                                  color: color.withValues(alpha: 0.25),
                                  blurRadius: 10,

                                  offset: const Offset(0, 4),
                                ),
                              ]
                            : [],
                      ),

                      child: Row(
                        mainAxisSize: MainAxisSize.min,

                        children: [
                          Container(
                            width: 12,
                            height: 12,

                            decoration: BoxDecoration(
                              shape: BoxShape.circle,

                              color: isSelected ? Colors.white : color,
                            ),
                          ),

                          const SizedBox(width: 10),

                          Text(
                            category,

                            style: TextStyle(
                              color: isSelected
                                  ? Colors.white
                                  : Theme.of(
                                      context,
                                    ).textTheme.bodyLarge?.color,

                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ).toList(),
            ),

            const SizedBox(height: 30),

            _dateTile(
              context,
              title: "Start Date",
              icon: Icons.calendar_month_rounded,
              value: startDate == null
                  ? "Select date"
                  : "${startDate!.day}/${startDate!.month}/${startDate!.year}",
              onTap: _pickStartDate,
            ),
            const SizedBox(height: 16),

            _dateTile(
              context,

              title: "Start Time",
              icon: Icons.access_time_rounded,

              value: startTime == null
                  ? "Select time"
                  : startTime!.format(context),

              onTap: _pickStartTime,
            ),
            const SizedBox(height: 16),

            _dateTile(
              context,
              title: "End Date",
              icon: Icons.calendar_month_rounded,
              value: endDate == null
                  ? "Select date"
                  : "${endDate!.day}/${endDate!.month}/${endDate!.year}",
              onTap: _pickEndDate,
            ),
            const SizedBox(height: 16),

            _dateTile(
              context,

              title: "End Time",
              icon: Icons.schedule_rounded,
              value: endTime == null ? "Select time" : endTime!.format(context),

              onTap: _pickEndTime,
            ),
            const SizedBox(height: 40),

            SizedBox(
              width: double.infinity,

              height: 58,

              child: ElevatedButton(
                onPressed: _addTask,

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(22),
                  ),
                ),

                child: const Text(
                  "Add Task",

                  style: TextStyle(
                    fontSize: 18,

                    fontWeight: FontWeight.bold,

                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _inputStyle(BuildContext context, String hint) {
    final theme = Theme.of(context);

    return InputDecoration(
      hintText: hint,
      counterText: "",
      hintStyle: TextStyle(color: Colors.grey.shade500),
      filled: true,
      fillColor: theme.cardColor,
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide.none,
      ),
    );
  }

  Widget _dateTile(
    BuildContext context, {
    required String title,
    required String value,
    required VoidCallback onTap,
    required IconData icon,
  }) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: onTap,

      child: Container(
        padding: const EdgeInsets.all(18),

        decoration: BoxDecoration(
          color: theme.cardColor,

          borderRadius: BorderRadius.circular(22),
        ),

        child: Row(
          children: [
            Icon(icon, color: Colors.green),

            const SizedBox(width: 14),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(title, style: TextStyle(color: Colors.grey.shade500)),

                  const SizedBox(height: 4),

                  Text(
                    value,

                    style: TextStyle(
                      fontSize: 16,

                      fontWeight: FontWeight.w600,

                      color: theme.textTheme.bodyLarge?.color,
                    ),
                  ),
                ],
              ),
            ),

            Icon(
              Icons.arrow_forward_ios_rounded,

              size: 18,

              color: Colors.green.withValues(alpha: 0.7),
            ),
          ],
        ),
      ),
    );
  }
}
