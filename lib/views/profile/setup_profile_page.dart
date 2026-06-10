import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter/services.dart';
import '../../controllers/profile.controller.dart';
import '../main_screen.dart';

class SetupProfilePage extends StatefulWidget {
  const SetupProfilePage({super.key});

  @override
  State<SetupProfilePage> createState() => _SetupProfilePageState();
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

    final words = newValue.text
        .split(' ')
        .map((word) {
          if (word.isEmpty) {
            return word;
          }

          return word[0].toUpperCase() + word.substring(1);
        })
        .join(' ');

    return TextEditingValue(text: words, selection: newValue.selection);
  }
}

class _SetupProfilePageState extends State<SetupProfilePage> {
  final ProfileController controller = Get.find<ProfileController>();

  final TextEditingController nameController = TextEditingController();

  void _continue() {
    final name = nameController.text.trim();

    if (name.isEmpty) {
      Get.snackbar(
        "Missing Name",
        "Please enter your name",
        snackPosition: SnackPosition.BOTTOM,
      );

      return;
    }

    if (!RegExp(r'^[a-zA-Z ]+$').hasMatch(name)) {
      Get.snackbar(
        "Invalid Name",
        "Only alphabets are allowed",
        snackPosition: SnackPosition.BOTTOM,
      );

      return;
    }

    controller.updateProfile(nameController.text.trim(), "");

    Get.offAll(() => const MainScreen());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,

      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(
            left: 24,
            right: 24,
            top: 24,
            bottom: MediaQuery.of(context).viewInsets.bottom + 24,
          ),

          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height - 80,
            ),

            child: IntrinsicHeight(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  const Spacer(),

                  Container(
                    height: 120,
                    width: 120,

                    decoration: BoxDecoration(
                      shape: BoxShape.circle,

                      color: Colors.green.withValues(alpha: 0.1),
                    ),

                    child: const Icon(
                      Icons.task_alt,
                      size: 70,
                      color: Colors.green,
                    ),
                  ),

                  const SizedBox(height: 30),

                  Text(
                    "Welcome",

                    style: TextStyle(
                      fontSize: 42,
                      fontWeight: FontWeight.w900,

                      color: Theme.of(context).textTheme.bodyLarge?.color,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "Enter your name to continue",

                    textAlign: TextAlign.center,

                    style: TextStyle(fontSize: 16, color: Colors.grey.shade500),
                  ),

                  const SizedBox(height: 40),

                  TextField(
                    controller: nameController,

                    textCapitalization: TextCapitalization.words,

                    inputFormatters: [
                      CapitalizeFirstLetterFormatter(),

                      FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z ]')),
                    ],
                    style: TextStyle(
                      color: Theme.of(context).textTheme.bodyLarge?.color,
                    ),

                    decoration: InputDecoration(
                      hintText: "Your Name",

                      hintStyle: TextStyle(color: Colors.grey.shade500),

                      filled: true,

                      fillColor: Theme.of(context).cardColor,

                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 18,
                      ),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(22),

                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 34),

                  SizedBox(
                    width: double.infinity,

                    height: 60,

                    child: ElevatedButton(
                      onPressed: _continue,

                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,

                        elevation: 0,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(22),
                        ),
                      ),

                      child: const Text(
                        "Continue",

                        style: TextStyle(
                          fontSize: 18,

                          fontWeight: FontWeight.bold,

                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  const Spacer(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
