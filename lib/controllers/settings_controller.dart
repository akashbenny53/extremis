import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class SettingsController extends GetxController {
  final GetStorage storage = GetStorage();

  final RxBool notificationsEnabled = true.obs;

  final RxBool vibrationEnabled = true.obs;

  final RxBool soundEnabled = true.obs;

  final RxString reminderTiming = "At time".obs;

  @override
  void onInit() {
    super.onInit();

    _loadSettings();
  }

  void _loadSettings() {
    notificationsEnabled.value = storage.read("notificationsEnabled") ?? true;

    vibrationEnabled.value = storage.read("vibrationEnabled") ?? true;

    soundEnabled.value = storage.read("soundEnabled") ?? true;

    reminderTiming.value = "At time";
  }

  void toggleNotifications(bool value) {
    notificationsEnabled.value = value;

    storage.write("notificationsEnabled", value);
  }

  void toggleVibration(bool value) {
    vibrationEnabled.value = value;

    storage.write("vibrationEnabled", value);
  }

  void toggleSound(bool value) {
    soundEnabled.value = value;

    storage.write("soundEnabled", value);
  }

  void updateReminderTiming(String value) {
    reminderTiming.value = value;

    storage.write("reminderTiming", value);
  }
}
