import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../controllers/todo_controller.dart';
import '../../models/todo_model.dart';
import '../../services/notification_service.dart';
import '../task_detail/task_detail_page.dart';

class EditTaskPage extends StatefulWidget {
  final Todo todo;
  final int index;

  const EditTaskPage({super.key, required this.todo, required this.index});

  @override
  State<EditTaskPage> createState() => _EditTaskPageState();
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
    final filteredText = newValue.text.replaceAll(RegExp(r"[^a-zA-Z\s'-]"), '');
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

class _EditTaskPageState extends State<EditTaskPage> {
  final TodoController controller = Get.find<TodoController>();

  late TextEditingController titleController;
  late TextEditingController descController;
  late DateTime originalStartDate;
  late DateTime originalEndDate;

  DateTime? startDate;
  DateTime? endDate;
  TimeOfDay? startTime;
  TimeOfDay? endTime;

  late String selectedCategory;
  late Color selectedColor;

  @override
  void initState() {
    super.initState();

    originalStartDate = widget.todo.startDate!;

    originalEndDate = widget.todo.endDate!;

    titleController = TextEditingController(text: widget.todo.title);

    descController = TextEditingController(text: widget.todo.description);

    startDate = widget.todo.startDate;
    endDate = widget.todo.endDate;

    startTime = TimeOfDay.fromDateTime(widget.todo.startDate!);

    endTime = TimeOfDay.fromDateTime(widget.todo.endDate!);

    selectedCategory = widget.todo.category;

    selectedColor = getCategoryColor(widget.todo.category);
  }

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

  Future<void> _pickStartDate() async {
    final picked = await showDatePicker(
      context: context,

      initialDate: startDate ?? DateTime.now(),

      firstDate: widget.todo.startDate!.isBefore(DateTime.now())
          ? widget.todo.startDate!
          : DateTime.now(),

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

      initialTime: startTime ?? TimeOfDay.now(),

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

      final now = DateTime.now();

      final currentMinute = DateTime(
        now.year,
        now.month,
        now.day,
        now.hour,
        now.minute,
      );

      if (selectedDateTime.isBefore(currentMinute)) {
        Get.snackbar(
          "Invalid Time",
          "Please select current minute onwards",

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

  Future<void> _saveChanges() async {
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
        "Missing Time",
        "Please select date & time",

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

    bool isDateTimeChanged =
        fullStartDate != originalStartDate || fullEndDate != originalEndDate;

    if (isDateTimeChanged && fullStartDate.isBefore(currentMinute)) {
      Get.snackbar(
        "Invalid Start Time",
        "Please select a future time",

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

    controller.updateTodo(
      widget.index,

      titleController.text.trim(),

      descController.text.trim(),

      fullStartDate,
      fullEndDate,

      selectedCategory,

      selectedColor,
    );

    await NotificationService.scheduleNotification(
      id: widget.index,

      title: titleController.text.trim(),

      body: descController.text.trim(),

      scheduledDate: fullStartDate,
    );

    if (!mounted) return;

    Get.off(
      () => TaskDetailPage(
        todo: controller.todos[widget.index],
        index: widget.index,
      ),
    );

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
                  const Color(0xFF00E676).withValues(alpha: .16),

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
                  "Task Updated",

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
            TextFormField(
              controller: titleController,
              maxLength: 40,
              textCapitalization: TextCapitalization.sentences,

              inputFormatters: [
                TitleInputFormatter(),
                CapitalizeFirstLetterFormatter(),
              ],

              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return "Title is required";
                }

                if (value.trim().length < 3) {
                  return "Minimum 3 letters required";
                }

                if (RegExp(r'^[0-9\s]+$').hasMatch(value.trim())) {
                  return "Title cannot contain only numbers";
                }

                return null;
              },

              decoration: _inputStyle(context, "Task Title"),
            ),

            const SizedBox(height: 18),

            TextFormField(
              controller: descController,
              maxLength: 180,

              inputFormatters: [
                DescriptionInputFormatter(),
                CapitalizeFirstLetterFormatter(),
              ],

              textCapitalization: TextCapitalization.sentences,

              maxLines: 4,

              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return "Description is required";
                }

                if (RegExp(r'^[0-9\s]+$').hasMatch(value.trim())) {
                  return "Description cannot contain only numbers";
                }

                return null;
              },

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
                      duration: const Duration(milliseconds: 220),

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

              value: startTime == null
                  ? "Select time"
                  : startTime!.format(context),

              onTap: _pickStartTime,

              icon: Icons.access_time_rounded,
            ),
            const SizedBox(height: 16),

            _dateTile(
              context,

              title: "End Date",
              icon: Icons.event_rounded,
              value: endDate == null
                  ? "Select date"
                  : "${endDate!.day}/${endDate!.month}/${endDate!.year}",

              onTap: _pickEndDate,
            ),
            const SizedBox(height: 16),

            _dateTile(
              context,

              title: "End Time",

              value: endTime == null ? "Select time" : endTime!.format(context),

              onTap: _pickEndTime,

              icon: Icons.schedule_rounded,
            ),
            const SizedBox(height: 40),

            SizedBox(
              width: double.infinity,
              height: 58,

              child: ElevatedButton(
                onPressed: _saveChanges,

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,

                  elevation: 0,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(22),
                  ),
                ),

                child: const Text(
                  "Save Changes",

                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,

                    color: Colors.white,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 18),

            SizedBox(
              width: double.infinity,
              height: 56,

              child: OutlinedButton.icon(
                onPressed: () {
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
                          color: isDark
                              ? const Color(0xFF111111)
                              : Colors.white,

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
                                "This task will be permanently removed from your saved tasks.",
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
                                        height: 58,

                                        decoration: BoxDecoration(
                                          color: isDark
                                              ? const Color(0xFF111111)
                                              : const Color(0xFFF3F4F6),

                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),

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
                                        controller.deleteTodo(widget.index);

                                        Get.back();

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

                                                  mainAxisSize:
                                                      MainAxisSize.min,

                                                  children: [
                                                    Text(
                                                      "Task Deleted",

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
                                                      widget.todo.title,

                                                      maxLines: 1,

                                                      overflow:
                                                          TextOverflow.ellipsis,

                                                      style: TextStyle(
                                                        color: isDark
                                                            ? Colors
                                                                  .grey
                                                                  .shade500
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
                                                  controller.undoDelete();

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

                                                      fontWeight:
                                                          FontWeight.w700,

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
                                          borderRadius: BorderRadius.circular(
                                            26,
                                          ),

                                          gradient: const LinearGradient(
                                            begin: Alignment.topLeft,

                                            end: Alignment.bottomRight,

                                            colors: [
                                              Color(0xFFFF1744),
                                              Color(0xFFFF005C),
                                            ],
                                          ),

                                          boxShadow: [
                                            BoxShadow(
                                              color: const Color(
                                                0xFFFF005C,
                                              ).withValues(alpha: 0.50),

                                              blurRadius: 22,

                                              spreadRadius: 1,

                                              offset: const Offset(0, 14),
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

                                              size: 20,
                                            ),

                                            SizedBox(width: 12),

                                            Text(
                                              "Delete",

                                              style: TextStyle(
                                                fontSize: 16,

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
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },

                icon: const Icon(Icons.delete),

                label: const Text("Delete Task"),

                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red,

                  side: const BorderSide(color: Colors.red),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),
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
