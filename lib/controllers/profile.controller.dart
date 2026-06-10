import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

class ProfileController extends GetxController {
  final box = GetStorage();

  final ImagePicker _picker = ImagePicker();

  RxString name = "".obs;
  RxString email = "".obs;

  RxString profileImagePath = "".obs;

  Rx<Color> avatarColor = Colors.green.obs;

  @override
  void onInit() {
    super.onInit();

    loadProfile();
  }

  void loadProfile() {
    name.value = box.read("name") ?? "";

    email.value = box.read("email") ?? "";

    profileImagePath.value = box.read("profileImagePath") ?? "";
  }

  void updateProfile(String newName, String newEmail) {
    name.value = newName;

    email.value = newEmail;

    box.write("name", newName);

    box.write("email", newEmail);
  }

  Future<void> pickProfileImage() async {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(24),

        decoration: BoxDecoration(
          color: Get.isDarkMode ? const Color(0xFF1A1A1A) : Colors.white,

          borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
        ),

        child: Column(
          mainAxisSize: MainAxisSize.min,

          children: [
            Container(
              width: 50,
              height: 5,

              decoration: BoxDecoration(
                color: Colors.grey.shade500,

                borderRadius: BorderRadius.circular(20),
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              "Choose Profile Photo",

              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 28),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,

              children: [
                _optionButton(
                  icon: Icons.camera_alt_rounded,
                  title: "Camera",

                  onTap: () async {
                    Get.back();

                    await _pickAndSaveImage(ImageSource.camera);
                  },
                ),

                _optionButton(
                  icon: Icons.photo_library_rounded,

                  title: "Gallery",

                  onTap: () async {
                    Get.back();

                    await _pickAndSaveImage(ImageSource.gallery);
                  },
                ),
              ],
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _optionButton({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,

      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),

            decoration: BoxDecoration(
              color: Colors.green.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),

            child: Icon(icon, size: 32, color: Colors.green),
          ),

          const SizedBox(height: 10),

          Text(
            title,

            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Future<void> _pickAndSaveImage(ImageSource source) async {
    final XFile? pickedFile = await _picker.pickImage(
      source: source,
      imageQuality: 85,
    );

    if (pickedFile == null) {
      return;
    }

    final directory = await getApplicationDocumentsDirectory();

    final String newPath =
        '${directory.path}/${DateTime.now().millisecondsSinceEpoch}.png';

    final File imageFile = File(pickedFile.path);

    final File savedImage = await imageFile.copy(newPath);

    profileImagePath.value = savedImage.path;

    profileImagePath.refresh();

    update();

    box.write("profileImagePath", savedImage.path);
    Get.snackbar(
      "Profile Photo Updated",
      "Image saved successfully",

      snackPosition: SnackPosition.BOTTOM,

      backgroundColor: Colors.green,
      colorText: Colors.white,

      margin: const EdgeInsets.all(16),

      borderRadius: 14,
    );
  }
}
